IMMERSIVE NPC NAMES 0.2.8 ALPHA
===============================
Gives generic NPCs a first name, like Marmo's Immersive Settlers does for
settlers, using the same 200-name list (100 male, 100 female).
Names follow gender. Every group (plain, ranks, roles, legendary) uses
the full list: all 100 male names for men, all 100 female names for women.

What names look like
--------------------
  Gunners ............ rank by level: Private (<8), Corporal (<15),
                       Sergeant (<22), Lieutenant (<30), Captain (<40), Major (40+)
                       "Gunner Conscript" lvl 12  ->  "Corporal Ava"
  Guards ............. "Guard Max"   (Diamond City Security, Neighborhood
                       Watch, Caravan Guard, any name with Guard/Security/
                       Watch/Patrol/Sentry)
  Minutemen .......... "Minuteman Leo" / "Minutewoman Nora"
  Brotherhood ........ keeps the NPC's role: Initiate, Aspirant, Knight,
                       Knight-Sergeant, Knight-Captain, Lancer, Paladin,
                       Scribe, Proctor  ("Brotherhood Paladin" -> "Paladin Max")
  Railroad ........... "Agent Ian"
  Triggermen ......... "Triggerman Cole" / "Triggerwoman Mia"
  Raiders / Forged / Rust Devils ... prefix by NPC level: Raider (1–8),
                       Marauder (9–20), Psycho (21–29), Lunatic (30+)
                       "Raider Scum" lvl 4 -> "Raider Ava"
                       "Raider Veteran" lvl 39 -> "Lunatic Max"
  Raider bosses ...... "Raider Boss Max" (boss title takes precedence)
  Nuka-World ......... "Operator Max", "Disciple Ava", "Pack Max",
                       "Hubologist Nora" (faction-specific prefixes)
  Traders ............ "Trader Max" for generic Trader/Merchant/Vendor NPCs
                       throughout the game, including Nuka-World; named unique
                       merchants keep their authored names
  Institute .......... scientists get "Dr. Mia"
  Legendary .......... "Legendary Raider Max", "Legendary Boss Max" (raider
                       bosses), and the legendary version of every prefix:
                       "Legendary Sergeant Ava", "Legendary Guard Max",
                       "Legendary Paladin Leo", "Legendary Dr. Mia".
                       Plain legendaries: "Legendary Nora".
  No prefix .......... Trappers, Children of Atom, cultists, residents,
                       citizens, generic scavengers,
                       travelers (except Wasteland Traveler trader spawns),
                       drifters, farmers, harbormen, mercenaries, ghouls,
                       SETTLERS, visitors, survivors, workers
  Everyone else ...... WIDE MODE: any other generic human or (non-feral)
                       ghoul NPC gets a plain first name too.

Never renamed
-------------
  - Anything that is not a person: only Human and Ghoul races are named
    (dogs, robots, mutants, creatures never are, whatever their name says)
  - Unique NPCs, companions/player teammates, children
  - NPCs whose name was already changed by something else (a quest's own
    name for them, Immersive Settlers, etc.)
  - Synths, coursers, ferals, super mutants, creatures and robots

Generic, non-unique Human/Ghoul NPCs can be named even when a quest marks them
essential or as a quest object: this changes only the display name, not the
actor reference or quest state. Unique NPCs remain excluded. If a quest or
another mod already supplied a custom display name, that name normally wins;
recognized visitor/travel labels are exceptions so those generic spawns can be
named as well.

How long names last
-------------------
  - An NPC keeps its name when you leave and come back.
  - When its cell resets (the game respawns that area), the new NPC there
    gets a new random name.
  - Naming uses a temporary alias assignment. "Clear Names When Removed"
    is off, so the display name remains on the NPC after the alias reference
    is removed. No per-NPC OnUnload listener is added.
  - INN_NameSlot retains the group, sex and name index so the name can be
    restored if another system or a cell reset changes the display name.
  - Settlers and SV2 visitors use the same one-shot alias process. Recruitment
    is still caught by WorkshopParent.WorkshopAddActor and the transient watch
    timer fallback.
  - Dead NPCs clear the mod's name code and processed marker. A compatibility
    handler removes old OnUnload registrations saved by earlier versions.
  - Raider, Forged and Rust Devil tier migrations preserve first name/sex where
    possible. A 128-entry recent-name cache avoids immediate repeats; collisions
    or names repeated after cache rollover are possible.
  - When you return, the name comes back within about a second.

Your other mods
---------------
  - Settlement Visitors 2:
      * While visiting: "Gunner Visitor", "BOS Scribe Visitor", "Raider Visitor",
        "Minuteman Visitor", "Caravan Guard Visitor", "Resident Visitor",
        "Settler Visitor" etc. get a name like any other NPC.
      * RECRUITING: the name you saw is the name the settler keeps. The
        name is stored on the actor after the temporary alias is removed; the
        saved name code can restore it if the display name is displaced.
        The moment you recruit, our
        name replaces the random one SV2 hands out itself (SV2's "Their name
        is: ..." box may still show SV2's name for that one moment).
  - ALL SETTLERS (vanilla ones too): every settler keeps one name for good.
      * Settlers you ALREADY have (generic "Settler", visitors recruited before
        this version or before you installed this mod, settlers named by SV2
        or Immersive Settlers) get ONE random plain first name the next time
        you are near them, and keep it. Our names replace the other mods'
        names, so all your settlers end up named the same way.
      * Unique settlers (Sturges, Preston, Mama Murphy...) are never touched.
      * Pets, creatures and robots among SV2's visitors (Pet Dog Visitor,
        FEV Hound, Deathclaw, Assaultron...) are never named.
      * Works with SV2's paid recruiting; nothing to configure in either mod.
  - NPCs Travel (fo4_npcs_travel.esp): it does not rename anyone. Its NPCs
    use vanilla names (Raider, Gunner, Minuteman, Harborman...), so they are
    covered. Its dogs and robots ("Guard Dog", "Gunner Sentry Bot",
    "Brotherhood Mr Gutsy") are NOT named (0.1.6 would have named them).
  - Immersive Settlers: not needed anymore (this mod names settlers too).
    Remove it, as you planned, so the two don't fight over settlers.
  No patches needed: NPCs are recognized by their in-game name, not by
  plugin.

Performance
-----------
When you load a save, arrive somewhere or enter a new area, and every 4
seconds otherwise, the mod looks for NPCs within about 112 m. During a backlog,
it inspects at most 128 references and handles at most 48 new NPCs every 0.25
seconds, rotating through larger crowds so early failures cannot starve later
actors. A repair pass continues across timer ticks until the nearby list has
been checked. Stable skips are tagged without per-actor unload registrations;
transient failures remain retryable.

Requirements
------------
  - F4SE
  - Baka Framework (StringUtil.Find)

Save footprint (0.2.8)
----------------------
There are two mod Papyrus scripts: one controller quest instance and one
short-lived magic-effect script. NPCs do not each receive an attached script.
The 124 name quests and 12,400 aliases are shared name pools, not 12,400 running
scripts. NPCs are attached to a name alias only for the short assignment
transaction; Clear Names When Removed is disabled, so the reference keeps its
name after alias removal. No new per-NPC unload listeners are registered.
INN_NameSlot and INN_Processed remain the lightweight per-reference save data.
Dead NPCs clear their code and processed marker. A compatibility hook unregisters
old listeners persisted by previous releases when those actors unload.
A 128-entry recent-name cache reduces immediate repeats but is not a global
uniqueness registry.
The SV2 watch list is compacted when entries are removed.

The source archive does not include a .fos save, so these are static findings
about the implementation, not a direct audit of an individual save.

Install
-------
1. Back up your save.
2. Run the GitHub Actions build and download the ImmersiveNPCNames-mod artifact,
   or compile both scripts locally as described in BUILD_INFO.txt. The raw Data
   folder in this source repository contains only the ESP; it is not the finished
   install until both compiled PEX files are present in Data/Scripts.
3. Install the finished artifact with your mod manager and enable
   ImmersiveNPCNames.esp. Do not rename it.

Uninstall: remove the plugin; names disappear with it.

Credits: name list from Marmo1233 - Immersive Settlers. Ask Marmo1233
before uploading this anywhere public.


Raider naming (0.2.7)
---------------------
Ordinary Raiders, Forged and Rust Devils receive a level-tier
prefix from NPC level: Raider (1–8), Marauder (9–20), Psycho (21–29), Lunatic
(30+). Raider Bosses keep "Raider Boss". Legendary tiers follow the same rule.
Old ordinary / legendary assignments preserve first name and sex where possible;
the recent-name cache can choose a new index if the old one was used recently.
Existing group IDs were not renumbered, and interrupted migrations remain retryable.


Nuka-World / Traders / crowd throughput (0.2.8)
------------------------------------------------
1. Added Operator, Disciple, Pack and Hubologist faction prefix pools. Existing
   Nuka-World gang actors saved as Plain or Raider-tier names migrate to their
   faction-specific pool before ordinary Raider tier migration.
2. Added Trader and Legendary Trader pools. Generic Trader, Merchant and Vendor
   labels receive Trader names globally; Nuka-World Wasteland Traveler trader
   spawns are also covered. Named unique market merchants remain untouched.
3. Caravan Guards continue to use the Guard pool. Classification now checks
   the leveled actor base when a spawn system shortens or replaces the display
   label, and old Plain assignments migrate to Guard while preserving names.
4. Busy crowd throughput raised to 48 new actors per 0.25-second pass, with up
   to 128 nearby references inspected for repair work. Nuka faction membership
   checks are gated behind ambiguous Raider/Gang/Nuka labels to avoid four
   faction checks on ordinary settlers, guards and traders.
5. Group IDs 60–61 are appended; existing groups 0–59 remain unchanged.
   Result: 124 name-pool quests, 12,400 aliases, 12,400 linked MESG records,
   and exactly two Papyrus script attachments.
