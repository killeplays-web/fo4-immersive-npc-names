"""Summarize the [INN] lines of a Fallout 4 Papyrus.0.log.

Usage: python tools/analyze_log.py path/to/Papyrus.0.log

Shows what was named per label/group, which labels fell through to plain names
(no prefix), skips and errors, scan activity, and the locations visited, so a
test session can be checked without reading the whole log.
"""
from __future__ import annotations

import re
import sys
from collections import Counter, defaultdict
from pathlib import Path

SRC = Path(__file__).resolve().parents[1] / "src" / "INN_Controller.psc"
NAMED = re.compile(r"\[INN\] named \[Actor < \((\w+)\)>\] '(.*?)' -> '(.*?)' \(group (\d+), slot (\d+)\)")
UNCLASS = re.compile(r"\[INN\] unclassified label '(.*?)' \(base '(.*?)', level (\d+)\)")
SKIP = re.compile(r"\[INN\] skip \[Actor < \((\w+)\)>\] '(.*?)': (.*)")
SCAN = re.compile(r"\[INN\] scan: (\d+) NPCs within [\d.]+, (\d+) new, (\d+) repaired")
LOC = re.compile(r"player changed location from \[Location <(\w*)[^>]*>\] to \[Location <(\w*)")
RAIDERISH = ("raider", "forged", "rust devil", "gunner", "operator", "disciple", "pack",
             "scavver", "psycho", "scum", "waster", "survivalist", "veteran", "sniper")


def group_names() -> dict[int, str]:
    names = {}
    if SRC.exists():
        for m in re.finditer(r"(?m)^Int Property G_(\w+) = (\d+) ", SRC.read_text(encoding="utf-8")):
            names.setdefault(int(m.group(2)), m.group(1))
    return names


def main(argv: list[str]) -> int:
    if len(argv) != 2:
        print(__doc__)
        return 2
    lines = Path(argv[1]).read_text(encoding="utf-8", errors="replace").splitlines()
    gnames = group_names()
    named = defaultdict(Counter)       # label -> group counter
    unclass = Counter()
    skips = Counter()
    errors = Counter()
    scans = [0, 0, 0, 0]
    locs = Counter()
    inn = 0
    for line in lines:
        if "[INN]" in line:
            inn += 1
            if m := NAMED.search(line):
                named[m.group(2)][int(m.group(4))] += 1
            elif m := UNCLASS.search(line):
                unclass[(m.group(1), m.group(2))] += 1
            elif m := SKIP.search(line):
                skips[(m.group(2), m.group(3))] += 1
            elif m := SCAN.search(line):
                scans[0] += 1
                scans[1] = max(scans[1], int(m.group(1)))
                scans[2] += int(m.group(2))
                scans[3] += int(m.group(3))
            elif "ERROR" in line or "WARNING" in line:
                errors[re.sub(r"^\[[^\]]*\] \[INN\] ", "", re.sub(r"\(\w{8}\)", "(ID)", line))[:140]] += 1
        elif m := LOC.search(line):
            locs[m.group(2)] += 1

    print(f"{len(lines):,} log lines, {inn} [INN] lines")
    if inn == 0:
        print("No [INN] lines: the script never ran or DebugLog is off.")
    print(f"\nNamed labels ({sum(sum(c.values()) for c in named.values())} total):")
    plain_ids = {0, 22}   # Plain, LegendaryPlain
    suspicious = []
    for label, groups in sorted(named.items(), key=lambda kv: -sum(kv[1].values())):
        desc = ", ".join(f"{gnames.get(g, g)}x{n}" for g, n in groups.most_common())
        flag = ""
        if set(groups) <= plain_ids and any(w in label.lower() for w in RAIDERISH):
            flag = "   <-- no prefix, but label looks like a faction/enemy"
            suspicious.append(label)
        print(f"  {label!r}: {desc}{flag}")
    if unclass:
        print("\nUnclassified labels (got plain names; candidates for new Classify() rules):")
        for (shown, base), n in unclass.most_common():
            print(f"  {n:4d}  shown={shown!r} base={base!r}")
    if skips:
        print("\nSkipped:")
        for (who, why), n in skips.most_common(15):
            print(f"  {n:4d}  {who!r}: {why}")
    if errors:
        print("\nErrors / warnings:")
        for text, n in errors.most_common(10):
            print(f"  {n:4d}  {text}")
    print(f"\nScans: {scans[0]} passes, peak {scans[1]} NPCs in range, {scans[2]} new, {scans[3]} repaired")
    if locs:
        print("Locations entered: " + ", ".join(f"{k or '?'} x{v}" for k, v in locs.most_common(12)))
        if not any("diamond" in k.lower() for k in locs):
            print("  (no Diamond City location in this log)")
    if suspicious:
        print(f"\nRESULT: {len(suspicious)} label(s) named without a prefix: {suspicious}")
        return 1
    print("\nRESULT: no prefix problems detected.")
    return 0


if __name__ == "__main__":
    raise SystemExit(main(sys.argv))
