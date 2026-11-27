# Script and save-reference audit

## Plugin structure

- One quest-hosted Papyrus script: `INN_Controller` on `INN_ControllerQuest`.
- One short-lived effect-hosted Papyrus script: `INN_ApplyEffect` on `INN_ApplyEffect`.
- 124 name-pool quests × 100 `RefCollectionAlias` entries = 12,400 alias slots.
- Every alias has one `ALDN` link to a `MESG` display-name record; the validator checks all 12,400 links, confirms there are no orphaned `MESG` records, and verifies the name-clear flag is OFF.
- There are no scripts attached to individual NPCs and no alias-attached scripts. NPCs are references held in shared collection aliases.

## Runtime/save footprint

The controller is the only persistent Papyrus quest script instance. The effect script is a transient magic-effect script invoked by the player's cloak. Named actors can contribute changed-reference data through the `INN_NameSlot` actor value and `INN_Processed` keyword. Name aliases are temporary: the controller adds the actor, verifies the expected display string, then removes it immediately. Because `Clear Names When Removed` is disabled on every alias, the actor keeps the display name without retaining alias membership. No new per-NPC `OnUnload` listener is registered. A compatibility handler unregisters listeners persisted by older builds when those actors next unload; scanned actors also have any old listener unregistered. Settlers use the same temporary assignment path. The 128-entry recent-name cache reduces short-term repeats, but it is not a persistent/global uniqueness index.

## Orphan checks

`tools/validate_inn.py` verifies plugin record counts, alias indexes, all 12,400 alias-to-message references, the exact two VMAD script attachments, alias flag values and the one-shot naming safeguards in the Papyrus source. This is a plugin/source static check, not a save parser.

No `.fos` save was present in the uploaded archive, so it is not possible to count or inspect the actual saved Papyrus instances, remote-event registrations, actor change forms, or any stale references in the user's current save. The source is designed not to attach scripts to NPCs, but only an actual save inspection can confirm what a particular save currently stores.


## Raider tier groups (0.2.7)

Seven groups were appended after the original group IDs: four ordinary Raider
tiers and three additional Legendary tiers. The original `Legendary Raider`
group is reused for the lowest tier. Group IDs 0–44 remain unchanged; this is
important because the encoded group number is stored in the `INN_NameSlot`
actor value in existing saves. A migration moves old ordinary Raider (group 0)
and Legendary Raider (group 23) assignments to their new level tier while
preserving the same sex and first-name index when that name is free in the new
tier. A collision uses the existing free/least-used allocator. The old saved
code is retained until the new alias has been verified. Compared with the
uploaded plugin, all 9,097 shared non-header records are byte-for-byte
identical; the update adds only 14 QUST and 1,400 MESG records. The new plugin
contains 104 name quests, 10,400
aliases and 10,400 linked display-name messages, with zero orphan messages.


## Nuka-World, trader and guard assignment groups (0.2.8)

- Nuka-World gang and Hubologist groups use appended IDs 52–59. The faction
  migration accepts older Plain, ordinary Raider-tier and Legendary
  Raider-tier saved codes, and runs before Raider tier migration.
- Generic Trader/Merchant/Vendor actors use appended groups 60–61
  (Trader / Legendary Trader). This is role-based and global, so traders
  elsewhere in the Commonwealth receive the same prefix. Named unique
  merchants are still excluded by the unique-NPC check.
- Caravan Guards use the existing Guard group ID 1; classification checks the
  leveled actor base after checking the visible label. Older Plain assignments
  can migrate to Guard without changing the saved first-name index when free.
- The crowd scanner is bounded at 48 new actors and 128 inspected references
  per busy pass, with a 0.25-second busy interval. New NPCs receive no individual
  Papyrus script or OnUnload listener; the name code and lightweight processed
  keyword are the saved reference data.
- Original group IDs 0–51 are unchanged. Groups 52–59 (Nuka-World) and 60–61
  (Trader) are appended in the isolated add-on quest FormID range. Forged and
  Rust Devils use the existing Raider-tier groups; Trappers and Cultists remain
  plain. Compared
  with the previous plugin, all 10,511 existing non-header records are
  byte-for-byte unchanged; 20 QUST and 2,000 MESG records are added.
