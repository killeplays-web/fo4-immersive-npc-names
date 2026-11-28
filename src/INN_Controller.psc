Scriptname INN_Controller extends Quest

; Immersive NPC Names 0.3.0 Alpha
; Gives generic NPCs (guards, gunners, raiders, residents, Minutemen,
; Brotherhood, Railroad, Triggermen...) a first name, with a rank or role
; prefix where it fits: "Guard Max", "Sergeant Ava", "Paladin Leo",
; "Marauder Nora", "Lunatic Max", "Operator Nora", "Disciple Max", or "Pack Ava".
;
; How names are applied: each name is a quest RefCollectionAlias with a Display
; Name. The controller adds the NPC, verifies the assigned text, then removes
; it immediately. "Clear Names When Removed" is off, so the display name stays
; on the reference without a per-NPC OnUnload listener.
;
; How NPCs are found: the controller scans nearby ActorTypeNPC references.
; The player cloak / short effect is retained as a secondary path, but the scan
; is authoritative. A reference is marked processed only after a stable skip or
; a verified name-slot assignment; transient failures stay eligible for retry.
; Non-unique essential/quest-flagged people remain eligible: radiant patrols and
; visitor spawns commonly carry these flags, and a display-name override does
; not alter their quest state. Unique NPCs are still excluded above.
;
; Settlers: anyone living in one of your settlements (vanilla settlers and
; recruited Settlement Visitors 2 visitors) gets a persistent name. A visitor
; keeps the name it had before recruitment; a settler without one gets ONE plain
; first-name roll, replacing another mod's recruit name. Only the saved name code
; remains after the temporary alias membership is released.
;
; Requires: F4SE (GetDisplayName/GetName), Baka Framework (StringUtil.Find),
; and the vanilla Base scripts when compiling (WorkshopNPCScript).

String Property PluginName = "ImmersiveNPCNames.esp" AutoReadOnly Hidden
Int Property CloakAbilityID = 0x000805 AutoReadOnly Hidden
Int Property ProcessedKeywordID = 0x000801 AutoReadOnly Hidden
Int Property FirstNameQuestID = 0x000810 AutoReadOnly Hidden
Int Property NukaNameQuestID = 0x004000 AutoReadOnly Hidden ; isolated range, avoids legacy MESG FormIDs
Int Property NameSlotAVID = 0x000806 AutoReadOnly Hidden

; Settlement Visitors 2 (local form id of VisitorOriginalNPCKeyword, on every SV2 NPC base)
String Property SV2PluginName = "SettlementVisitors2.esm" AutoReadOnly Hidden
Int Property SV2OriginalKeywordID = 0x000AF9 AutoReadOnly Hidden
Int Property WorkshopParentID = 0x02058E AutoReadOnly Hidden   ; WorkshopParent quest, Fallout4.esm
Int Property ActorTypeNPCID = 0x013794 AutoReadOnly Hidden     ; ActorTypeNPC keyword, Fallout4.esm
Int Property MinutemenFactionID = 0x00068043 AutoReadOnly Hidden ; MinutemenFaction, Fallout4.esm

; Nuka-World optional faction forms (local FormIDs in DLCNukaWorld.esm).
String Property NukaWorldPluginName = "DLCNukaWorld.esm" AutoReadOnly Hidden
Int Property DisciplesFactionID = 0x0000F438 AutoReadOnly Hidden
Int Property OperatorsFactionID = 0x0000F439 AutoReadOnly Hidden
Int Property PackFactionID = 0x0000F43A AutoReadOnly Hidden
Int Property HubologistFactionID = 0x0000CC95 AutoReadOnly Hidden

; Finding NPCs (0.2.5+): look for nearby NPCs in bounded, rotating chunks. A
; verification pass continues over multiple timer ticks until the whole nearby
; list has been checked. The scan reacts to what happens:
;  - right away after loading a save and when you change location;
;  - about a second after you enter a new cell (its NPCs are still loading);
;  - again quickly while there is a backlog (more new NPCs than ScanMaxPerTick);
;  - otherwise only every ScanIdleInterval seconds, for NPCs walking into range.
; (The cloak ability alone never reached anyone in testing; it stays on as a harmless extra.)
Float Property ScanIdleInterval = 2.0 AutoReadOnly Hidden     ; 0.3.0: was 4 s; idle passes now cost one call per NPC
Float Property ScanBusyInterval = 1.0 AutoReadOnly Hidden     ; backlog: keep going (0.2.8 used 0.25 s)
Float Property ScanSettleInterval = 1.0 AutoReadOnly Hidden   ; just arrived somewhere
Float Property ScanRadius = 8000.0 AutoReadOnly Hidden        ; game units, about 112 m; avoid scanning an unnecessarily wide crowd
Int Property ScanMaxPerTick = 16 AutoReadOnly Hidden          ; new NPCs per pass (0.2.8 used 48)
Float Property ScanNearRadius = 1400.0 AutoReadOnly Hidden    ; about 20 m: on arrival/backlog passes, name these first
Int Property ScanNearMaxPerTick = 16 AutoReadOnly Hidden      ; near-ring references inspected (shares the 32 budget)
Int Property ScanInspectMaxPerTick = 32 AutoReadOnly Hidden    ; references inspected per pass (0.2.8 used 128)
Int Property ScanTimerID = 2 AutoReadOnly Hidden

; Group numbers (must match Tools/build_inn.py)
Int Property G_Plain = 0 AutoReadOnly Hidden
Int Property G_Guard = 1 AutoReadOnly Hidden
Int Property G_Private = 2 AutoReadOnly Hidden    ; Gunner ranks 2..7 (Private..Major)
Int Property G_Minutemen = 8 AutoReadOnly Hidden
Int Property G_Initiate = 9 AutoReadOnly Hidden
Int Property G_Aspirant = 10 AutoReadOnly Hidden
Int Property G_Knight = 11 AutoReadOnly Hidden
Int Property G_KnightSergeant = 12 AutoReadOnly Hidden
Int Property G_KnightCaptain = 13 AutoReadOnly Hidden
Int Property G_Lancer = 14 AutoReadOnly Hidden
Int Property G_Paladin = 15 AutoReadOnly Hidden
Int Property G_Scribe = 16 AutoReadOnly Hidden
Int Property G_Proctor = 17 AutoReadOnly Hidden
Int Property G_Agent = 18 AutoReadOnly Hidden
Int Property G_Triggerman = 19 AutoReadOnly Hidden
Int Property G_RaiderBoss = 20 AutoReadOnly Hidden
Int Property G_Doctor = 21 AutoReadOnly Hidden
Int Property G_LegendaryPlain = 22 AutoReadOnly Hidden
Int Property G_LegendaryRaider = 23 AutoReadOnly Hidden
Int Property G_LegendaryBoss = 24 AutoReadOnly Hidden
Int Property G_LegendaryFirst = 25 AutoReadOnly Hidden   ; 25..43 = Legendary + groups 1..19
Int Property G_LegendaryDoctor = 44 AutoReadOnly Hidden
; Appended Raider/Nuka-World/trader groups. Do not renumber: group IDs are
; stored in INN_NameSlot on actors in existing saves. Legendary Raider reuses group 23.
Int Property G_Raider = 45 AutoReadOnly Hidden
Int Property G_Marauder = 46 AutoReadOnly Hidden
Int Property G_Psycho = 47 AutoReadOnly Hidden
Int Property G_Lunatic = 48 AutoReadOnly Hidden
Int Property G_LegendaryMarauder = 49 AutoReadOnly Hidden
Int Property G_LegendaryPsycho = 50 AutoReadOnly Hidden
Int Property G_LegendaryLunatic = 51 AutoReadOnly Hidden
Int Property G_Operator = 52 AutoReadOnly Hidden
Int Property G_Disciple = 53 AutoReadOnly Hidden
Int Property G_Pack = 54 AutoReadOnly Hidden
Int Property G_Hubologist = 55 AutoReadOnly Hidden
Int Property G_LegendaryOperator = 56 AutoReadOnly Hidden
Int Property G_LegendaryDisciple = 57 AutoReadOnly Hidden
Int Property G_LegendaryPack = 58 AutoReadOnly Hidden
Int Property G_LegendaryHubologist = 59 AutoReadOnly Hidden
Int Property G_Trader = 60 AutoReadOnly Hidden
Int Property G_LegendaryTrader = 61 AutoReadOnly Hidden
; 0.3.0: Gunner ranks the 0.2.8 pools did not cover (appended; 0..61 unchanged)
Int Property G_Conscript = 62 AutoReadOnly Hidden
Int Property G_Colonel = 63 AutoReadOnly Hidden
Int Property G_Brigadier = 64 AutoReadOnly Hidden
Int Property G_Commander = 65 AutoReadOnly Hidden
Int Property G_LegendaryConscript = 66 AutoReadOnly Hidden
Int Property G_LegendaryColonel = 67 AutoReadOnly Hidden
Int Property G_LegendaryBrigadier = 68 AutoReadOnly Hidden
Int Property G_LegendaryCommander = 69 AutoReadOnly Hidden
; 0.3.0: legendary Forged / Rust Devils keep their faction name at every level,
; and the Forged leader is a boss. Names for groups 70+ start at MESG 0x5000.
Int Property G_LegendaryForged = 70 AutoReadOnly Hidden
Int Property G_LegendaryRustDevil = 71 AutoReadOnly Hidden
Int Property G_ForgedBoss = 72 AutoReadOnly Hidden
Int Property G_LegendaryForgedBoss = 73 AutoReadOnly Hidden
; 0.3.1: Enclave ranks follow the Gunner ladder: 74..79 Private..Major, legendary 80..85
Int Property G_EnclavePrivate = 74 AutoReadOnly Hidden
Int Property G_LegendaryEnclavePrivate = 80 AutoReadOnly Hidden
Int Property G_Last = 85 AutoReadOnly Hidden

; Alpha diagnostics: every decision is written to Papyrus.0.log as "[INN] ...".
; Set to False (and recompile) once names work.
Bool Property DebugLog = False AutoReadOnly Hidden

Keyword _processed
ActorValue _slotAV
Keyword _sv2Original
Actor[] _watch          ; visitors we named that may be recruited while you stand there
Keyword _npcKeyword     ; ActorTypeNPC
Faction _minutemenFaction
Faction _disciplesFaction
Faction _operatorsFaction
Faction _packFaction
Faction _hubologistFaction
Quest _cachedNameQuest   ; one-entry cache: avoids repeated lookup inside a 100-name pool probe
Int _cachedNameQuestIndex = -1
Int[] _recentNameCodes
; Small memo for Classify(): it is a pure function of (label, level) and a crowd
; repeats the same few labels, so Has()'s case-insensitive fallback runs once.
String[] _clsNames
Int[] _clsLevels
Int[] _clsGroups
Int _clsCursor = 0
Int _recentNameCursor
Int _scanLogs           ; how many scan results were logged since the game loaded
Cell _lastCell          ; the player's cell at the last scan
Bool _verifyNext        ; next scan also re-checks NPCs we already looked at
Bool _scanMore          ; current pass stopped before visiting the full nearby list
Bool _scanBusy          ; arrival/backlog pass: look at the closest NPCs first
Int _scanCursor         ; rotating index so a failed early NPC cannot starve later ones

Event OnQuestInit()
    Setup()
EndEvent

Event Actor.OnPlayerLoadGame(Actor akSender)
    Setup()
EndEvent

Function Setup()
    Actor player = Game.GetPlayer()
    If !player
        Debug.Trace("[INN] ERROR: player reference not ready; setup will retry on next load")
        Return
    EndIf
    RegisterForRemoteEvent(player, "OnPlayerLoadGame")
    RegisterForRemoteEvent(player, "OnLocationChange")
    _processed = Game.GetFormFromFile(ProcessedKeywordID, PluginName) as Keyword
    _slotAV = Game.GetFormFromFile(NameSlotAVID, PluginName) as ActorValue
    _sv2Original = Game.GetFormFromFile(SV2OriginalKeywordID, SV2PluginName) as Keyword   ; None if SV2 is not installed
    If _watch == None || _watch.Length == 0
        _watch = new Actor[16]
    EndIf
    StartTimer(3.0, 1)   ; picks up where a loaded save left off; stops itself when nobody is watched
    ; Recruiting: SV2's Recruit() renames the visitor, then calls
    ; WorkshopParent.AddPermanentActorToWorkshopPUBLIC, which sends WorkshopAddActor.
    ; We answer that event right away and put our name back (the timer is only a fallback).
    WorkshopParentScript wp = Game.GetFormFromFile(WorkshopParentID, "Fallout4.esm") as WorkshopParentScript
    If wp
        RegisterForCustomEvent(wp, "WorkshopAddActor")
    Else
        Debug.Trace("[INN] ERROR: WorkshopParent quest not found")
    EndIf
    _npcKeyword = Game.GetFormFromFile(ActorTypeNPCID, "Fallout4.esm") as Keyword
    _minutemenFaction = Game.GetFormFromFile(MinutemenFactionID, "Fallout4.esm") as Faction
    _disciplesFaction = Game.GetFormFromFile(DisciplesFactionID, NukaWorldPluginName) as Faction
    _operatorsFaction = Game.GetFormFromFile(OperatorsFactionID, NukaWorldPluginName) as Faction
    _packFaction = Game.GetFormFromFile(PackFactionID, NukaWorldPluginName) as Faction
    _hubologistFaction = Game.GetFormFromFile(HubologistFactionID, NukaWorldPluginName) as Faction
    _cachedNameQuest = None
    _cachedNameQuestIndex = -1
    If _recentNameCodes == None || _recentNameCodes.Length != 128
        _recentNameCodes = new Int[128]
        _recentNameCursor = 0
    EndIf
    _scanLogs = 0
    _scanCursor = 0
    _scanMore = False
    _lastCell = None
    _verifyNext = True      ; after loading a save, re-check everyone around you once
    _scanBusy = True
    If _npcKeyword
        StartTimer(0.5, ScanTimerID)
    Else
        Debug.Trace("[INN] ERROR: ActorTypeNPC keyword not found: the NPC scan cannot run")
    EndIf
    Spell cloak = Game.GetFormFromFile(CloakAbilityID, PluginName) as Spell
    If cloak && !player.HasSpell(cloak)
        player.AddSpell(cloak, False)
    EndIf
    If !cloak || !_processed || !_slotAV
        Debug.Trace("[INN] ERROR: forms not found. Was " + PluginName + " renamed?")
    EndIf
    If DebugLog
        Quest firstNameQuest = Game.GetFormFromFile(FirstNameQuestID, PluginName) as Quest
        Bool firstNameQuestRunning = False
        If firstNameQuest
            firstNameQuestRunning = firstNameQuest.IsRunning()
        EndIf
        Debug.Trace("[INN] started 0.3.0: cloak=" + (cloak != None) + " playerHasCloak=" + (cloak != None && player.HasSpell(cloak)) + " keyword=" + (_processed != None) + " slotAV=" + (_slotAV != None) + " SV2=" + (_sv2Original != None) + " MinutemenFaction=" + (_minutemenFaction != None) + " NukaWorldFactions=" + (_disciplesFaction != None && _operatorsFaction != None && _packFaction != None && _hubologistFaction != None) + " nameQuestCache=" + (_cachedNameQuest != None) + " nameQuest0Running=" + firstNameQuestRunning)
    EndIf
EndFunction

Function Skip(Actor akActor, String asWhy, Bool abTerminal)
    ; Stable exclusions are cached to avoid rechecking them every scan. A
    ; temporary lookup/setup failure is not terminal and must remain retryable.
    If abTerminal && akActor && _processed
        If !akActor.HasKeyword(_processed)
            akActor.AddKeyword(_processed)
        EndIf
        ; A skipped actor has no name alias to release, so do not add a
        ; per-actor Papyrus event registration just to clear this cache tag.
    EndIf
    If DebugLog && akActor
        Debug.Trace("[INN] skip " + akActor + " '" + akActor.GetDisplayName() + "': " + asWhy)
    EndIf
EndFunction

Function MarkProcessed(Actor akActor)
    If akActor && _processed && !akActor.HasKeyword(_processed)
        akActor.AddKeyword(_processed)
    EndIf
EndFunction


; Hands NPCs near the player that we have not looked at yet to Consider().
; New location: scan now (a fresh StartTimer replaces the pending one).
Event Actor.OnLocationChange(Actor akSender, Location akOldLoc, Location akNewLoc)
    If _npcKeyword
        _verifyNext = True
        _scanBusy = True
        StartTimer(0.2, ScanTimerID)
    EndIf
EndEvent

; Returns how many new NPCs were handled. With abVerify, NPCs we already looked
; at are re-checked too (settlers without our name, NPCs whose name dropped off).
Int Function Scan(Bool abVerify)
    If !_npcKeyword || !_processed || !_slotAV
        _scanMore = False
        If abVerify
            _verifyNext = False
        EndIf
        Return 0
    EndIf
    Int handled = 0
    Int repaired = 0
    Actor player = Game.GetPlayer()
    ; 0.3.0: on arrival and backlog passes, name the NPCs right around you
    ; first (the full list comes in engine order, not by distance). Idle
    ; passes skip this: walk-ins come from far away.
    Int visitedNear = 0
    If _scanBusy
        ObjectReference[] close = player.FindAllReferencesWithKeyword(_npcKeyword, ScanNearRadius)
        If close
            While visitedNear < close.Length && visitedNear < ScanNearMaxPerTick && handled < ScanMaxPerTick
                Actor c = close[visitedNear] as Actor
                If c && c != player && !c.HasKeyword(_processed) && !c.IsDead()
                    Consider(c)
                    handled += 1
                EndIf
                visitedNear += 1
            EndWhile
        EndIf
    EndIf
    ObjectReference[] near = player.FindAllReferencesWithKeyword(_npcKeyword, ScanRadius)
    Int found = 0
    If near
        found = near.Length
    EndIf
    If found <= 0
        _scanCursor = 0
        _scanMore = False
        If abVerify
            _verifyNext = False
        EndIf
        Return 0
    EndIf

    ; Do not always start at index 0. If the first few actors need a retry
    ; (for example, their leveled base is not ready yet), later NPCs still get
    ; their turn instead of being starved on every scan.
    Int startAt = _scanCursor
    If startAt >= found
        startAt = 0
    EndIf
    Int visited = 0
    While visited < found && visited + visitedNear < ScanInspectMaxPerTick && handled < ScanMaxPerTick
        Int index = (startAt + visited) % found
        Actor a = near[index] as Actor
        ; Non-verify passes skip already-handled NPCs with a single call.
        If a && a != player && (abVerify || !a.HasKeyword(_processed))
            If a.IsDead()
                If abVerify && (a.HasKeyword(_processed) || (a.GetValue(_slotAV) as Int) > 0)
                    If CleanupDead(a)
                        repaired += 1
                    EndIf
                EndIf
            ElseIf !a.HasKeyword(_processed)
                Consider(a)
                handled += 1
            ElseIf abVerify && Repair(a)
                repaired += 1
            EndIf
        EndIf
        visited += 1
    EndWhile
    _scanMore = visited < found
    If visited >= found
        _scanCursor = 0
    Else
        _scanCursor = (startAt + visited) % found
    EndIf
    If abVerify
        _verifyNext = _scanMore
    EndIf
    If DebugLog && (handled > 0 || repaired > 0 || _scanLogs < 3)
        _scanLogs += 1
        Debug.Trace("[INN] scan: " + found + " NPCs within " + ScanRadius + ", " + handled + " new, " + repaired + " repaired (visited=" + visited + ", verify=" + abVerify + ")")
    EndIf
    Return handled
EndFunction

; For an NPC we already looked at: make sure it shows what it should. A settler
; without one of our names gets its one roll (this also fixes saves where an
; earlier version tagged settlers without naming them); a named NPC whose name
; dropped off gets it back. Returns True if something was fixed.
Bool Function Repair(Actor a)
    If !a || !_slotAV || !_processed
        Return False
    EndIf
    Int code = a.GetValue(_slotAV) as Int
    ; Remove per-actor unload listeners left by earlier versions. New builds
    ; never register them; the name override survives one-shot alias removal.
    UnregisterForRemoteEvent(a, "OnUnload")
    ActorBase base = a.GetLeveledActorBase()
    If !base || base.IsUnique() || a.IsChild() || a.IsPlayerTeammate() || !IsPersonRace(a)
        Return False
    EndIf

    RefCollectionAlias slot = SlotFor(code)
    String shown = a.GetDisplayName()

    If IsSettler(a)
        ; Settlers retain their saved name code, not alias membership. Reapply
        ; if another mod/base name displaced it; otherwise run a one-shot pass
        ; to clean any alias membership left by an earlier build.
        String settlerName = NameForCode(code)
        If code <= 0 || !slot || settlerName == "" || (shown != settlerName && shown != "Legendary " + settlerName)
            Return KeepAsSettler(a, base, "repair")
        EndIf
        ; Our name is showing. Only an NPC still held in the alias by an older
        ; build needs the one-shot pass (it releases the membership).
        If slot.Find(a) >= 0 && !ForceName(a, code)
            Return False
        EndIf
        RememberNameCode(code)
        Return False
    EndIf

    ; Faction identity takes precedence over Raider level. Older builds could
    ; have named Nuka gang members as plain Raiders; migrate them directly to
    ; their gang pool before applying the ordinary Raider tier upgrade.
    Int factionCode = NukaFactionCodeFor(a, base, code)
    If factionCode > 0 && factionCode != code
        Return MoveSavedName(a, code, factionCode)
    EndIf

    ; A previous build gave generic traders plain first names and could miss
    ; Caravan Guard when only the base name carried the role. Move only those
    ; old plain assignments to the dedicated role group.
    Int roleCode = TraderGuardCodeFor(a, base, shown, code)
    If roleCode > 0 && roleCode != code
        Return MoveSavedName(a, code, roleCode)
    EndIf

    ; Upgrade ordinary Raiders after faction-specific identities are resolved.
    Int upgradedCode = RaiderTierCodeFor(a, base, shown, code)
    If upgradedCode > 0 && upgradedCode != code
        Return MoveSavedName(a, code, upgradedCode)
    EndIf

    ; 0.3.0: Gunners take the rank their label states, not a level guess.
    Int gunnerCode = GunnerCodeFor(a, base, shown, code)
    If gunnerCode > 0 && gunnerCode != code
        Return MoveSavedName(a, code, gunnerCode)
    EndIf

    ; One-shot aliases are empty after a successful assignment. Verify the
    ; persisted name from the saved code, and reapply only if it reverted to
    ; the untouched base/spawn label. Also clears any alias membership left by
    ; an older build when ForceName() runs.
    If code > 0 && slot
        String expected = NameForCode(code)
        If expected != "" && (shown == expected || shown == "Legendary " + expected)
            ; Name is correct. Strip alias membership only if a previous build
            ; left one; re-applying every named NPC on each verify pass would
            ; flood the VM on every location change.
            If slot.Find(a) >= 0 && !ForceName(a, code)
                Return False
            EndIf
            RememberNameCode(code)
            Return False
        EndIf
        If IsStillBaseName(a, base, shown) || CanReplaceSpawnLabel(a, base, shown)
            If AddToSlot(a, code) && ForceName(a, code)
                MarkProcessed(a)
                If DebugLog
                    Debug.Trace("[INN] repaired " + a + ": '" + shown + "' -> '" + a.GetDisplayName() + "'")
                EndIf
                Return True
            EndIf
            Return False
        EndIf
        ; A different mod's custom name has priority. Remove any legacy alias
        ; entry without clearing that current display name.
        RemoveFromSlot(a, code)
        RememberNameCode(code)
    EndIf

    ; Compatibility repair for 0.2.4 and earlier: those versions marked an
    ; actor processed before proving that a name slot could be assigned.
    If code <= 0 && (IsStillBaseName(a, base, shown) || CanReplaceSpawnLabel(a, base, shown))
        a.RemoveKeyword(_processed)
        Consider(a)
        Return (a.GetValue(_slotAV) as Int) > 0
    EndIf

    ; A non-zero but invalid slot code cannot resolve to any of our aliases.
    ; Reconsider it only while it still has its untouched base name.
    If code > 0 && !slot && (IsStillBaseName(a, base, shown) || CanReplaceSpawnLabel(a, base, shown))
        a.SetValue(_slotAV, 0.0)
        a.RemoveKeyword(_processed)
        Consider(a)
        Return (a.GetValue(_slotAV) as Int) > 0
    EndIf
    Return False
EndFunction

; Called once per actor by Scan() (and by INN_ApplyEffect if the cloak works).
Function Consider(Actor akActor)
    If !akActor || !_processed || !_slotAV
        If DebugLog
            Debug.Trace("[INN] Consider: not set up (keyword=" + (_processed != None) + " slotAV=" + (_slotAV != None) + ")")
        EndIf
        Return
    EndIf
    If akActor.HasKeyword(_processed)
        Return
    EndIf
    ; Remove an unload listener saved by 0.2.7/0.2.8 builds before this
    ; one-shot alias implementation.
    UnregisterForRemoteEvent(akActor, "OnUnload")

    If akActor.IsDead()
        Skip(akActor, "dead", True)
        Return
    EndIf
    If akActor.IsChild()
        Skip(akActor, "child", True)
        Return
    EndIf
    If akActor.IsPlayerTeammate()
        Skip(akActor, "companion", True)
        Return
    EndIf

    ActorBase base = akActor.GetLeveledActorBase()
    If !base
        Skip(akActor, "actor base not ready; will retry", False)
        Return
    EndIf
    If base.IsUnique()
        Skip(akActor, "unique NPC", True)
        Return
    EndIf

    ; Only people get names. Dogs, robots, creatures and mutants never do, whatever
    ; their name contains ("Guard Dog", "Gunner Sentry Bot", "Pet Dog Visitor"...).
    If !IsPersonRace(akActor)
        Race actorRace = akActor.GetRace()
        String raceName = "None"
        If actorRace
            raceName = actorRace.GetName()
        EndIf
        Skip(akActor, "race " + raceName, True)
        Return
    EndIf

    ; Settlers (anyone living in one of your settlements, recruited SV2 visitors
    ; included) get one saved first name. A name another mod gave them (SV2's
    ; recruit name, Immersive Settlers...) is replaced by ours.
    If IsSettler(akActor)
        KeepAsSettler(akActor, base, "found")
        Return
    EndIf

    String shown = akActor.GetDisplayName()

    ; Seen before and its cell has not reset: it gets the same name back. A
    ; broken/old code is discarded only when it cannot resolve to our aliases.
    Int saved = akActor.GetValue(_slotAV) as Int
    If saved > 0 && !SlotFor(saved)
        Debug.Trace("[INN] WARNING: invalid saved name slot " + saved + " for " + akActor + "; assigning a fresh name")
        akActor.SetValue(_slotAV, 0.0)
        saved = 0
    EndIf
    If saved > 0
        ; Faction-specific pools win over generic Raider tiers in old saves.
        Int factionCode = NukaFactionCodeFor(akActor, base, saved)
        If factionCode > 0 && factionCode != saved
            MoveSavedName(akActor, saved, factionCode)
            Return
        EndIf
        Int roleCode = TraderGuardCodeFor(akActor, base, shown, saved)
        If roleCode > 0 && roleCode != saved
            MoveSavedName(akActor, saved, roleCode)
            Return
        EndIf

        ; Existing saves may contain ordinary/old Legendary Raider slots from
        ; before level-tier naming. Upgrade these without rolling a new name.
        Int upgradedCode = RaiderTierCodeFor(akActor, base, shown, saved)
        If upgradedCode > 0 && upgradedCode != saved
            If MoveSavedName(akActor, saved, upgradedCode) && IsSV2Visitor(base)
                Watch(akActor)
            EndIf
            Return
        EndIf
        Int gunnerCode = GunnerCodeFor(akActor, base, shown, saved)
        If gunnerCode > 0 && gunnerCode != saved
            If MoveSavedName(akActor, saved, gunnerCode) && IsSV2Visitor(base)
                Watch(akActor)
            EndIf
            Return
        EndIf
        If !AddToSlot(akActor, saved)
            Debug.Trace("[INN] ERROR: could not restore saved name slot " + saved + " for " + akActor + "; will retry")
            Return
        EndIf
        String expectedSaved = NameForCode(saved)
        Bool alreadyOurName = expectedSaved != "" && (shown == expectedSaved || shown == "Legendary " + expectedSaved)
        If IsStillBaseName(akActor, base, shown) || alreadyOurName
            If !ForceName(akActor, saved)
                Debug.Trace("[INN] ERROR: could not reapply saved name slot " + saved + " for " + akActor + "; will retry")
                Return
            EndIf
        Else
            ; A different mod's custom name has priority; remove legacy alias
            ; membership but leave its current display name alone.
            RemoveFromSlot(akActor, saved)
        EndIf
        RememberNameCode(saved)
        MarkProcessed(akActor)
        If IsSV2Visitor(base)
            Watch(akActor)
        EndIf
        Return
    EndIf

    ; Only rename actors that still show their plain base name. If a quest
    ; alias or another mod already named them, that name wins.
    If shown == ""
        Skip(akActor, "display name not ready; will retry", False)
        Return
    EndIf
    ; Faction membership is more reliable than a displayed-name substring for
    ; travelling Minutemen and visitors whose display label is supplied by SV2.
    Bool isMinuteman = IsMinuteman(akActor, base, shown)
    If !IsStillBaseName(akActor, base, shown) && !CanReplaceSpawnLabel(akActor, base, shown)
        Skip(akActor, "already renamed (base name '" + base.GetName() + "')", True)
        Return
    EndIf

    ; Authored names (mod bosses/characters that are not flagged unique) keep
    ; their name. List generated by tools/scan_data.py --protect.
    If IsProtectedName(shown) || IsProtectedName(base.GetName())
        Skip(akActor, "protected authored name", True)
        Return
    EndIf

    Int iGroup = NukaFactionGroupFor(akActor, base, shown)
    If iGroup < 0
        iGroup = ClassifyActor(akActor, base, shown)
    EndIf
    If isMinuteman
        iGroup = G_Minutemen
    EndIf
    If iGroup == -1
        If DebugLog
            Debug.Trace("[INN] unclassified label '" + shown + "' (base '" + base.GetName() + "', level " + akActor.GetLevel() + ") -> plain name; add a rule in Classify() if it should get a prefix")
        EndIf
        iGroup = G_Plain   ; wide mode: any other generic human or ghoul gets a plain name
    EndIf
    If iGroup >= 0 && Has(shown, "Legendary")
        iGroup = LegendaryGroupFor(iGroup, shown + " " + base.GetName())
    EndIf
    If iGroup < 0
        Skip(akActor, "never-rename group", True)
        Return
    EndIf

    Int code = RollCode(iGroup, base)
    If code <= 0
        Debug.Trace("[INN] ERROR: no name alias available for group " + iGroup + " ('" + shown + "'); will retry")
        Return
    EndIf
    ; Write the recovery value before alias assignment. If Papyrus execution is
    ; interrupted between these steps, the next pass can restore this exact name.
    akActor.SetValue(_slotAV, code as Float)
    If AddToSlot(akActor, code) && ForceName(akActor, code)
        MarkProcessed(akActor)
        If DebugLog
            Debug.Trace("[INN] named " + akActor + " '" + shown + "' -> '" + akActor.GetDisplayName() + "' (group " + iGroup + ", slot " + code + ")")
        EndIf
        If IsSV2Visitor(base)
            Watch(akActor)   ; so a recruit keeps this exact name
        EndIf
    Else
        RemoveFromSlot(akActor, code)
        UnregisterForRemoteEvent(akActor, "OnUnload")
        akActor.SetValue(_slotAV, 0.0)
        Debug.Trace("[INN] ERROR: name slot " + code + " was not attached for '" + shown + "'; will retry")
    EndIf
EndFunction

; code = 1 + group*1000 + sex*100 + name index
Int Function RollCode(Int aiGroup, ActorBase akBase)
    Int sex = akBase.GetSex()
    If sex != 1
        sex = 0
    EndIf
    Int first = 1 + aiGroup * 1000 + sex * 100
    Int n = NameCount(aiGroup)
    If n <= 0
        Return 0
    EndIf

    ; Aliases are released immediately after applying their display name, so
    ; GetCount() is no longer a reliable occupancy counter. Avoid repeating a
    ; recently assigned code where possible; after the 128-entry cache rolls
    ; over, or after a save reload, occasional duplicate names are expected.
    Int start = Utility.RandomInt(0, n - 1)
    Int scanned = 0
    While scanned < n
        Int idx = (start + scanned) % n
        Int code = first + idx
        If !WasRecentlyUsed(code)
            Return code
        EndIf
        scanned += 1
    EndWhile
    ; Every name in this group was used recently; reuse a random pool entry.
    Return first + start
EndFunction

Bool Function WasRecentlyUsed(Int aiCode)
    If aiCode <= 0 || _recentNameCodes == None
        Return False
    EndIf
    Int i = 0
    While i < _recentNameCodes.Length
        If _recentNameCodes[i] == aiCode
            Return True
        EndIf
        i += 1
    EndWhile
    Return False
EndFunction

Function RememberNameCode(Int aiCode)
    If aiCode <= 0
        Return
    EndIf
    If _recentNameCodes == None || _recentNameCodes.Length != 128
        _recentNameCodes = new Int[128]
        _recentNameCursor = 0
    EndIf
    If WasRecentlyUsed(aiCode)
        Return
    EndIf
    _recentNameCodes[_recentNameCursor] = aiCode
    _recentNameCursor += 1
    If _recentNameCursor >= _recentNameCodes.Length
        _recentNameCursor = 0
    EndIf
EndFunction


; Older versions stored ordinary Raiders in G_Plain and Legendary Raiders in
; G_LegendaryRaider. Derive the same name's new tier from its old sex/index
; when free. A destination collision uses the normal free/least-used allocator.
; Other gangs and Raider Bosses are intentionally left unchanged.
Int Function RaiderTierCodeFor(Actor akActor, ActorBase akBase, String asShown, Int aiOldCode)
    If !akActor || !akBase || aiOldCode <= 0
        Return 0
    EndIf
    String baseName = akBase.GetName()
    String label = baseName + " " + asShown
    If !IsRaiderTierName(label) || (Has(baseName, "Raider") && Has(baseName, "Boss"))
        Return 0
    EndIf
    Int oldGroup = (aiOldCode - 1) / 1000
    ; 0.3.0: also re-sort saved Raider-tier and legendary-tier names, so a
    ; legendary Forged / Rust Devil and the Forged leader get their own pools.
    Bool wasLegendary = oldGroup == G_LegendaryRaider || oldGroup == G_LegendaryPlain || (oldGroup >= G_LegendaryMarauder && oldGroup <= G_LegendaryLunatic) || oldGroup == G_LegendaryForged || oldGroup == G_LegendaryRustDevil || oldGroup == G_LegendaryForgedBoss
    Bool wasOrdinary = oldGroup == G_Plain || (oldGroup >= G_Raider && oldGroup <= G_Lunatic) || oldGroup == G_ForgedBoss
    If !wasLegendary && !wasOrdinary
        Return 0
    EndIf
    Int newGroup = RaiderRank(akActor.GetLevel())
    If IsForgedBossName(label)
        newGroup = G_ForgedBoss
    EndIf
    If wasLegendary
        newGroup = LegendaryGroupFor(newGroup, label)
    EndIf
    If newGroup == oldGroup
        Return 0
    EndIf
    Int encoded = aiOldCode - 1
    Int sex = (encoded % 1000) / 100
    Int index = encoded % 100
    Int newCode = 1 + newGroup * 1000 + sex * 100 + index
    RefCollectionAlias target = SlotFor(newCode)
    If !target
        Return 0
    EndIf
    ; Alias counts are intentionally empty after one-shot assignment. Use
    ; the bounded recent-code cache for collision avoidance during migration.
    If WasRecentlyUsed(newCode) && target.Find(akActor) < 0
        Return RollCode(newGroup, akBase)
    EndIf
    Return newCode
EndFunction

; Returns a Nuka-World faction group. Explicit gang/Hubologist labels are
; handled first; faction membership resolves ambiguous Raider/Gang labels. Missing DLC is safe.
Int Function NukaFactionGroupFor(Actor akActor, ActorBase akBase, String asName)
    ; Most gang NPCs identify themselves in their base/display name. Resolve
    ; those cheaply first; do not make four IsInFaction calls for every common
    ; settler, guard, trader, Gunner, etc. Use faction membership only for
    ; ambiguous Raider/Gang/Nuka labels where it actually adds information.
    String baseName = ""
    If akBase
        baseName = akBase.GetName()
    EndIf
    If Has(asName, "Operator") || Has(baseName, "Operator")
        Return G_Operator
    ElseIf Has(asName, "Disciple") || Has(baseName, "Disciple")
        Return G_Disciple
    ElseIf Has(asName, "Pack") || Has(baseName, "Pack")
        Return G_Pack
    ElseIf Has(asName, "Hubologist") || Has(baseName, "Hubologist")
        Return G_Hubologist
    EndIf

    Bool possibleNukaGang = Has(asName, "Raider") || Has(asName, "Gang") || Has(asName, "Nuka") || Has(asName, "Hub") || Has(baseName, "Raider") || Has(baseName, "Gang") || Has(baseName, "Nuka") || Has(baseName, "Hub")
    If possibleNukaGang && akActor
        If _operatorsFaction && akActor.IsInFaction(_operatorsFaction)
            Return G_Operator
        ElseIf _disciplesFaction && akActor.IsInFaction(_disciplesFaction)
            Return G_Disciple
        ElseIf _packFaction && akActor.IsInFaction(_packFaction)
            Return G_Pack
        ElseIf _hubologistFaction && akActor.IsInFaction(_hubologistFaction)
            Return G_Hubologist
        EndIf
    EndIf
    Return -1
EndFunction

; Older builds placed generic Nuka-World gang members in Plain, Raider-tier,
; or Legendary Raider-tier pools. Move those saved assignments to the faction
; pool before ordinary Raider migration, preserving name/sex/index when free.
Int Function NukaFactionCodeFor(Actor akActor, ActorBase akBase, Int aiOldCode)
    If !akActor || !akBase || aiOldCode <= 0
        Return 0
    EndIf
    Int newGroup = NukaFactionGroupFor(akActor, akBase, akBase.GetName())
    If newGroup < 0
        Return 0
    EndIf
    Int oldGroup = (aiOldCode - 1) / 1000
    Bool wasLegendary = oldGroup == G_LegendaryPlain || oldGroup == G_LegendaryRaider || oldGroup == G_LegendaryMarauder || oldGroup == G_LegendaryPsycho || oldGroup == G_LegendaryLunatic
    Bool wasCompatible = oldGroup == G_Plain || oldGroup == G_Raider || oldGroup == G_Marauder || oldGroup == G_Psycho || oldGroup == G_Lunatic || wasLegendary
    If !wasCompatible
        Return 0
    EndIf
    If wasLegendary
        newGroup = LegendaryGroup(newGroup, False)
    EndIf
    Int encoded = aiOldCode - 1
    Int sex = (encoded % 1000) / 100
    Int index = encoded % 100
    Int newCode = 1 + newGroup * 1000 + sex * 100 + index
    RefCollectionAlias target = SlotFor(newCode)
    If !target
        Return 0
    EndIf
    If WasRecentlyUsed(newCode) && target.Find(akActor) < 0
        Return RollCode(newGroup, akBase)
    EndIf
    Return newCode
EndFunction

; Move old plain-name Trader/Caravan Guard assignments to their dedicated
; role pools. Trader classification is deliberately global: Nuka-World and
; Commonwealth traders use the same prefix. Guard names were already caught
; in many cases; the base-name fallback repairs older missed assignments.
Int Function TraderGuardCodeFor(Actor akActor, ActorBase akBase, String asShown, Int aiOldCode)
    If !akActor || !akBase || aiOldCode <= 0
        Return 0
    EndIf
    Int newGroup = ClassifyActor(akActor, akBase, asShown)
    If newGroup != G_Trader && newGroup != G_Guard
        Return 0
    EndIf
    Int oldGroup = (aiOldCode - 1) / 1000
    Bool wasLegendary = oldGroup == G_LegendaryPlain
    If oldGroup != G_Plain && !wasLegendary
        Return 0
    EndIf
    If wasLegendary
        newGroup = LegendaryGroup(newGroup, False)
    EndIf
    Int encoded = aiOldCode - 1
    Int sex = (encoded % 1000) / 100
    Int index = encoded % 100
    Int newCode = 1 + newGroup * 1000 + sex * 100 + index
    RefCollectionAlias target = SlotFor(newCode)
    If !target
        Return 0
    EndIf
    If WasRecentlyUsed(newCode) && target.Find(akActor) < 0
        Return RollCode(newGroup, akBase)
    EndIf
    Return newCode
EndFunction

; Classify the displayed name first, then the actor base name. Spawn frameworks
; can use a generic/translated display label while the leveled base retains its
; role (notably "Caravan Guard" and "Trader").
Int Function ClassifyActor(Actor akActor, ActorBase akBase, String asShown)
    If IsForgedBossName(asShown) || (akBase && IsForgedBossName(akBase.GetName()))
        Return G_ForgedBoss
    EndIf
    Int baseGroup = -1
    If akBase
        baseGroup = Classify(akBase.GetName(), akActor.GetLevel())
        ; A specific role on the base wins over a generic spawn label such as
        ; "Visitor". Plain/unknown base labels still allow the display to win.
        If baseGroup != -1 && baseGroup != G_Plain
            Return baseGroup
        EndIf
    EndIf
    Int shownGroup = Classify(asShown, akActor.GetLevel())
    If shownGroup != -1
        Return shownGroup
    EndIf
    Return baseGroup
EndFunction

; Moves an existing assignment only after the replacement alias is verified.
; The old saved code is deliberately retained until the new alias is live, so
; an interrupted migration can be retried by Repair() on the next scan.
Bool Function MoveSavedName(Actor akActor, Int aiOldCode, Int aiNewCode)
    If !akActor || aiOldCode <= 0 || aiNewCode <= 0 || !SlotFor(aiNewCode)
        Return False
    EndIf
    RemoveFromSlot(akActor, aiOldCode)
    If AddToSlot(akActor, aiNewCode) && ForceName(akActor, aiNewCode)
        akActor.SetValue(_slotAV, aiNewCode as Float)
        MarkProcessed(akActor)
        If DebugLog
            Debug.Trace("[INN] migrated name " + akActor + " from slot " + aiOldCode + " to new group slot " + aiNewCode + " ('" + akActor.GetDisplayName() + "')")
        EndIf
        Return True
    EndIf
    RemoveFromSlot(akActor, aiNewCode)
    If AddToSlot(akActor, aiOldCode) && ForceName(akActor, aiOldCode)
        Debug.Trace("[INN] WARNING: name-group migration failed for " + akActor + "; restored prior name slot " + aiOldCode + " for retry")
    Else
        UnregisterForRemoteEvent(akActor, "OnUnload")
        Debug.Trace("[INN] ERROR: name-group migration and prior-slot restore failed for " + akActor + "; saved code remains " + aiOldCode)
    EndIf
    Return False
EndFunction

Bool Function AddToSlot(Actor akActor, Int aiCode)
    ; Kept as a validation helper for existing call sites. ForceName() performs
    ; the temporary AddRef/RemoveRef transaction; aliases are never retained.
    If !akActor
        Return False
    EndIf
    Return SlotFor(aiCode) != None
EndFunction

; Old groups 0..51 retain their original contiguous quest IDs. New Nuka-World
; groups 52..59 use a separate range beyond the plugin's entire MESG block.
Int Function NameQuestFormID(Int aiGroup, Int aiSex)
    If aiGroup < 52
        Return FirstNameQuestID + aiGroup * 2 + aiSex
    EndIf
    Return NukaNameQuestID + (aiGroup - 52) * 2 + aiSex
EndFunction

RefCollectionAlias Function SlotFor(Int aiCode)
    If aiCode < 1
        Return None
    EndIf
    Int c = aiCode - 1
    Int iGroup = c / 1000
    Int sex = (c % 1000) / 100
    Int index = c % 100
    If iGroup > G_Last || sex > 1 || index > 99
        Return None
    EndIf
    Int questIndex = iGroup * 2 + sex
    If !_cachedNameQuest || _cachedNameQuestIndex != questIndex
        _cachedNameQuest = Game.GetFormFromFile(NameQuestFormID(iGroup, sex), PluginName) as Quest
        _cachedNameQuestIndex = questIndex
    EndIf
    If _cachedNameQuest
        Return _cachedNameQuest.GetAlias(index) as RefCollectionAlias
    EndIf
    Return None
EndFunction

Bool Function ForceName(Actor akActor, Int aiCode)
    If !akActor
        Return False
    EndIf
    RefCollectionAlias slot = SlotFor(aiCode)
    If !slot
        Return False
    EndIf

    ; Clear any legacy membership first, then apply the alias Display Name.
    ; Every name alias has "Clear Names When Removed" OFF, so the reference
    ; keeps the name after this temporary membership is released.
    If slot.Find(akActor) >= 0
        slot.RemoveRef(akActor)
    EndIf
    slot.AddRef(akActor)
    If slot.Find(akActor) < 0
        Return False
    EndIf
    String assignedName = akActor.GetDisplayName()
    String expectedName = NameForCode(aiCode)
    slot.RemoveRef(akActor)
    If slot.Find(akActor) >= 0 || assignedName == "" || expectedName == ""
        Return False
    EndIf
    If assignedName != expectedName && assignedName != "Legendary " + expectedName
        Return False
    EndIf
    If akActor.GetDisplayName() != assignedName
        Return False
    EndIf
    RememberNameCode(aiCode)
    Return True
EndFunction

Function RemoveFromSlot(Actor akActor, Int aiCode)
    If !akActor || aiCode <= 0
        Return
    EndIf
    RefCollectionAlias slot = SlotFor(aiCode)
    If slot && slot.Find(akActor) >= 0
        slot.RemoveRef(akActor)
    EndIf
EndFunction

Bool Function CleanupDead(Actor a)
    If !a || !_slotAV
        Return False
    EndIf
    UnregisterForRemoteEvent(a, "OnUnload")
    Unwatch(a)
    Int code = a.GetValue(_slotAV) as Int
    RemoveFromSlot(a, code)
    If code > 0
        a.SetValue(_slotAV, 0.0)
    EndIf
    If _processed && a.HasKeyword(_processed)
        a.RemoveKeyword(_processed)
    EndIf
    Return True
EndFunction

; Compatibility hook for remote OnUnload registrations saved by older builds.
; New versions do not register individual NPCs. Existing listeners unregister
; themselves on their next unload and release any legacy alias membership.
Event ObjectReference.OnUnload(ObjectReference akSender)
    UnregisterForRemoteEvent(akSender, "OnUnload")
    Actor a = akSender as Actor
    If !a || !_slotAV
        Return
    EndIf
    If a.IsDead()
        CleanupDead(a)
        Return
    EndIf
    Unwatch(a)
    Int code = a.GetValue(_slotAV) as Int
    RemoveFromSlot(a, code)
    Release(a)
EndEvent

; ---- Settlement Visitors 2 -------------------------------------------------

; True for an NPC that Settlement Visitors 2 spawned (every SV2 NPC base carries
; VisitorOriginalNPCKeyword; the name check is a fallback).
Bool Function IsSV2Visitor(ActorBase akBase)
    If !akBase
        Return False
    EndIf
    If _sv2Original && akBase.HasKeyword(_sv2Original)
        Return True
    EndIf
    Return Has(akBase.GetName(), " Visitor")
EndFunction

; The faction check catches Minutemen from travel/visitor spawners even when
; their temporary display name does not contain "Minuteman". The base/display
; name fallbacks keep the feature working if another plugin changes factions.
Bool Function IsMinuteman(Actor akActor, ActorBase akBase, String asShown)
    If akActor && _minutemenFaction && akActor.IsInFaction(_minutemenFaction)
        Return True
    EndIf
    If Has(asShown, "Minutem")
        Return True
    EndIf
    If akBase && Has(akBase.GetName(), "Minutem")
        Return True
    EndIf
    Return False
EndFunction

; NPCs Travel / visitor add-ons may replace the generic Minuteman base label
; with a short role label. Treat only those recognizable spawn labels as ours
; to replace; preserve unrelated names assigned by other naming mods.
Bool Function IsMinutemanVisitorLabel(String asShown)
    Return Has(asShown, "Visitor") || Has(asShown, "Travel") || Has(asShown, "Patrol") || Has(asShown, "Recruit")
EndFunction

; Shared eligibility test used by both first-time assignment and save repair.
Bool Function CanReplaceSpawnLabel(Actor akActor, ActorBase akBase, String asShown)
    If IsSV2Visitor(akBase)
        Return True
    EndIf

    ; Other spawn frameworks also replace the generic display label. If the
    ; underlying actor base is a Caravan Guard or trader, accept only known
    ; visitor/travel/patrol/recruit labels rather than arbitrary custom names.
    Int roleGroup = ClassifyActor(akActor, akBase, asShown)
    If roleGroup == G_Guard || roleGroup == G_Trader
        If Has(asShown, "Visitor") || Has(asShown, "Travel") || Has(asShown, "Patrol") || Has(asShown, "Recruit")
            Return True
        EndIf
    EndIf
    Return IsMinuteman(akActor, akBase, asShown) && IsMinutemanVisitorLabel(asShown)
EndFunction

; True for anyone who lives in one of your settlements: vanilla settlers and
; recruited SV2 visitors alike (AddPermanentActorToWorkshop gives them a workshop
; id; SV2 visitors only get one when recruited).
Bool Function IsSettler(Actor akActor)
    WorkshopNPCScript wnpc = akActor as WorkshopNPCScript
    If !wnpc
        Return False
    EndIf
    Return wnpc.GetWorkshopID() >= 0   ; workshopID is a script variable, not a property: use the getter
EndFunction

; A settler keeps the name we already gave it (e.g. as a visitor), or rolls
; ONE plain first name if it never had one of ours. The alias is temporary;
; the saved name code and retained display name carry the assignment.
Bool Function KeepAsSettler(Actor akActor, ActorBase akBase, String asWhy)
    If !akActor || !akBase || !_slotAV || !_processed
        Return False
    EndIf

    String before = akActor.GetDisplayName()
    Int code = akActor.GetValue(_slotAV) as Int
    Bool rolled = False
    If code <= 0 || !SlotFor(code)
        code = RollCode(G_Plain, akBase)
        rolled = True
    EndIf
    If code <= 0
        Debug.Trace("[INN] ERROR: no plain-name alias available for settler '" + before + "'; will retry")
        Return False
    EndIf
    If rolled
        akActor.SetValue(_slotAV, code as Float)
    EndIf
    If !AddToSlot(akActor, code)
        If rolled
            akActor.SetValue(_slotAV, 0.0)
        EndIf
        Debug.Trace("[INN] ERROR: no name slot for settler code " + code + " ('" + before + "'); will retry")
        Return False
    EndIf
    If !ForceName(akActor, code)
        Debug.Trace("[INN] ERROR: could not apply settler name slot " + code + " ('" + before + "'); will retry")
        Return False
    EndIf

    ; Only now is the assignment committed. The display name survives the
    ; temporary alias removal; no per-actor unload listener is needed.
    Unwatch(akActor)
    MarkProcessed(akActor)
    If DebugLog
        String how = "kept our name"
        If rolled
            how = "rolled once"
        EndIf
        Debug.Trace("[INN] settler " + akActor + " (" + asWhy + ", " + how + ", slot " + code + "): '" + before + "' -> '" + akActor.GetDisplayName() + "'")
    EndIf
    Return True
EndFunction

; Sent by WorkshopParent whenever an actor joins a settlement for good: SV2's
; Recruit() (right after it renamed the visitor), vanilla recruiting, moving a
; settler. We put our name on at once.
Event WorkshopParentScript.WorkshopAddActor(WorkshopParentScript akSender, Var[] akArgs)
    If akArgs == None || akArgs.Length < 1 || !_slotAV
        Return
    EndIf
    Actor a = akArgs[0] as Actor
    If !a || a.IsDead() || a.IsChild() || a.IsPlayerTeammate()
        Return
    EndIf
    ActorBase base = a.GetLeveledActorBase()
    If !base || base.IsUnique() || !IsPersonRace(a)
        Return
    EndIf
    KeepAsSettler(a, base, "joined settlement")
EndEvent

; Visitors we named are watched (a few seconds at a time) so a recruit gets our
; name right away instead of when you leave. The timer only runs while someone is watched.
Function Watch(Actor akActor)
    If !akActor
        Return
    EndIf
    If _watch == None || _watch.Length == 0
        _watch = new Actor[16]
    EndIf
    Int i = 0
    While i < _watch.Length
        If _watch[i] == akActor
            Return
        EndIf
        If _watch[i] == None
            _watch[i] = akActor
            StartTimer(3.0, 1)
            Return
        EndIf
        i += 1
    EndWhile

    ; More than 16 simultaneous SV2 visitors is unusual but possible. Grow the
    ; watch list instead of silently losing the recruit-name fallback.
    Int oldLength = _watch.Length
    If oldLength >= 128
        Debug.Trace("[INN] WARNING: SV2 watch list reached Papyrus array limit; WorkshopAddActor remains the primary recruit hook")
        Return
    EndIf
    Int newLength = oldLength + 16
    If newLength > 128
        newLength = 128
    EndIf
    Actor[] expanded = new Actor[newLength]
    i = 0
    While i < oldLength
        expanded[i] = _watch[i]
        i += 1
    EndWhile
    expanded[oldLength] = akActor
    _watch = expanded
    StartTimer(3.0, 1)
EndFunction

Function Unwatch(Actor akActor)
    If _watch == None
        Return
    EndIf
    Int i = 0
    While i < _watch.Length
        If _watch[i] == akActor
            _watch[i] = None
        EndIf
        i += 1
    EndWhile
    TrimWatch()
EndFunction

Function TrimWatch()
    If _watch == None || _watch.Length <= 16
        Return
    EndIf
    Int lastUsed = -1
    Int i = 0
    While i < _watch.Length
        If _watch[i] != None
            lastUsed = i
        EndIf
        i += 1
    EndWhile
    Int keepLength = 16
    If lastUsed >= 16
        keepLength = ((lastUsed / 16) + 1) * 16
    EndIf
    If keepLength < _watch.Length
        Actor[] compact = new Actor[keepLength]
        i = 0
        While i < keepLength
            compact[i] = _watch[i]
            i += 1
        EndWhile
        _watch = compact
    EndIf
EndFunction

Event OnTimer(Int aiTimerID)
    If aiTimerID == ScanTimerID
        Int handled = Scan(_verifyNext)
        Float nextIn = ScanIdleInterval
        Cell here = Game.GetPlayer().GetParentCell()
        If handled >= ScanMaxPerTick || _scanMore
            nextIn = ScanBusyInterval        ; more waiting: keep going
        ElseIf here != _lastCell
            nextIn = ScanSettleInterval      ; new cell: look again once its NPCs have loaded
            _verifyNext = True
        EndIf
        _scanBusy = nextIn != ScanIdleInterval
        _lastCell = here
        StartTimer(nextIn, ScanTimerID)
        Return
    EndIf
    If aiTimerID != 1 || _watch == None
        Return
    EndIf
    Bool anyLeft = False
    Int i = 0
    While i < _watch.Length
        Actor a = _watch[i]
        If a
            If a.IsDeleted() || a.IsDead()
                _watch[i] = None
            ElseIf IsSettler(a)
                _watch[i] = None
                KeepAsSettler(a, a.GetLeveledActorBase(), "recruited (timer)")
            Else
                anyLeft = True
            EndIf
        EndIf
        i += 1
    EndWhile
    TrimWatch()
    If anyLeft
        StartTimer(3.0, 1)
    EndIf
EndEvent

; Returns the name group for a base name, -1 if unknown (wide mode may still
; give a plain name), or -2 to never rename.
Int Function Classify(String asName, Int aiLevel)
    If _clsNames == None || _clsNames.Length != 16
        _clsNames = new String[16]
        _clsLevels = new Int[16]
        _clsGroups = new Int[16]
        _clsCursor = 0
    EndIf
    Int i = 0
    While i < 16
        If _clsNames[i] != "" && _clsLevels[i] == aiLevel && _clsNames[i] == asName
            Return _clsGroups[i]
        EndIf
        i += 1
    EndWhile
    Int result = ClassifyUncached(asName, aiLevel)
    If asName != ""
        _clsNames[_clsCursor] = asName
        _clsLevels[_clsCursor] = aiLevel
        _clsGroups[_clsCursor] = result
        _clsCursor = (_clsCursor + 1) % 16
    EndIf
    Return result
EndFunction

Int Function ClassifyUncached(String asName, Int aiLevel)
    ; Never: synths, coursers, ferals, super mutants
    If Has(asName, "Synth") || Has(asName, "Courser") || Has(asName, "Feral") || Has(asName, "Super Mutant") || Has(asName, "Supermutant")
        Return -2   ; never, not even in wide mode
    EndIf
    ; Mod-added feral ghouls and creatures carry the Ghoul race but not the
    ; word "Feral" ("Glowing One", "Rotting Corpse", "Plutonium One"...).
    If Has(asName, "Glowing One") || Has(asName, "Glowing Corpse") || Has(asName, "Glowing Reveler") || Has(asName, "Rotting Corpse") || Has(asName, "Plutonium One") || Has(asName, "Quantum One") || Has(asName, "Mold Entity") || Has(asName, "Spore Carrier")
        Return -2
    EndIf

    If Has(asName, "Gunner")
        Return GunnerGroupFor(asName, aiLevel)
    EndIf
    If Has(asName, "Enclave")
        Return EnclaveGroupFor(asName, aiLevel)
    EndIf

    ; NukaFactionGroupFor() resolves the known faction labels (and checks real
    ; faction membership for ambiguous Raider/Gang labels). These text checks
    ; remain a fallback for actor variants with changed faction metadata.
    If Has(asName, "Operator")
        Return G_Operator
    ElseIf Has(asName, "Disciple")
        Return G_Disciple
    ElseIf Has(asName, "Pack")
        Return G_Pack
    ElseIf Has(asName, "Hubologist")
        Return G_Hubologist
    EndIf

    ; Raider bosses keep their specific title. Raiders, Forged and Rust Devils
    ; share the level-based Raider tier pools; Trappers and Cultists stay plain.
    If Has(asName, "Raider") && Has(asName, "Boss")
        Return G_RaiderBoss
    ElseIf IsForgedBossName(asName)
        Return G_ForgedBoss
    ElseIf IsRaiderTierName(asName)
        Return RaiderRank(aiLevel)
    EndIf

    ; Institute scientists: "Dr. Max"
    If Has(asName, "Scientist")
        Return G_Doctor
    EndIf

    ; Brotherhood: keep the actor's role
    If Has(asName, "Paladin")
        Return G_Paladin
    ElseIf Has(asName, "Knight-Captain") || Has(asName, "Knight Captain")
        Return G_KnightCaptain
    ElseIf Has(asName, "Knight-Sergeant") || Has(asName, "Knight Sergeant")
        Return G_KnightSergeant
    ElseIf Has(asName, "Lancer")
        Return G_Lancer
    ElseIf Has(asName, "Scribe")
        Return G_Scribe
    ElseIf Has(asName, "Proctor")
        Return G_Proctor
    ElseIf Has(asName, "Aspirant")
        Return G_Aspirant
    ElseIf Has(asName, "Initiate")
        Return G_Initiate
    ElseIf Has(asName, "Knight") || Has(asName, "Brotherhood") || Has(asName, "BOS ") || Has(asName, "BoS ")
        Return G_Knight
    EndIf

    If Has(asName, "Minutem")
        Return G_Minutemen
    ElseIf Has(asName, "Railroad")
        Return G_Agent
    ElseIf Has(asName, "Triggerm")
        Return G_Triggerman
    EndIf

    ; Caravan Guard NPCs can be spawned with a shortened display label. The
    ; actor/base-aware caller also checks the original base name.
    If Has(asName, "Caravan Guard") || Has(asName, "Guard") || Has(asName, "Security") || Has(asName, "Watch") || Has(asName, "Patrol") || Has(asName, "Sentry")
        Return G_Guard
    EndIf

    ; Generic merchants get a Trader prefix everywhere, not just Nuka-World.
    ; Named unique merchants are excluded earlier and keep their authored names.
    If Has(asName, "Trader") || Has(asName, "Merchant") || Has(asName, "Vendor") || Has(asName, "Wasteland Traveler") || Has(asName, "Wasteland Traveller")
        Return G_Trader
    EndIf

    ; Plain first name only
    If Has(asName, "Child of Atom") || Has(asName, "Children Of Atom") || Has(asName, "Children of Atom") || Has(asName, "Zealot")
        Return G_Plain
    EndIf
    If Has(asName, "Operator") || Has(asName, "Disciple") || Has(asName, "Pack ") || Has(asName, "Trapper") || Has(asName, "Cultist")
        Return G_Plain
    EndIf
    If Has(asName, "Resident") || Has(asName, "Settler") || Has(asName, "Visitor") || Has(asName, "Survivor") || Has(asName, "Refugee") || Has(asName, "Worker") || Has(asName, "Doctor") || Has(asName, "Bartender") || Has(asName, "Citizen") || Has(asName, "Scavenger") || Has(asName, "Traveler") || Has(asName, "Traveller") || Has(asName, "Drifter") || Has(asName, "Wastelander") || Has(asName, "Farmer") || Has(asName, "Harborm") || Has(asName, "Harborw") || Has(asName, "Mercenary") || Has(asName, "Ghoul")
        Return G_Plain
    EndIf
    Return -1
EndFunction

; Based on the vanilla Raider level bands: Raider/Scum (1/4), Psycho/Scavver
; (9/14), Waster (21), and Survivalist/Veteran (30/39). Four readable tiers
; group those variants without depending on the localized/displayed suffix.
Int Function RaiderRank(Int aiLevel)
    If aiLevel < 9
        Return G_Raider
    ElseIf aiLevel < 21
        Return G_Marauder
    ElseIf aiLevel < 30
        Return G_Psycho
    EndIf
    Return G_Lunatic
EndFunction

; 0.3.0: a Gunner keeps the rank its label states. The vanilla tiers are
; Conscript, Private, Corporal, Sergeant, Lieutenant, Captain, Major, Colonel,
; Brigadier, plus Commander bosses. Gunner Mercenaries (merchant escorts) are
; guards, not ranked troops. Only a label with no rank word (plain "Gunner",
; "Gunner Sniper", "Gunner Visitor"...) falls back to the level-based rank.
Int Function GunnerGroupFor(String asName, Int aiLevel)
    If Has(asName, "Mercenary")
        Return G_Guard
    ElseIf Has(asName, "Commander")
        Return G_Commander
    ElseIf Has(asName, "Brigadier")
        Return G_Brigadier
    ElseIf Has(asName, "Colonel")
        Return G_Colonel
    ElseIf Has(asName, "Major")
        Return G_Private + 5
    ElseIf Has(asName, "Captain")
        Return G_Private + 4
    ElseIf Has(asName, "Lieutenant") || Has(asName, "Lt.")
        Return G_Private + 3
    ElseIf Has(asName, "Sergeant")
        Return G_Private + 2
    ElseIf Has(asName, "Corporal")
        Return G_Private + 1
    ElseIf Has(asName, "Private")
        Return G_Private
    ElseIf Has(asName, "Conscript")
        Return G_Conscript
    EndIf
    Return GunnerRank(aiLevel)
EndFunction

; 0.3.1: "Enclave <Rank> <name>". A rank word in the label wins; otherwise the
; same level ladder as Gunners. Ranks run Private..Major (6 groups).
Int Function EnclaveGroupFor(String asName, Int aiLevel)
    Int rank = GunnerRank(aiLevel) - G_Private
    If Has(asName, "Major")
        rank = 5
    ElseIf Has(asName, "Captain")
        rank = 4
    ElseIf Has(asName, "Lieutenant") || Has(asName, "Lt.")
        rank = 3
    ElseIf Has(asName, "Sergeant")
        rank = 2
    ElseIf Has(asName, "Corporal")
        rank = 1
    ElseIf Has(asName, "Private")
        rank = 0
    EndIf
    Return G_EnclavePrivate + rank
EndFunction

; True for every name group a Gunner can have been given (any build).
Bool Function IsGunnerGroup(Int aiGroup)
    If aiGroup >= G_Private && aiGroup <= G_Private + 5
        Return True
    ElseIf aiGroup >= G_LegendaryFirst + 1 && aiGroup <= G_LegendaryFirst + 6
        Return True
    EndIf
    Return aiGroup >= G_Conscript && aiGroup <= G_LegendaryCommander
EndFunction

Bool Function IsLegendaryGunnerGroup(Int aiGroup)
    Return (aiGroup >= G_LegendaryFirst + 1 && aiGroup <= G_LegendaryFirst + 6) || (aiGroup >= G_LegendaryConscript && aiGroup <= G_LegendaryCommander)
EndFunction

; Save migration: earlier builds ranked Gunners by level only. Move a Gunner
; whose saved rank differs from its label to the right rank, keeping its
; first name when that name is free. Legendary stays legendary.
Int Function GunnerCodeFor(Actor akActor, ActorBase akBase, String asShown, Int aiOldCode)
    If !akActor || !akBase || aiOldCode <= 0
        Return 0
    EndIf
    String label = akBase.GetName()
    If !Has(label, "Gunner")
        label = asShown
        If !Has(label, "Gunner")
            Return 0
        EndIf
    EndIf
    Int oldGroup = (aiOldCode - 1) / 1000
    If !IsGunnerGroup(oldGroup)
        Return 0
    EndIf
    Int newGroup = GunnerGroupFor(label, akActor.GetLevel())
    If IsLegendaryGunnerGroup(oldGroup)
        newGroup = LegendaryGroup(newGroup, False)
    EndIf
    If newGroup == oldGroup
        Return 0
    EndIf
    Int encoded = aiOldCode - 1
    Int newCode = 1 + newGroup * 1000 + ((encoded % 1000) / 100) * 100 + encoded % 100
    RefCollectionAlias target = SlotFor(newCode)
    If !target
        Return 0
    EndIf
    If WasRecentlyUsed(newCode) && target.Find(akActor) < 0
        Return RollCode(newGroup, akBase)
    EndIf
    Return newCode
EndFunction

Int Function GunnerRank(Int aiLevel)
    If aiLevel < 8
        Return G_Private        ; Private
    ElseIf aiLevel < 15
        Return G_Private + 1    ; Corporal
    ElseIf aiLevel < 22
        Return G_Private + 2    ; Sergeant
    ElseIf aiLevel < 30
        Return G_Private + 3    ; Lieutenant
    ElseIf aiLevel < 40
        Return G_Private + 4    ; Captain
    EndIf
    Return G_Private + 5        ; Major
EndFunction

; True if the actor still shows a plain base name (nobody renamed it).
; Checks both the leveled base and the placed base, since leveled NPCs
; may take their name from a template.
Bool Function IsStillBaseName(Actor akActor, ActorBase akLeveled, String asShown)
    String lev = akLeveled.GetName()
    If asShown == lev || asShown == "Legendary " + lev
        Return True
    EndIf
    ActorBase placed = akActor.GetActorBase()
    If placed
        String pn = placed.GetName()
        Return asShown == pn || asShown == "Legendary " + pn
    EndIf
    Return False
EndFunction

Int Function NameCount(Int aiGroup)
    Return 100   ; every group uses the full male or female list
EndFunction

; The message FormID sequence is contiguous even though the appended Nuka-World
; name quests use a separate QUST range. Form.GetName() returns the alias text.
String Function NameForCode(Int aiCode)
    If aiCode <= 0
        Return ""
    EndIf
    Int c = aiCode - 1
    Int iGroup = c / 1000
    Int sex = (c % 1000) / 100
    Int index = c % 100
    If iGroup > G_Last || sex > 1 || index > 99
        Return ""
    EndIf
    Int messageID = 0x000880 + ((iGroup * 2 + sex) * 100) + index
    If iGroup >= G_LegendaryForged
        messageID = 0x005000 + (((iGroup - G_LegendaryForged) * 2 + sex) * 100) + index
    EndIf
    Message nameMessage = Game.GetFormFromFile(messageID, PluginName) as Message
    If nameMessage
        Return nameMessage.GetName()
    EndIf
    Return ""
EndFunction

; Legendary version of a group: "Legendary Raider Max", "Legendary Boss Max",
; "Legendary Sergeant Ava", "Legendary Dr. Mia", ...
Int Function LegendaryGroup(Int aiGroup, Bool abRaider)
    If aiGroup == G_RaiderBoss
        Return G_LegendaryBoss
    ElseIf aiGroup == G_Raider
        Return G_LegendaryRaider
    ElseIf aiGroup == G_Marauder
        Return G_LegendaryMarauder
    ElseIf aiGroup == G_Psycho
        Return G_LegendaryPsycho
    ElseIf aiGroup == G_Lunatic
        Return G_LegendaryLunatic
    ElseIf aiGroup == G_Operator
        Return G_LegendaryOperator
    ElseIf aiGroup == G_Disciple
        Return G_LegendaryDisciple
    ElseIf aiGroup == G_Pack
        Return G_LegendaryPack
    ElseIf aiGroup == G_Hubologist
        Return G_LegendaryHubologist
    ElseIf aiGroup == G_Trader
        Return G_LegendaryTrader
    ElseIf aiGroup == G_Conscript
        Return G_LegendaryConscript
    ElseIf aiGroup == G_Colonel
        Return G_LegendaryColonel
    ElseIf aiGroup == G_Brigadier
        Return G_LegendaryBrigadier
    ElseIf aiGroup == G_Commander
        Return G_LegendaryCommander
    ElseIf aiGroup == G_ForgedBoss
        Return G_LegendaryForgedBoss
    ElseIf aiGroup >= G_EnclavePrivate && aiGroup < G_LegendaryEnclavePrivate
        Return aiGroup + 6
    ElseIf aiGroup == G_Plain
        If abRaider
            Return G_LegendaryRaider
        EndIf
        Return G_LegendaryPlain
    ElseIf aiGroup == G_Doctor
        Return G_LegendaryDoctor
    ElseIf aiGroup >= 1 && aiGroup <= 19
        Return G_LegendaryFirst + aiGroup - 1
    EndIf
    Return aiGroup
EndFunction

; Legendary group with faction names: a legendary Forged or Rust Devil is
; "Legendary Forged/Rust Devil <name>" at every level, not a Raider tier.
Int Function LegendaryGroupFor(Int aiGroup, String asLabel)
    If aiGroup == G_ForgedBoss
        Return G_LegendaryForgedBoss
    EndIf
    If aiGroup == G_Plain || (aiGroup >= G_Raider && aiGroup <= G_Lunatic)
        If Has(asLabel, "Rust Devil")
            Return G_LegendaryRustDevil
        ElseIf Has(asLabel, "Forged")
            Return G_LegendaryForged
        EndIf
    EndIf
    Return LegendaryGroup(aiGroup, IsRaiderName(asLabel))
EndFunction

Bool Function IsForgedBossName(String asName)
    Return Has(asName, "Forged") && (Has(asName, "Leader") || Has(asName, "Forged Boss"))
EndFunction

Bool Function IsRaiderTierName(String asName)
    Return Has(asName, "Raider") || Has(asName, "Forged") || Has(asName, "Rust Devil")
EndFunction

Bool Function IsRaiderName(String asName)
    Return IsRaiderTierName(asName) || Has(asName, "Operator") || Has(asName, "Disciple") || Has(asName, "Pack ")
EndFunction

; Wide mode fallback: human or ghoul race (creatures and robots never match).
Bool Function IsPersonRace(Actor akActor)
    Race r = akActor.GetRace()
    If !r
        Return False
    EndIf
    String n = r.GetName()
    Return n == "Human" || n == "Ghoul"
EndFunction

; Case-insensitive substring test. StringUtil.Find is case-sensitive, and the
; Papyrus VM interns string literals case-insensitively, so a literal such as
; "Raider" can silently take another casing (e.g. "raider") and then fail to
; match "Raider Scum". Papyrus == on strings ignores case, so fall back to
; comparing substrings with it.
Bool Function Has(String asText, String asWord)
    If StringUtil.Find(asText, asWord) >= 0
        Return True
    EndIf
    Int wl = StringUtil.GetLength(asWord)
    Int last = StringUtil.GetLength(asText) - wl
    If wl <= 0 || last < 0
        Return False
    EndIf
    ; Only build a substring where the first letter matches (== ignores case).
    String first = StringUtil.GetNthCharacter(asWord, 0)
    Int i = 0
    While i <= last
        If StringUtil.GetNthCharacter(asText, i) == first
            If StringUtil.Substring(asText, i, wl) == asWord
                Return True
            EndIf
        EndIf
        i += 1
    EndWhile
    Return False
EndFunction

; Lets a released living actor be named again (same name) when it reloads.
Function Release(ObjectReference akRef)
    If akRef && _processed
        akRef.RemoveKeyword(_processed)
    EndIf
EndFunction

; Exact-name match against the generated list ("|Name|Name|"). Case-sensitive
; on purpose: Has()'s case-insensitive fallback would scan the whole list.
Bool Function IsProtectedName(String asName)
    If asName == ""
        Return False
    EndIf
    Return StringUtil.Find(ProtectedNames, "|" + asName + "|") >= 0
EndFunction

; BEGIN PROTECTED NAMES (generated by tools/scan_data.py --protect; do not edit by hand)
String Property ProtectedNames = "|Ack-Ack|Aurelia|Bedlam|Bounty Target|Brother Andrew|Chancer|Cinder|Clutch|McDonnell|Radio|Red Tourette|Ricca|Ricky Braxton|SC01_TEST|SC02_TEST|SC03_TEST|SC04_TEST|Sparta|Tommy Whispers|Unknown|Zer0|Zer01|Zer02|Zer03|Zer04|Zer05|" AutoReadOnly Hidden
; END PROTECTED NAMES
