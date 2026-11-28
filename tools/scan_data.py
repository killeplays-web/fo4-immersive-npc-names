"""Scan a Fallout 4 Data folder for NPC base records and show how INN would
classify each name, so mod-added enemy/resident types can be verified.

Usage:  python tools/scan_data.py "C:/Games/Fallout 4/Data" [--all] [--filter TEXT]

Reads every .esm/.esp/.esl in the folder (NPC_ records: EDID, FULL, ACBS, RNAM).
Mirrors the keyword order of Classify() in src/INN_Controller.psc (case
insensitive). Group = which prefix pool the name would use; "PLAIN (unmatched)"
means no keyword matched, so the NPC gets a first name with no prefix.

Limits: names of localized plugins (Fallout4.esm and DLC) live in Strings
files / BA2 archives; only loose Data/Strings/<plugin>_en.STRINGS is read, so
those NPCs show as '(localized)' unless you extract them. Mod plugins are
normally not localized. Leveled-list/spawn-framework display labels set at
runtime are not visible here: the log's "unclassified label" lines cover those.
"""
from __future__ import annotations

import argparse
import re
import struct
import sys
import zlib
from collections import defaultdict
from pathlib import Path


# ---------- classification (port of Classify) ----------
def has(text: str, word: str) -> bool:
    return word.lower() in text.lower()


def any_has(text, *words):
    return any(has(text, w) for w in words)


def raider_rank(level: int) -> str:
    return "Raider" if level < 9 else "Marauder" if level < 21 else "Psycho" if level < 30 else "Lunatic"


def gunner_group(name: str, level: int) -> str:
    for word, grp in (("Mercenary", "Guard"), ("Commander", "Commander"), ("Brigadier", "Brigadier"),
                      ("Colonel", "Colonel"), ("Major", "Major"), ("Captain", "Captain"),
                      ("Lieutenant", "Lieutenant"), ("Lt.", "Lieutenant"), ("Sergeant", "Sergeant"),
                      ("Corporal", "Corporal"), ("Private", "Private"), ("Conscript", "Conscript")):
        if has(name, word):
            return grp
    return "Gunner (by level)"


def classify(name: str, level: int) -> str | None:
    """Return group label, 'NEVER' or None (= plain name)."""
    if any_has(name, "Synth", "Courser", "Feral", "Super Mutant", "Supermutant",
               "Glowing One", "Glowing Corpse", "Glowing Reveler", "Rotting Corpse", "Plutonium One",
               "Quantum One", "Mold Entity", "Spore Carrier"):
        return "NEVER"
    if has(name, "Gunner"):
        return gunner_group(name, level)
    if has(name, "Enclave"):
        for word, grp in (("Major", "Major"), ("Captain", "Captain"), ("Lieutenant", "Lieutenant"),
                          ("Sergeant", "Sergeant"), ("Corporal", "Corporal"), ("Private", "Private")):
            if has(name, word):
                return "Enclave " + grp
        ranks = ["Private", "Corporal", "Sergeant", "Lieutenant", "Captain", "Major"]
        return "Enclave " + ranks[0 if level < 8 else 1 if level < 15 else 2 if level < 22 else 3 if level < 30 else 4 if level < 40 else 5]
    for word, grp in (("Operator", "Operator"), ("Disciple", "Disciple"), ("Pack", "Pack"),
                      ("Hubologist", "Hubologist")):
        if has(name, word):
            return grp
    if has(name, "Raider") and has(name, "Boss"):
        return "Raider Boss"
    if has(name, "Forged") and (has(name, "Leader") or has(name, "Forged Boss")):
        return "Forged Boss"
    if any_has(name, "Raider", "Forged", "Rust Devil"):
        return raider_rank(level)
    if has(name, "Scientist"):
        return "Doctor"
    table = (("Paladin", "Paladin"), ("Knight-Captain", "Knight-Captain"), ("Knight Captain", "Knight-Captain"),
             ("Knight-Sergeant", "Knight-Sergeant"), ("Knight Sergeant", "Knight-Sergeant"), ("Lancer", "Lancer"),
             ("Scribe", "Scribe"), ("Proctor", "Proctor"), ("Aspirant", "Aspirant"), ("Initiate", "Initiate"))
    for word, grp in table:
        if has(name, word):
            return grp
    if any_has(name, "Knight", "Brotherhood", "BOS ", "BoS "):
        return "Knight"
    if has(name, "Minutem"):
        return "Minutemen"
    if has(name, "Railroad"):
        return "Agent"
    if has(name, "Triggerm"):
        return "Triggerman"
    if any_has(name, "Caravan Guard", "Guard", "Security", "Watch", "Patrol", "Sentry"):
        return "Guard"
    if any_has(name, "Trader", "Merchant", "Vendor", "Wasteland Traveler", "Wasteland Traveller"):
        return "Trader"
    if any_has(name, "Child of Atom", "Children of Atom", "Zealot", "Trapper", "Cultist", "Resident",
               "Settler", "Visitor", "Survivor", "Refugee", "Worker", "Doctor", "Bartender", "Citizen",
               "Scavenger", "Traveler", "Traveller", "Drifter", "Wastelander", "Farmer", "Harborm",
               "Harborw", "Mercenary", "Ghoul"):
        return "Plain (named role)"
    return None


# ---------- plugin parsing ----------
class Plugin:
    def __init__(self, path: Path):
        self.path = path
        self.name = path.name
        self.masters: list[str] = []
        self.localized = False
        self.npcs: list[dict] = []
        self.races: dict[int, str] = {}      # local id -> EDID
        self.strings: dict[int, str] = {}

    def resolve(self, fid: int) -> tuple[str, int]:
        idx = fid >> 24
        owner = self.masters[idx] if idx < len(self.masters) else self.name
        return owner.lower(), fid & 0xFFFFFF


def load_strings(path: Path) -> dict[int, str]:
    out = {}
    for ext, kind in ((".STRINGS", 0), (".DLSTRINGS", 1), (".ILSTRINGS", 1)):
        f = path.parent / "Strings" / f"{path.stem}_en{ext}"
        if not f.exists():
            continue
        data = f.read_bytes()
        count, _ = struct.unpack_from("<II", data, 0)
        base = 8 + count * 8
        for i in range(count):
            sid, off = struct.unpack_from("<II", data, 8 + i * 8)
            pos = base + off
            if kind:
                pos += 4
            end = data.index(b"\0", pos)
            out[sid] = data[pos:end].decode("utf-8", "replace")
    return out


def subrecords(buf: bytes):
    pos, n = 0, len(buf)
    xxxx = None
    while pos + 6 <= n:
        sig = buf[pos:pos + 4].decode("ascii", "replace")
        size = struct.unpack_from("<H", buf, pos + 4)[0]
        pos += 6
        if sig == "XXXX":
            xxxx = struct.unpack_from("<I", buf, pos)[0]
            pos += size
            continue
        if xxxx is not None:
            size, xxxx = xxxx, None
        yield sig, buf[pos:pos + size]
        pos += size


def parse(path: Path) -> Plugin:
    p = Plugin(path)
    data = path.read_bytes()
    if data[:4] != b"TES4":
        raise ValueError("not a plugin")

    def walk(pos: int, limit: int):
        while pos + 24 <= limit:
            sig = data[pos:pos + 4]
            size = struct.unpack_from("<I", data, pos + 4)[0]
            if sig == b"GRUP":
                walk(pos + 24, pos + size)
                pos += size
                continue
            flags, fid = struct.unpack_from("<II", data, pos + 8)
            body = data[pos + 24:pos + 24 + size]
            pos += 24 + size
            if sig not in (b"NPC_", b"RACE"):
                continue
            if flags & 0x00040000:
                body = zlib.decompress(body[4:])
            rec = {"edid": "", "full": None, "level": 1, "flags": 0, "race": None, "fid": fid}
            for s, d in subrecords(body):
                if s == "EDID":
                    rec["edid"] = d.split(b"\0")[0].decode("cp1252", "replace")
                elif s == "FULL":
                    rec["full"] = struct.unpack("<I", d[:4])[0] if p.localized else d.split(b"\0")[0].decode("utf-8", "replace")
                elif s == "ACBS" and len(d) >= 8:
                    rec["flags"] = struct.unpack_from("<I", d, 0)[0]
                    rec["level"] = struct.unpack_from("<H", d, 6)[0]
                elif s == "RNAM" and len(d) >= 4:
                    rec["race"] = struct.unpack("<I", d[:4])[0]
            if sig == b"RACE":
                p.races[fid & 0xFFFFFF] = rec["edid"]
            else:
                p.npcs.append(rec)

    hsize = struct.unpack_from("<I", data, 4)[0]
    hflags = struct.unpack_from("<I", data, 8)[0]
    p.localized = bool(hflags & 0x80)
    for s, d in subrecords(data[24:24 + hsize]):
        if s == "MAST":
            p.masters.append(d.split(b"\0")[0].decode("cp1252"))
    if p.localized:
        p.strings = load_strings(path)
    walk(24 + hsize, len(data))
    return p


ROOT = Path(__file__).resolve().parents[1]
GENERIC_FILE = ROOT / "tools" / "generic_names.txt"
PROTECTED_FILE = ROOT / "tools" / "protected_names.txt"
CONTROLLER = ROOT / "src" / "INN_Controller.psc"


def write_protected(unmatched) -> None:
    """Protect every unmatched name except those listed in tools/generic_names.txt
    (one generic label per line, case-insensitive; '#' comments). Names that
    already match a Classify() rule are never listed: they stay dynamic."""
    generic = set()
    if not GENERIC_FILE.exists():
        GENERIC_FILE_FALLBACK = Path(__file__).with_name("generic_names.txt")
    if GENERIC_FILE.exists():
        generic = {l.strip().lower() for l in GENERIC_FILE.read_text(encoding="utf-8").splitlines()
                   if l.strip() and not l.startswith("#")}
    names = sorted({n for n, *_ in unmatched if n.lower() not in generic and "|" not in n and '"' not in n},
                   key=str.lower)
    literal = "|" + "|".join(names) + "|" if names else "|"
    out = PROTECTED_FILE if PROTECTED_FILE.parent.is_dir() else Path.cwd() / "protected_names.txt"
    out.write_text("\n".join(names) + "\n", encoding="utf-8")
    if not CONTROLLER.exists():
        print(f"\nProtected {len(names)} authored names -> {out}\n"
              f"INN_Controller.psc not found next to this script (run it from the repo's tools folder to update it "
              f"automatically). Send me {out.name} and I will apply it.")
        return
    src = CONTROLLER.read_text(encoding="utf-8")
    new, count = re.subn(r'(?s)(; BEGIN PROTECTED NAMES[^\n]*\n).*?(; END PROTECTED NAMES)',
                         lambda m: f'{m.group(1)}String Property ProtectedNames = "{literal}" AutoReadOnly Hidden\n{m.group(2)}',
                         src)
    if count != 1:
        print("! could not find the PROTECTED NAMES block in INN_Controller.psc", file=sys.stderr)
        return
    CONTROLLER.write_text(new, encoding="utf-8")
    print(f"\nProtected {len(names)} authored names -> tools/protected_names.txt and INN_Controller.psc "
          f"({len(literal)} chars). Review the list; move generic labels into tools/generic_names.txt.")


def main() -> int:
    ap = argparse.ArgumentParser(description=__doc__, formatter_class=argparse.RawDescriptionHelpFormatter)
    ap.add_argument("data", type=Path)
    ap.add_argument("--all", action="store_true", help="also list NPCs that classify normally")
    ap.add_argument("--protect", action="store_true",
                    help="write tools/protected_names.txt and update the protected-name list in "
                         "src/INN_Controller.psc (unmatched, non-generic names keep their authored name)")
    ap.add_argument("--filter", default="", help="only show names/EDIDs containing this text")
    args = ap.parse_args()
    files = sorted((f for f in args.data.iterdir() if f.suffix.lower() in (".esm", ".esp", ".esl")),
                   key=lambda f: (f.suffix.lower() == ".esp", f.name.lower()))
    plugins, races = [], {}
    for f in files:
        try:
            pl = parse(f)
        except Exception as exc:       # keep going on one bad plugin
            print(f"  ! {f.name}: {exc}", file=sys.stderr)
            continue
        plugins.append(pl)
        for lid, edid in pl.races.items():
            races[(pl.name.lower(), lid)] = edid
    print(f"Read {len(plugins)} plugins, {sum(len(p.npcs) for p in plugins):,} NPC_ records")

    groups = defaultdict(list)
    unresolved = unique = nonperson = 0
    for pl in plugins:
        for r in pl.npcs:
            if r["flags"] & 0x20:
                unique += 1
                continue
            name = r["full"]
            if isinstance(name, int):
                name = pl.strings.get(name)
            if not name:
                if r["full"] is not None:
                    unresolved += 1
                continue
            race = races.get(pl.resolve(r["race"])) if r["race"] else None
            if race and not any_has(race, "Human", "Ghoul"):
                nonperson += 1
                continue
            if args.filter and not any_has(name + " " + r["edid"], args.filter):
                continue
            group = classify(name, r["level"]) or "PLAIN (unmatched)"
            groups[group].append((name, r["edid"], pl.name, r["level"]))
    print(f"Skipped: {unique:,} unique NPCs, {nonperson:,} non-human race, {unresolved:,} localized names not readable")
    print()
    for group in sorted(groups, key=lambda g: (g != "PLAIN (unmatched)", g)):
        items = groups[group]
        print(f"== {group}: {len(items)} NPC records")
        if group == "PLAIN (unmatched)" or args.all:
            seen = defaultdict(list)
            for name, edid, plugin, level in items:
                seen[name].append((plugin, edid, level))
            for name, rows in sorted(seen.items()):
                plugs = sorted({r[0] for r in rows})
                print(f"   {name!r} x{len(rows)}  e.g. {rows[0][1]} lvl {rows[0][2]}  [{', '.join(plugs)}]")
    if args.protect:
        write_protected(groups.get("PLAIN (unmatched)", []))
    if "PLAIN (unmatched)" in groups:
        print("\nThe PLAIN (unmatched) names get a first name but no prefix. Add a rule to Classify() "
              "(and ClassifyUncached keyword table) for any that should be an enemy/role type.")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
