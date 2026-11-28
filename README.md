# ImmersiveNPCNames - GitHub build

Make this repo **PRIVATE** (it will hold Bethesda's script sources).

## You add once
- `imports/Base.zip`: the Creation Kit Base scripts archive (the workflow extracts the `.psc` files and `Institute_Papyrus_Flags.flg` into `imports/Base/`)
- `imports/F4SE/`: every `.psc` from your F4SE download

Already included: Garden of Eden + Baka `StringUtil` (`imports/Libs`), the mod's scripts (`src`), the plugin (`Data`).

## Build
Upload, then **Actions -> Build ImmersiveNPCNames -> Run workflow** (also runs on every push).
The workflow rebuilds the ESP from `tools/names.txt`, validates all 124 name quests, 12,400 aliases, alias flags and display-name links, then compiles the two Papyrus scripts and packages the finished mod. Download the **ImmersiveNPCNames-mod** artifact: `ImmersiveNPCNames-mod.zip` (plugin + compiled scripts + sources), ready to install with your mod manager.

No F4SE DLL or game installation is needed to build. The repository includes the Base.zip archive and declaration-only F4SE imports; keep this repository private because it contains Bethesda script sources.

## Fallbacks
- Caprica download fails: put `Caprica.exe` in `tools/`.
- Caprica rejects `--flags`: delete the `--flags` line in `.github/workflows/main.yml`.
- Or build locally with your Caprica: `compile_local_caprica.bat`.
- Script errors: send me the red lines.

## Save footprint (0.2.8)
- Runtime Papyrus scripts: one controller quest instance and one short-lived magic-effect script. NPCs do not each receive an attached script.
- The 124 name quests and 12,400 aliases are shared name pools. The controller temporarily adds an NPC to one alias to apply its display name, verifies the result, and immediately removes the reference.
- Every name alias has `Clear Names When Removed` OFF. The display-name override therefore remains on the actor after the temporary alias reference is cleared.
- The `INN_NameSlot` actor value retains the group/sex/name index so the same name can be restored if another system or a cell reset changes it. Settlers use the same one-shot alias process; no alias is held while they remain assigned to a workshop.
- New NPCs do not receive per-actor `OnUnload` registrations. A compatibility event remains to unregister listeners persisted by older versions when those references next unload; scanned references also have any old listener unregistered. Stable skips use only the lightweight `INN_Processed` keyword.
- A 128-entry recent-name cache reduces immediate repeats. It is not a global uniqueness registry, so names can recur after the cache rolls over or a save is loaded.
- Generic non-unique Human/Ghoul NPCs are no longer rejected just because `IsEssential()` or `IsQuestItem()` is true. Those flags occur on quest-spawned/radiant patrol actors; unique NPCs, children, companions, and non-person races remain excluded. Minutemen classification also checks `MinutemenFaction` (Fallout4.esm FormID `00068043`) rather than relying only on a name substring; known visitor/travel/patrol/recruit labels can be replaced while unrelated custom names remain protected.
- The SV2 visitor watch list is transient, capped at Papyrus' 128-element array limit, and compacted when entries are removed.

A `.fos` save was not included with this source archive, so this is a static audit of what the scripts can store, not a claim that a particular save has zero stale entries.


## Raider name tiers (0.2.7)

Ordinary Raiders, Forged and Rust Devils receive a prefix based on their **NPC
level**: Raider (1–8), Marauder (9–20), Psycho (21–29), and Lunatic (30+).
These bands group the vanilla Raider variant levels (1, 4, 9, 14, 21, 30, 39)
into four tiers.
Raider Bosses keep `Raider Boss`; Legendary Raiders keep `Legendary` plus the
matching tier. Existing name-slot group IDs were not renumbered. On upgrade,
previously named Raiders, Forged and Rust Devils keep the same first name and
sex where possible. The recent-name cache avoids recent-code collisions; if the
code was used recently, the migration chooses another available pool entry.
Other saved group IDs and name codes remain stable.


## Name groups and crowd processing (0.2.8)

Nuka-World gang and Hubologist NPCs receive `Operator`, `Disciple`, `Pack`, and
`Hubologist` prefixes. Generic `Trader`, `Merchant`, and `Vendor` actors receive
`Trader` anywhere in the game, including Nuka-World. Wasteland Traveler trader
spawns are included; named unique merchants remain untouched. Caravan Guards
use the existing `Guard` prefix, with classification falling back to the leveled
actor base if a visitor or spawn framework changes the visible name.

The busy scan processes up to 48 new NPCs per 0.25-second pass and inspects up
to 128 nearby references per pass for repair work. This improves crowd throughput
while keeping each Papyrus pass bounded. Forged and Rust Devils use the existing
Raider-tier pools; Trappers and Cultists remain plain-name groups.

Original name-pool group IDs 0–51 remain unchanged. Nuka-World groups 52–59 and
Trader groups 60–61 are appended. Forged and Rust Devils use the existing Raider
tier pools; Trappers and Cultists remain plain-name groups. Existing Nuka-World Raiders migrate to their
gang-specific groups before ordinary Raider level-tier migration. Generic Traders and previously missed Caravan Guards can
move from old plain-name slots to their role pools while retaining their current
first name and sex when the destination code has not been used recently.


## 0.3.0: one-shot names, bounded scanning, real Gunner ranks (ESP changed)

Combines the repair branch's one-shot alias design with the 0.2.9 load fix.

1. One-shot aliases: the controller adds an NPC to its name alias, checks the
   NPC shows the expected name, then removes it. All 12,400 name aliases have
   "Clear Names When Removed" off, so the name stays on the reference. No NPC
   is kept in an alias and no per-NPC `OnUnload` listener is registered.
   Listeners saved by older builds unregister themselves on their next unload.
2. Verify passes no longer re-run the alias transaction for NPCs that already
   show our name. Only an NPC an older build left inside an alias gets the
   one-shot pass, which releases the membership.
3. Scan pacing from 0.2.9: busy passes every 1 s, up to 16 new NPCs and 32
   inspected references per pass (0.2.8: 0.25 s / 48 / 128). The 0.2.8 values
   flooded the Papyrus VM in a real log (157 queued calls).
4. Kept from the repair branch: recent-name cache (128 codes) for duplicate
   avoidance, Forged and Rust Devils in the Raider level tiers (with save
   migration), and another mod's custom name taking priority on restore.

5. Gunners keep the rank their label states (Conscript, Private, Corporal,
   Sergeant, Lieutenant, Captain, Major, Colonel, Brigadier, Commander) instead
   of a level guess. 0.2.8 ranked every Gunner by level alone. New name pools:
   Conscript, Colonel, Brigadier, Commander and their Legendary versions
   (groups 62..69, appended: all 12,531 earlier plugin records are unchanged,
   so saved names keep their meaning). Gunner Mercenaries (merchant escorts)
   get the Guard prefix. Labels with no rank word ("Gunner", "Gunner Sniper",
   "Gunner Visitor") still fall back to the level-based rank.
   Save migration: an already-named Gunner whose saved rank differs from its
   label moves to the right rank on the next repair pass, keeping its first
   name when free; legendary stays legendary.

6. Legendary Forged and Rust Devils keep their faction name at every level:
   "Legendary Forged <name>" and "Legendary Rust Devil <name>" instead of a
   legendary Raider tier. The Forged leader is "Forged Boss <name>" (legendary:
   "Legendary Forged Boss <name>"). Ordinary Forged and Rust Devils keep the
   level-based Raider tiers. New groups 70..73; their name messages use a
   separate FormID block from 0x5000 because 0x880..0x3FFF is full. Saved
   names re-sort on the next repair pass, keeping the first name when free.

7. Scan order and pacing: arrival and backlog passes name the NPCs within
   about 20 m first (up to 16, sharing the 32-reference budget), so the people
   you can see are named in the first pass. Idle passes run every 2 s instead
   of 4 s and skip already-handled NPCs with one call each, so they cost the
   same as before.

Needs in-game confirmation: that names survive alias removal, save/load and
cell reloads. If a name reverts to the base label, the next verify pass
re-applies it (one alias transaction for that NPC).

## Enclave prefix (0.3.1)

Labels containing `Enclave` (Enclave Soldier, Hellfire Trooper, ...) get
`Enclave <Rank> <name>`, e.g. "Enclave Major Ronald". A rank word in the label
wins; otherwise the rank follows the same level ladder as Gunners (Private <8,
Corporal <15, Sergeant <22, Lieutenant <30, Captain <40, Major 40+). Legendary
versions are "Legendary Enclave <Rank> <name>". New groups 74..85; all earlier
groups, FormIDs and saved name codes are unchanged. Rebuild the ESP with
`python tools/build_inn.py tools/names.txt Data/ImmersiveNPCNames.esp`.
