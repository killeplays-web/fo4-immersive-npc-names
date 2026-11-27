# ImmersiveNPCNames - GitHub build

Make this repo **PRIVATE** (it will hold Bethesda's script sources).

## You add once
- `imports/Base/`: every vanilla `.psc` from the Creation Kit's `Base.zip` + `Institute_Papyrus_Flags.flg`
- `imports/F4SE/`: every `.psc` from your F4SE download

Already included: Garden of Eden + Baka `StringUtil` (`imports/Libs`), the mod's scripts (`src`), the plugin (`Data`).

## Build
Upload, then **Actions -> Build ImmersiveNPCNames -> Run workflow** (also runs on every push).
The workflow validates the plugin's 124 name quests, all 12,400 alias-to-message links, and the two script attachments before compiling. Download the **ImmersiveNPCNames-mod** artifact: `ImmersiveNPCNames-mod.zip` is the finished mod (plugin + compiled scripts + sources), ready to install with your mod manager.

Nothing here needs F4SE's DLL or game files to build. The only thing GitHub can't fetch for you is Base + F4SE `.psc` (copyrighted / your downloads).

## Fallbacks
- Caprica download fails: put `Caprica.exe` in `tools/`.
- Caprica rejects `--flags`: delete the `--flags` line in `.github/workflows/main.yml`.
- Or build locally with your Caprica: `compile_local_caprica.bat`.
- Script errors: send me the red lines.

## Save footprint (0.2.8)
- Runtime Papyrus scripts: one controller quest instance and one short-lived magic-effect script. NPCs do not each receive an attached script.
- The 124 name quests and 12,400 aliases are shared name pools; only aliases actually used by an NPC receive that NPC reference.
- For ordinary living NPCs, the alias membership and `OnUnload` event registration are removed when the reference unloads. The `INN_NameSlot` actor value is intentionally retained so the same name can be restored when the NPC loads again; a cell reset can discard it.
- Settlers keep their alias membership while assigned to a workshop. An unload hook now releases the membership if they have been dismissed; their name code remains so the same name can be restored later.
- Stable skips use `INN_Processed` to avoid repeated checks but do not get per-actor Papyrus event registrations; their keyword is a lightweight cache tag, not an alias reference. Repair passes can reconsider them after a load or location change. Named actors alone get an `OnUnload` registration to release their alias; dead named actors also clear the name code and processed keyword.
- Generic non-unique Human/Ghoul NPCs are no longer rejected just because `IsEssential()` or `IsQuestItem()` is true. Those flags occur on quest-spawned/radiant patrol actors; unique NPCs, children, companions, and non-person races remain excluded. Minutemen classification also checks `MinutemenFaction` (Fallout4.esm FormID `00068043`) rather than relying only on a name substring; known visitor/travel/patrol/recruit labels can be replaced while unrelated custom names remain protected.
- Assigned settlers retain the alias and unload listener needed to detect dismissal; stable skips do not retain unload listeners. The SV2 visitor watch list is transient, capped at Papyrus' 128-element array limit, and compacted when entries are removed.

A `.fos` save was not included with this source archive, so this is a static audit of what the scripts can store, not a claim that a particular save has zero stale entries.


## Raider name tiers (0.2.7)

Ordinary Raider NPCs receive a prefix based on their **NPC level**: Raider (1–8),
Marauder (9–20), Psycho (21–29), and Lunatic (30+). These bands group the
vanilla Raider variant levels (1, 4, 9, 14, 21, 30, 39) into four tiers.
Raider Bosses keep `Raider Boss`; Legendary Raiders keep `Legendary` plus the
matching tier. Existing name-slot group IDs were not renumbered. On upgrade,
previously named Raiders keep the same first name and sex when that name is
free in the destination tier; a collision uses the normal free/least-used
allocator. Other saved names keep their prior assignments.


## Name groups and crowd processing (0.2.8)

Nuka-World gang and Hubologist NPCs receive `Operator`, `Disciple`, `Pack`, and
`Hubologist` prefixes. Generic `Trader`, `Merchant`, and `Vendor` actors receive
`Trader` anywhere in the game, including Nuka-World. Wasteland Traveler trader
spawns are included; named unique merchants remain untouched. Caravan Guards
use the existing `Guard` prefix, with classification falling back to the leveled
actor base if a visitor or spawn framework changes the visible name.

The busy scan processes up to 48 new NPCs per 0.25-second pass and inspects up
to 128 nearby references per pass for repair work. This improves crowd throughput
while keeping each Papyrus pass bounded.

Original name-pool group IDs 0–51 remain unchanged. Nuka-World groups 52–59 and
Trader groups 60–61 are appended. Existing Nuka-World Raiders migrate to their
gang-specific groups before ordinary Raider level-tier migration. Generic Traders and previously missed Caravan Guards can
move from old plain-name slots to their role pools while retaining their current
first name and sex when the matching destination slot is free.
