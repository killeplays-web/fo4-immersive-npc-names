"""Builds ImmersiveNPCNames.esp. Usage: build_inn.py names.txt out.esp"""
import struct, sys

LOAD = 0x01000000
FV = 0x83

def sub(sig, data):
    assert len(data) < 0x10000, (sig, len(data))
    return sig.encode() + struct.pack('<H', len(data)) + data
def z(s): return s.encode('cp1252') + b'\0'
def lenstr(s):
    b = s.encode('cp1252'); return struct.pack('<H', len(b)) + b
def record(sig, fid, subs, flags=0):
    d = b''.join(subs)
    return sig.encode() + struct.pack('<IIIIHH', len(d), flags, fid, 0, FV, 0) + d
def group(label, recs):
    body = b''.join(recs)
    return b'GRUP' + struct.pack('<I', 24 + len(body)) + label.encode() + struct.pack('<IHHHH', 0, 0, 0, 0, 0) + body
def ctda(op, comp, func, p1=0):
    return sub('CTDA', struct.pack('<B3sfHHIIIIi', op << 5, b'\0\0\0', comp, func, 0, p1, 0, 0, 0, -1))
def script_entry(name): return lenstr(name) + struct.pack('<BH', 0, 0)
def vmad(name): return sub('VMAD', struct.pack('<hhH', 6, 2, 1) + script_entry(name))

EQ = 0
F_GET_DEAD, F_HAS_KEYWORD, F_HAS_MAGIC_EFFECT = 46, 560, 214

ID_CTRL, ID_KYWD, ID_MGEF_APPLY, ID_SPEL_APPLY, ID_MGEF_CLOAK, ID_SPEL_CLOAK, ID_AVIF = [LOAD | x for x in range(0x800, 0x807)]
NAME_QUEST_BASE = 0x810
NUKA_QUEST_BASE = 0x4000  # separate block; 0x810..0x887 would collide with legacy MESG IDs

BOS = ['Initiate', 'Aspirant', 'Knight', 'Knight-Sergeant', 'Knight-Captain', 'Lancer', 'Paladin', 'Scribe', 'Proctor']
RANKS = ['Private', 'Corporal', 'Sergeant', 'Lieutenant', 'Captain', 'Major']
BASE = ([('Guard', 'Guard', 'Guard')] + [(r, r, r) for r in RANKS] + [('Minutemen', 'Minuteman', 'Minutewoman')]
        + [(b.replace('-', ''), b, b) for b in BOS] + [('Agent', 'Agent', 'Agent'), ('Triggerman', 'Triggerman', 'Triggerwoman')])
# (tag, male prefix, female prefix, names per gender)   -- indexes must match INN_Controller.psc
GROUPS = ([('Plain', '', '', 100)]                                   # 0
          + [(t, m, f, 100) for t, m, f in BASE]                         # 1..19
          + [('RaiderBoss', 'Raider Boss', 'Raider Boss', 100),          # 20
             ('Doctor', 'Dr.', 'Dr.', 100),                              # 21
             ('LegendaryPlain', 'Legendary', 'Legendary', 100),          # 22
             ('LegendaryRaider', 'Legendary Raider', 'Legendary Raider', 100),  # 23
             ('LegendaryBoss', 'Legendary Boss', 'Legendary Boss', 100)]        # 24
          + [('Legendary' + t, 'Legendary ' + m, 'Legendary ' + f, 100) for t, m, f in BASE]  # 25..43
          + [('LegendaryDoctor', 'Legendary Dr.', 'Legendary Dr.', 100)]    # 44
          + [('Raider', 'Raider', 'Raider', 100),                               # 45
             ('Marauder', 'Marauder', 'Marauder', 100),                         # 46
             ('Psycho', 'Psycho', 'Psycho', 100),                               # 47
             ('Lunatic', 'Lunatic', 'Lunatic', 100),                            # 48
             ('LegendaryMarauder', 'Legendary Marauder', 'Legendary Marauder', 100), # 49
             ('LegendaryPsycho', 'Legendary Psycho', 'Legendary Psycho', 100),       # 50
             ('LegendaryLunatic', 'Legendary Lunatic', 'Legendary Lunatic', 100),    # 51
             ('Operator', 'Operator', 'Operator', 100),                             # 52
             ('Disciple', 'Disciple', 'Disciple', 100),                             # 53
             ('Pack', 'Pack', 'Pack', 100),                                         # 54
             ('Hubologist', 'Hubologist', 'Hubologist', 100),                       # 55
             ('LegendaryOperator', 'Legendary Operator', 'Legendary Operator', 100), # 56
             ('LegendaryDisciple', 'Legendary Disciple', 'Legendary Disciple', 100), # 57
             ('LegendaryPack', 'Legendary Pack', 'Legendary Pack', 100),             # 58
             ('LegendaryHubologist', 'Legendary Hubologist', 'Legendary Hubologist', 100), # 59
             ('Trader', 'Trader', 'Trader', 100),                                   # 60
             ('LegendaryTrader', 'Legendary Trader', 'Legendary Trader', 100),     # 61
             # 0.3.0: Gunner ranks missing before (appended: groups 0..61 and their IDs are unchanged)
             ('Conscript', 'Conscript', 'Conscript', 100),                         # 62
             ('Colonel', 'Colonel', 'Colonel', 100),                               # 63
             ('Brigadier', 'Brigadier', 'Brigadier', 100),                         # 64
             ('Commander', 'Commander', 'Commander', 100),                         # 65
             ('LegendaryConscript', 'Legendary Conscript', 'Legendary Conscript', 100), # 66
             ('LegendaryColonel', 'Legendary Colonel', 'Legendary Colonel', 100),       # 67
             ('LegendaryBrigadier', 'Legendary Brigadier', 'Legendary Brigadier', 100), # 68
             ('LegendaryCommander', 'Legendary Commander', 'Legendary Commander', 100), # 69
             # 0.3.0: faction names for legendary Forged/Rust Devils and the Forged boss
             ('LegendaryForged', 'Legendary Forged', 'Legendary Forged', 100),           # 70
             ('LegendaryRustDevil', 'Legendary Rust Devil', 'Legendary Rust Devil', 100), # 71
             ('ForgedBoss', 'Forged Boss', 'Forged Boss', 100),                          # 72
             ('LegendaryForgedBoss', 'Legendary Forged Boss', 'Legendary Forged Boss', 100)] # 73
          # 0.3.1: Enclave ranks (level-based, same ladder as Gunners): 74..79, legendary 80..85
          + [('Enclave' + r, 'Enclave ' + r, 'Enclave ' + r, 100) for r in RANKS]
          + [('LegendaryEnclave' + r, 'Legendary Enclave ' + r, 'Legendary Enclave ' + r, 100) for r in RANKS])
assert len(GROUPS) == 86
# Name messages: groups 0..69 run contiguously from 0x880 and end below the
# add-on quest block at 0x4000; groups 70+ use their own block from 0x5000.
HIGH_GROUP, HIGH_MESG_BASE = 70, 0x5000
assert 0x880 + sum(2 * c for t, m, f, c in GROUPS[:HIGH_GROUP]) <= NUKA_QUEST_BASE
assert NUKA_QUEST_BASE + (len(GROUPS) - 52) * 2 <= HIGH_MESG_BASE
NAMES_PLAIN = 100

lines = dict(l.split(':', 1) for l in open(sys.argv[1]).read().splitlines())
male, female = lines['M'].split(','), lines['F'].split(',')
assert len(male) >= NAMES_PLAIN and len(female) >= NAMES_PLAIN

next_id = [0x880]
def new_id():
    v = LOAD | next_id[0]; next_id[0] += 1; return v

mesgs, quests = [], []
for g, (tag, pm, pf, count) in enumerate(GROUPS):
    if g == HIGH_GROUP:
        next_id[0] = HIGH_MESG_BASE
    for sex, (pool, prefix) in enumerate([(male, pm), (female, pf)]):
        picks = (male if sex == 0 else female)[:NAMES_PLAIN]  # full gender-matched list in every group
        qid_local = NAME_QUEST_BASE + g * 2 + sex if g < 52 else NUKA_QUEST_BASE + (g - 52) * 2 + sex
        qid = LOAD | qid_local
        alias_subs, alias_vmad = [], b''
        for i, first in enumerate(picks):
            shown = f'{prefix} {first}' if prefix else first
            mid = new_id()
            mesgs.append(record('MESG', mid, [
                sub('EDID', z(f'INN_{tag}_{"MF"[sex]}_{first}')), sub('DESC', z('')), sub('FULL', z(shown)),
                sub('INAM', struct.pack('<I', 0)), sub('DNAM', struct.pack('<I', 0)), sub('TNAM', struct.pack('<I', 2))]))
            alias_subs += [
                sub('ALCS', struct.pack('<I', i)), sub('ALMI', b'\0'),
                sub('ALST', struct.pack('<I', i)), sub('ALID', z(f'{"MF"[sex]}_{first}')),
                sub('FNAM', struct.pack('<I', 0x2 | 0x8 | 0x10)),  # Optional, Allow Reuse, Allow Dead; retain Display Name after RemoveRef
                sub('ALDN', struct.pack('<I', mid)), sub('VTCK', struct.pack('<I', 0)), sub('ALED', b'')]
        qvmad = (struct.pack('<hhH', 6, 2, 0) + struct.pack('<bH', 2, 0) + lenstr('')
                 + struct.pack('<H', len(picks)) + alias_vmad)
        quests.append(record('QUST', qid, [
            sub('EDID', z(f'INN_Names_{tag}_{"MF"[sex]}')),
            sub('FULL', z(f'INN Names {tag} {"MF"[sex]}')),
            sub('DNAM', struct.pack('<HBB', 0x0001, 5, 0x37) + b'\0' * 8),  # start game enabled, low priority
            sub('NEXT', b''), sub('ANAM', struct.pack('<I', len(picks)))] + alias_subs))

ctrl = record('QUST', ID_CTRL, [
    sub('EDID', z('INN_ControllerQuest')),
    sub('VMAD', struct.pack('<hhH', 6, 2, 1) + script_entry('INN_Controller') + struct.pack('<bH', 2, 0) + lenstr('') + struct.pack('<H', 0)),
    sub('FULL', z('Immersive NPC Names')),
    sub('DNAM', struct.pack('<HBB', 0x0001, 30, 0x37) + b'\0' * 8),
    sub('NEXT', b''), sub('ANAM', struct.pack('<I', 0))])
quests.insert(0, ctrl)

avif = record('AVIF', ID_AVIF, [sub('EDID', z('INN_NameSlot')), sub('DESC', z('')),
    sub('NAM0', struct.pack('<f', 0.0)), sub('AVFL', struct.pack('<I', 0x400)), sub('NAM1', struct.pack('<I', 8))])
kywd = record('KYWD', ID_KYWD, [sub('EDID', z('INN_Processed')), sub('TNAM', struct.pack('<I', 0))])

def mgef(fid, edid, name, script, archetype, cast, delivery, assoc=0):
    flags = 0x10 | 0x400 | 0x800 | 0x8000 | 0x04000000 | 0x08000000 | 0x10000000
    if cast == 0:
        flags |= 0x200  # no duration for the constant cloak
        flags &= ~0x400  # the cloak's magnitude IS its radius: never flag it "No Magnitude"
    data = struct.pack('<IfIIIHHIfIIIIffffIIIIIIIIIIfIfIIIIIIIff',
        flags, 0.0, assoc, 0, 0, 0, 0, 0, 0.0, 0, 0, 0, 0, 0.0, 0.0, 0.0, 0.0,
        archetype, 0, 0, 0, cast, delivery, 0, 0, 0, 0, 0.0, 0, 1.0, 0, 0, 0, 0, 0, 0, 2, 0.0, 0.0)
    assert len(data) == 152
    s = [sub('EDID', z(edid))]
    if script: s.append(vmad(script))
    s += [sub('FULL', z(name)), sub('DATA', data)]
    return record('MGEF', fid, s)

def spel(fid, edid, typ, cast, target, effect, mag, dur, conds):
    return record('SPEL', fid, [
        sub('EDID', z(edid)), sub('OBND', b'\0' * 12), sub('FULL', z('Immersive NPC Names')), sub('DESC', z('')),
        sub('SPIT', struct.pack('<IIIfIIffI', 0, 0x1 | 0x80000, typ, 0.0, cast, target, 0.0, 0.0, 0)),
        sub('EFID', struct.pack('<I', effect)), sub('EFIT', struct.pack('<fII', mag, 0, dur))] + conds)

mgef_apply = mgef(ID_MGEF_APPLY, 'INN_ApplyEffect', 'INN Apply', 'INN_ApplyEffect', 1, 1, 1)
mgef_cloak = mgef(ID_MGEF_CLOAK, 'INN_CloakEffect', 'INN Cloak', None, 35, 0, 0, assoc=ID_SPEL_APPLY)
spel_apply = spel(ID_SPEL_APPLY, 'INN_ApplySpell', 0, 1, 1, ID_MGEF_APPLY, 0.0, 5,
                  [ctda(EQ, 0.0, F_HAS_KEYWORD, ID_KYWD), ctda(EQ, 0.0, F_GET_DEAD), ctda(EQ, 0.0, F_HAS_MAGIC_EFFECT, ID_MGEF_APPLY), ctda(EQ, 2.0, F_GET_DEAD)])
spel_cloak = spel(ID_SPEL_CLOAK, 'INN_CloakAbility', 4, 0, 0, ID_MGEF_CLOAK, 400.0, 0, [ctda(EQ, 2.0, F_GET_DEAD)])

groups = [group('KYWD', [kywd]), group('AVIF', [avif]), group('MGEF', [mgef_apply, mgef_cloak]), group('SPEL', [spel_apply, spel_cloak]),
          group('QUST', quests), group('MESG', mesgs)]
nrec = 1 + 1 + 2 + 2 + len(quests) + len(mesgs)
# HEDR next-object ID must be above both generated message IDs and the isolated
# add-on name-quest FormID block (groups 52 and up).
next_id[0] = max(next_id[0], NUKA_QUEST_BASE + (len(GROUPS) - 52) * 2)
tes4 = record('TES4', 0x0, [
    sub('HEDR', struct.pack('<fII', 1.0, nrec + len(groups), next_id[0])),
    sub('CNAM', z('Immersive NPC Names')),
    sub('SNAM', z('First names with ranks/roles for generic NPCs. Name list from Marmo1233 - Immersive Settlers.')),
    sub('MAST', z('Fallout4.esm')), sub('DATA', b'\0' * 8)])  # too many records for ESL
out = tes4 + b''.join(groups)
open(sys.argv[2], 'wb').write(out)
print('wrote', len(out), 'bytes;', len(quests), 'quests;', len(mesgs), 'names')
