"""Static integrity checks for ImmersiveNPCNames.esp and its Papyrus sources.

This is not a substitute for xEdit's Check for Errors or an in-game test. It
checks the invariants this project relies on: record layout, alias-to-message
links, script attachments, and source-script coverage.
"""
from __future__ import annotations

import re
import struct
import sys
from collections import Counter, defaultdict
from pathlib import Path

ROOT = Path(__file__).resolve().parents[1]
PLUGIN = ROOT / "Data" / "ImmersiveNPCNames.esp"
SRC = ROOT / "src"


def u16(data: bytes, offset: int) -> int:
    return struct.unpack_from("<H", data, offset)[0]


def u32(data: bytes, offset: int) -> int:
    return struct.unpack_from("<I", data, offset)[0]


def iter_subrecords(record_data: bytes):
    pos = 24
    end = 24 + u32(record_data, 4)
    while pos < end:
        if pos + 6 > end:
            raise ValueError(f"truncated subrecord header at {pos:#x}")
        sig = record_data[pos:pos + 4].decode("ascii", "replace")
        size = u16(record_data, pos + 4)
        header = 6
        if size == 0xFFFF:
            if pos + 10 > end:
                raise ValueError(f"truncated XXXX subrecord at {pos:#x}")
            size = u32(record_data, pos + 6)
            header = 10
        begin = pos + header
        finish = begin + size
        if finish > end:
            raise ValueError(f"subrecord {sig} exceeds record boundary")
        yield sig, record_data[begin:finish]
        pos = finish
    if pos != end:
        raise ValueError("subrecord parsing did not end on boundary")


def iter_records(data: bytes):
    """Yield (sig, form_id, raw_record_bytes) through top-level groups."""
    first_size = u32(data, 4)
    if data[:4] != b"TES4" or 24 + first_size > len(data):
        raise ValueError("missing or malformed TES4 header")
    yield "TES4", 0, data[:24 + first_size]

    def walk(pos: int, limit: int):
        while pos < limit:
            sig = data[pos:pos + 4]
            if sig == b"GRUP":
                if pos + 24 > limit:
                    raise ValueError("truncated GRUP header")
                size = u32(data, pos + 4)
                end = pos + size
                if size < 24 or end > limit:
                    raise ValueError("invalid GRUP size")
                yield from walk(pos + 24, end)
                pos = end
                continue
            if pos + 24 > limit:
                raise ValueError("truncated record header")
            size = u32(data, pos + 4)
            end = pos + 24 + size
            if end > limit:
                raise ValueError(f"record {sig!r} exceeds group boundary")
            name = sig.decode("ascii", "replace")
            form_id = u32(data, pos + 12)
            yield name, form_id, data[pos:end]
            pos = end
        if pos != limit:
            raise ValueError("group parsing did not end on boundary")

    yield from walk(24 + first_size, len(data))


def parse_vmad_scripts(payload: bytes) -> list[str]:
    if len(payload) < 6:
        raise ValueError("short VMAD subrecord")
    version, object_format, count = struct.unpack_from("<HHH", payload, 0)
    if version != 6 or object_format != 2:
        raise ValueError(f"unexpected VMAD header: version={version}, format={object_format}")
    pos = 6
    found = []
    for _ in range(count):
        if pos + 2 > len(payload):
            raise ValueError("truncated VMAD script name length")
        n = u16(payload, pos)
        pos += 2
        if pos + n + 3 > len(payload):
            raise ValueError("truncated VMAD script entry")
        name = payload[pos:pos + n].decode("utf-8", "replace")
        pos += n
        pos += 1  # status
        prop_count = u16(payload, pos)
        pos += 2
        if prop_count:
            raise ValueError(f"unexpected serialized VMAD properties on {name}: {prop_count}")
        found.append(name)
    # QUST VMAD adds a six-byte fragment header after its script entries.
    # This project's controller has zero fragments/properties; no fragments
    # should introduce additional script attachments.
    if pos != len(payload) and payload[pos:] != b"\x02\x00\x00\x00\x00\x00\x00":
        raise ValueError("unparsed bytes remain in VMAD")
    return found


def check_classification(src: str) -> list[str]:
    """Run the Papyrus Classify() rules on sample labels (case-insensitive Has).

    A tiny interpreter for the straight-line `If Has(...)` / `Return G_x` rules
    would be fragile, so this mirrors the ordered keyword table instead and
    checks the source still contains each rule in the required order.
    """
    errs = []
    body = re.search(r"(?ms)^Int Function ClassifyUncached\(.*?^EndFunction", src)
    if not body:
        return ["ClassifyUncached() is missing (Classify() must be memoized wrapper)"]
    text = body.group(0)
    order = ['"Gunner"', '"Enclave"', '"Operator"', '"Hubologist"', 'IsForgedBossName(asName)', 'IsRaiderTierName(asName)',
             '"Scientist"', '"Paladin"', '"Minutem"', '"Trader"', '"Resident"']
    pos = -1
    for token in order:
        idx = text.find(token)
        if idx < 0 or idx < pos:
            errs.append(f"Classify rule {token} missing or out of order")
        pos = max(pos, idx)
    has = re.search(r"(?ms)^Bool Function Has\(.*?^EndFunction", src)
    if not has or "StringUtil.Substring" not in has.group(0) or "==" not in has.group(0):
        errs.append("Has() must fall back to a case-insensitive (==) substring comparison")
    tier = re.search(r"(?m)^Bool Function IsRaiderTierName\(.*\n\s*Return (.*)$", src)
    labels = {"Raider Scum": "Raider", "Legendary Raider Waster": "Raider", "Raider Survivalist": "Raider",
              "Forged Brute": "Forged", "Rust Devil Scavver": "Rust Devil"}
    if not tier:
        errs.append("IsRaiderTierName() missing")
    else:
        for label, word in labels.items():
            if f'"{word}"' not in tier.group(1):
                errs.append(f"sample label {label!r} would not match IsRaiderTierName")
    return errs


def main() -> int:
    if not PLUGIN.is_file():
        print(f"ERROR: plugin missing: {PLUGIN}", file=sys.stderr)
        return 1
    data = PLUGIN.read_bytes()
    records = list(iter_records(data))
    by_sig = Counter(sig for sig, _, _ in records)
    ids_by_sig: dict[str, set[int]] = defaultdict(set)
    edid_counts: Counter[tuple[str, str]] = Counter()
    record_edids: dict[tuple[str, int], str] = {}
    display_names: Counter[str] = Counter()
    scripts: list[tuple[str, int]] = []
    quest_alias_count: dict[int, int] = defaultdict(int)
    quest_alias_indices: dict[int, list[int]] = defaultdict(list)
    alias_message_refs: list[tuple[int, int]] = []
    alias_flags: list[int] = []

    for sig, form_id, raw in records:
        if sig == "TES4":
            continue
        ids_by_sig[sig].add(form_id)
        for sub_sig, payload in iter_subrecords(raw):
            if sub_sig == "EDID":
                edid = payload.rstrip(b"\0").decode("cp1252", "replace")
                edid_counts[(sig, edid)] += 1
                record_edids[(sig, form_id)] = edid
            elif sig == "MESG" and sub_sig == "FULL":
                display_names[payload.rstrip(b"\0").decode("cp1252", "replace")] += 1
            elif sub_sig == "VMAD":
                scripts.extend((name, form_id) for name in parse_vmad_scripts(payload))
            elif sig == "QUST" and sub_sig == "ALCS":
                if len(payload) != 4:
                    raise ValueError(f"bad ALCS size on QUST {form_id:#x}")
                quest_alias_count[form_id] += 1
                quest_alias_indices[form_id].append(u32(payload, 0))
            elif sig == "QUST" and sub_sig == "ALDN":
                if len(payload) != 4:
                    raise ValueError(f"bad ALDN size on QUST {form_id:#x}")
                alias_message_refs.append((form_id, u32(payload, 0)))
            elif sig == "QUST" and sub_sig == "FNAM":
                if len(payload) != 4:
                    raise ValueError(f"bad alias FNAM size on QUST {form_id:#x}")
                alias_flags.append(u32(payload, 0))

    errors = []
    expected_signatures = {"TES4", "QUST", "KYWD", "MGEF", "SPEL", "AVIF", "MESG"}
    if set(by_sig) != expected_signatures:
        errors.append(f"unexpected plugin record signatures: {sorted(set(by_sig) ^ expected_signatures)}")
    expected_group_count = 86   # 0.3.1: +12 Enclave (74..85); 0.3.0: +8 Gunner ranks (62..69), +4 Forged/Rust Devil (70..73)
    expected_quest_count = expected_group_count * 2
    expected_alias_count = expected_group_count * 2 * 100
    expected_record_count = 8 + expected_quest_count + expected_alias_count  # TES4 + 7 core forms + name quests + MESG
    if len(records) != expected_record_count:
        errors.append(f"expected {expected_record_count:,} total records including TES4, got {len(records):,}")
    expected_name_quests = (set(range(0x01000810, 0x01000810 + 104)) |
                            set(range(0x01004000, 0x01004000 + (expected_group_count - 52) * 2)))
    actual_name_quests = ids_by_sig["QUST"] - {0x01000800}
    if actual_name_quests != expected_name_quests:
        errors.append(f"name QUST IDs mismatch: expected {expected_quest_count} sequential quests, got {len(actual_name_quests)}")
    if 0x01000800 not in ids_by_sig["QUST"]:
        errors.append("controller QUST 0x01000800 is missing")

    # Keep the builder's quest order in lockstep with the group constants in
    # INN_Controller.psc. This catches an otherwise subtle save-code mismatch.
    base_tags = ["Guard", "Private", "Corporal", "Sergeant", "Lieutenant", "Captain", "Major",
                 "Minutemen", "Initiate", "Aspirant", "Knight", "KnightSergeant",
                 "KnightCaptain", "Lancer", "Paladin", "Scribe", "Proctor", "Agent", "Triggerman"]
    expected_name_tags = (["Plain"] + base_tags + ["RaiderBoss", "Doctor", "LegendaryPlain",
        "LegendaryRaider", "LegendaryBoss"] + ["Legendary" + tag for tag in base_tags] +
        ["LegendaryDoctor", "Raider", "Marauder", "Psycho", "Lunatic",
         "LegendaryMarauder", "LegendaryPsycho", "LegendaryLunatic",
         "Operator", "Disciple", "Pack", "Hubologist", "LegendaryOperator",
         "LegendaryDisciple", "LegendaryPack", "LegendaryHubologist",
         "Trader", "LegendaryTrader",
         "Conscript", "Colonel", "Brigadier", "Commander",
         "LegendaryConscript", "LegendaryColonel", "LegendaryBrigadier", "LegendaryCommander",
         "LegendaryForged", "LegendaryRustDevil", "ForgedBoss", "LegendaryForgedBoss"]
        + ["Enclave" + r for r in ("Private", "Corporal", "Sergeant", "Lieutenant", "Captain", "Major")]
        + ["LegendaryEnclave" + r for r in ("Private", "Corporal", "Sergeant", "Lieutenant", "Captain", "Major")])
    if len(expected_name_tags) != expected_group_count:
        errors.append(f"validator group table has {len(expected_name_tags)} tags, expected {expected_group_count}")
    for group_id, tag in enumerate(expected_name_tags):
        for sex_id, sex in enumerate(("M", "F")):
            qid = (0x01000810 + group_id * 2 + sex_id if group_id < 52
                   else 0x01004000 + (group_id - 52) * 2 + sex_id)
            expected_edid = f"INN_Names_{tag}_{sex}"
            if record_edids.get(("QUST", qid)) != expected_edid:
                errors.append(f"name group {group_id} {sex}: expected {expected_edid}, got {record_edids.get(('QUST', qid))!r}")

    required_prefixes = ["Raider", "Marauder", "Psycho", "Lunatic",
                         "Legendary Marauder", "Legendary Psycho", "Legendary Lunatic",
                         "Operator", "Disciple", "Pack", "Hubologist",
                         "Legendary Operator", "Legendary Disciple", "Legendary Pack",
                         "Legendary Hubologist", "Trader", "Legendary Trader"]
    for prefix in required_prefixes:
        actual = sum(count for text, count in display_names.items()
                     if text.startswith(prefix + " ") and not (prefix == "Raider" and text.startswith("Raider Boss ")))
        if actual != 200:
            errors.append(f"expected 200 generated names with prefix {prefix!r}, got {actual}")

    if len(ids_by_sig["MESG"]) != expected_alias_count:
        errors.append(f"expected {expected_alias_count} MESG name records, got {len(ids_by_sig['MESG'])}")
    high_groups = expected_group_count - 70   # groups 70+ have their own MESG block at 0x5000
    expected_message_ids = (set(range(0x01000880, 0x01000880 + 70 * 200)) |
                            set(range(0x01005000, 0x01005000 + high_groups * 200)))
    if ids_by_sig["MESG"] != expected_message_ids:
        errors.append(f"MESG FormIDs are not the expected contiguous {expected_alias_count:,}-record range")
    if len(alias_message_refs) != expected_alias_count:
        errors.append(f"expected {expected_alias_count} alias display-name links, got {len(alias_message_refs)}")
    if len(alias_flags) != expected_alias_count:
        errors.append(f"expected {expected_alias_count} alias flags, got {len(alias_flags)}")
    if any(flags & 0x20000 for flags in alias_flags):
        errors.append("one or more name aliases still have Clear Names When Removed enabled")
    if any(flags != (0x2 | 0x8 | 0x10) for flags in alias_flags):
        errors.append("name alias flags differ from the expected Optional/Allow Reuse/Allow Dead set")
    if len(set(alias_message_refs)) != len(alias_message_refs):
        errors.append("duplicate (quest, MESG) alias display-name links found")
    message_ids = ids_by_sig["MESG"]
    missing_messages = [(q, m) for q, m in alias_message_refs if m not in message_ids]
    if missing_messages:
        errors.append(f"{len(missing_messages)} QUST alias links point to missing MESG forms; first={missing_messages[:3]}")
    linked_messages = {m for _, m in alias_message_refs}
    orphan_messages = message_ids - linked_messages
    if orphan_messages:
        errors.append(f"{len(orphan_messages)} MESG records are not referenced by any alias; first={sorted(orphan_messages)[:3]}")
    for qid in expected_name_quests:
        if quest_alias_count[qid] != 100:
            errors.append(f"name quest {qid:#010x} has {quest_alias_count[qid]} aliases, expected 100")
        if sorted(quest_alias_indices[qid]) != list(range(100)):
            errors.append(f"name quest {qid:#010x} aliases are not indexed exactly 0..99")

    expected_form_ids = {
        "QUST": {0x01000800} | expected_name_quests,
        "KYWD": {0x01000801},
        "MGEF": {0x01000802, 0x01000804},
        "SPEL": {0x01000803, 0x01000805},
        "AVIF": {0x01000806},
    }
    for sig, expected_ids in expected_form_ids.items():
        if ids_by_sig[sig] != expected_ids:
            errors.append(f"{sig} record IDs differ from the expected forms: got {sorted(ids_by_sig[sig])[:10]}")
    for (sig, edid), count in edid_counts.items():
        if not edid or count > 1:
            errors.append(f"missing or duplicate {sig} EDID {edid!r} (count={count})")
    edid_records = Counter(sig for sig, _, raw in records if sig != "TES4"
                           for sub_sig, _ in iter_subrecords(raw) if sub_sig == "EDID")
    for sig in expected_signatures - {"TES4"}:
        if edid_records[sig] != by_sig[sig]:
            errors.append(f"{by_sig[sig] - edid_records[sig]} {sig} records have no EDID")

    script_names = [name for name, _ in scripts]
    controller_source = (SRC / "INN_Controller.psc").read_text(encoding="utf-8")
    expected_group_constants = {
        "G_Raider": 45, "G_Marauder": 46, "G_Psycho": 47, "G_Lunatic": 48,
        "G_LegendaryMarauder": 49, "G_LegendaryPsycho": 50, "G_LegendaryLunatic": 51,
        "G_Operator": 52, "G_Disciple": 53, "G_Pack": 54, "G_Hubologist": 55,
        "G_LegendaryOperator": 56, "G_LegendaryDisciple": 57,
        "G_LegendaryPack": 58, "G_LegendaryHubologist": 59,
        "G_Trader": 60, "G_LegendaryTrader": 61,
        "G_Conscript": 62, "G_Colonel": 63, "G_Brigadier": 64, "G_Commander": 65,
        "G_LegendaryConscript": 66, "G_LegendaryColonel": 67,
        "G_LegendaryBrigadier": 68, "G_LegendaryCommander": 69,
        "G_LegendaryForged": 70, "G_LegendaryRustDevil": 71, "G_ForgedBoss": 72,
        "G_LegendaryForgedBoss": 73, "G_EnclavePrivate": 74, "G_LegendaryEnclavePrivate": 80, "G_Last": 85,
    }
    for name, value in expected_group_constants.items():
        if not re.search(rf"(?mi)^\s*Int Property {name} = {value}\b", controller_source):
            errors.append(f"Papyrus source is missing or mismatches {name}={value}")
    if controller_source.count("If iGroup > G_Last ") < 2 or re.search(r"(?mi)^\s*If iGroup > 6\d\b", controller_source):
        errors.append("SlotFor()/NameForCode() must accept every group through G_Last")
    # 0.3.0: Gunners keep the rank their label states; old level-based ranks migrate.
    if "Return GunnerGroupFor(asName, aiLevel)" not in controller_source or controller_source.count("GunnerCodeFor(") < 3:
        errors.append("label-based Gunner ranks or their save migration are missing")
    # 0.3.0: legendary Forged / Rust Devils keep their faction name at every level;
    # the Forged leader is a boss. Both apply to new names and saved ones.
    if ("LegendaryGroupFor(iGroup, shown + \" \" + base.GetName())" not in controller_source
            or "Return G_LegendaryRustDevil" not in controller_source or "Return G_LegendaryForged" not in controller_source
            or controller_source.count("IsForgedBossName(") < 4 or "0x005000 +" not in controller_source):
        errors.append("legendary Forged/Rust Devil faction names, Forged boss or the 0x5000 name block are missing")
    if controller_source.count("RaiderTierCodeFor(") < 3 or controller_source.count("MoveSavedName(") < 3:
        errors.append("legacy Raider tier migration is not wired into both Repair() and Consider()")
    if "_cachedNameQuestIndex" not in controller_source or "_cachedNameQuestIndex != questIndex" not in controller_source:
        errors.append("single-quest lookup cache optimization is missing")
    if "NukaNameQuestID = 0x004000" not in controller_source or "NameQuestFormID(iGroup, sex)" not in controller_source:
        errors.append("isolated Nuka-World name-quest FormID range is missing")
    nuka_forms = {"DisciplesFactionID": "0x0000F438", "OperatorsFactionID": "0x0000F439",
                  "PackFactionID": "0x0000F43A", "HubologistFactionID": "0x0000CC95"}
    for name, form_id in nuka_forms.items():
        if not re.search(rf"(?mi)^\s*Int Property {name} = {form_id}\b", controller_source):
            errors.append(f"Papyrus source is missing or mismatches optional Nuka-World faction form {name}={form_id}")
    if controller_source.count("NukaFactionCodeFor(") < 3:
        errors.append("Nuka-World save migration is not wired into both Repair() and Consider()")
    if controller_source.count("TraderGuardCodeFor(") < 3:
        errors.append("Trader/Caravan Guard save migration is not wired into both Repair() and Consider()")
    if not all(token in controller_source for token in ("Has(asName, \"Trader\")", "Has(asName, \"Merchant\")", "Has(asName, \"Vendor\")", "G_Trader")):
        errors.append("generic Trader/Merchant/Vendor classification is missing")
    if "Int Function ClassifyActor(" not in controller_source or "Int roleGroup = ClassifyActor(akActor, akBase, asShown)" not in controller_source:
        errors.append("role classification does not fall back to the actor base / generic spawn label")
    if not all(token in controller_source for token in ("Has(asName, \"Caravan Guard\")", "Wasteland Traveler", "Wasteland Traveller")):
        errors.append("Caravan Guard or Nuka-World Wasteland Traveler role fallback is missing")
    if "oldGroup == G_LegendaryMarauder" not in controller_source or "oldGroup == G_LegendaryPsycho" not in controller_source or "oldGroup == G_LegendaryLunatic" not in controller_source:
        errors.append("Nuka faction migration does not cover saved Legendary Raider tier groups")
    # 0.3.0: 0.2.8's 0.25 s / 48 / 128 scan flooded the Papyrus VM in a real log
    # (157 queued calls). Keep the bounded pacing.
    if not all(token in controller_source for token in ("ScanBusyInterval = 1.0", "ScanMaxPerTick = 16", "ScanInspectMaxPerTick = 32")):
        errors.append("crowd-scan pacing settings are missing or changed (expected 1.0 s / 16 / 32)")
    # Verify passes must not re-run the alias transaction for NPCs that already
    # show our name; only legacy alias members need it.
    if "AddToSlot(a, code) && !ForceName(a, code)" in controller_source:
        errors.append("Repair() re-applies names unconditionally; guard ForceName with slot.Find(a) >= 0")
    if "Function WasRecentlyUsed(Int aiCode)" not in controller_source or "Function NameForCode(Int aiCode)" not in controller_source:
        errors.append("one-shot alias name persistence / recent-name fallback is missing")
    if 'RegisterForRemoteEvent(akActor, "OnUnload")' in controller_source or 'RegisterForRemoteEvent(a, "OnUnload")' in controller_source:
        errors.append("new per-NPC OnUnload registrations must not be added")
    if "IsRaiderTierName(asName)" not in controller_source or "!IsRaiderTierName(label)" not in controller_source:
        errors.append("Forged/Rust Devil level-tier classification or saved-name migration is missing")
    raider_rank = re.search(r"(?ms)^Int Function RaiderRank\([^\n]*\)\s*(.*?)^EndFunction", controller_source)
    if not raider_rank or not all(token in raider_rank.group(1) for token in
                                  ("aiLevel < 9", "aiLevel < 21", "aiLevel < 30", "Return G_Lunatic")):
        errors.append("RaiderRank() no longer matches the documented 9/21/30 level thresholds")
    errors.extend(check_classification(controller_source))
    if not re.search(r'(?m)^String Property ProtectedNames = "\|[^"\n]*" AutoReadOnly Hidden$', controller_source) \
            or "IsProtectedName(shown)" not in controller_source:
        errors.append("protected authored-name list/check is missing or malformed")
    if Counter(scripts) != Counter({("INN_Controller", 0x01000800): 1, ("INN_ApplyEffect", 0x01000802): 1}):
        errors.append(f"unexpected ESP VMAD script attachments/hosts: {scripts}")
    source_names = set()
    for path in SRC.glob("*.psc"):
        match = re.search(r"(?mi)^\s*Scriptname\s+(\w+)\s+extends\s+\w+", path.read_text(encoding="utf-8"))
        if not match:
            errors.append(f"no Scriptname declaration in {path.name}")
        else:
            source_names.add(match.group(1))
    if source_names != set(script_names):
        errors.append(f"source/ESP script mismatch: source={sorted(source_names)}, ESP={sorted(script_names)}")

    for sig, fid, raw in records:
        if sig == "SPEL" and fid in (0x01000803, 0x01000805):
            if not any(tag == "CTDA" and len(payload) == 32 and payload[0] == 0
                       and struct.unpack_from("<fH", payload, 4) == (2.0, 46)
                       for tag, payload in iter_subrecords(raw)):
                errors.append(f"legacy cloak spell {fid:#010x} must be permanently gated")
    if "player.AddSpell(cloak" in controller_source or "player.RemoveSpell(cloak)" not in controller_source:
        errors.append("legacy cloak migration missing")
    dead = re.search(r"(?ms)^Bool Function CleanupDead\(.*?^EndFunction", controller_source)
    if not dead or "SetValue(" in dead.group(0) or "RemoveKeyword(" in dead.group(0):
        errors.append("death cleanup must preserve name state")
    unload = re.search(r"(?ms)^Event ObjectReference\.OnUnload\(.*?^EndEvent", controller_source)
    if not unload or "Release(" in unload.group(0) or "RemoveKeyword(" in unload.group(0):
        errors.append("unload must preserve name state")
    if "Consider(" in (SRC / "INN_ApplyEffect.psc").read_text(encoding="utf-8"):
        errors.append("legacy effect must not perform naming")
    if controller_source.count("FindAllReferencesWithKeyword(") != 1 or "_verifyRemaining = limit - visited" not in controller_source:
        errors.append("scanner must use a single bounded rotating sweep")

    # All record FormIDs must be unique in this hand-built, un-overridden plugin.
    all_ids = [fid for sig, fid, _ in records if sig != "TES4"]
    duplicates = [fid for fid, n in Counter(all_ids).items() if n > 1]
    if duplicates:
        errors.append(f"duplicate record FormIDs: {duplicates[:10]}")

    print(f"Plugin: {PLUGIN.name} ({len(data):,} bytes)")
    print(f"Records: {len(records):,} | QUST: {by_sig['QUST']} (1 controller + {expected_quest_count} name pools) | MESG: {by_sig['MESG']:,}")
    print(f"Name aliases: {sum(quest_alias_count.values()):,} | verified display-name links: {len(alias_message_refs):,} | orphan MESG: {len(ids_by_sig['MESG'] - {m for _, m in alias_message_refs}):,}")
    print(f"VMAD attachments: {', '.join(f'{name}@{fid:#010x}' for name, fid in scripts)}")
    print(f"Papyrus source files: {', '.join(sorted(source_names))}")
    if errors:
        for error in errors:
            print(f"ERROR: {error}", file=sys.stderr)
        return 1
    print("PASS: ESP aliases, name-message references, and script/source attachments are internally consistent.")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
