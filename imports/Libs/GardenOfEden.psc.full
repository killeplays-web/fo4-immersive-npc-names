ScriptName GardenOfEden Native Hidden

; #### This file is part of the mod "Garden of Eden Papyrus Script Extender" (F4SE plugin) by LarannKiar ####





   ; ##### Activator #####
   ;
Sound Function GetActivatorActivateSound(Activator akActivator) native global
   ;
Sound Function GetActivatorLoopSound(Activator akActivator) native global
   ;
   ; # returns the WaterType form of akActivator
WaterType Function GetWaterType(Activator akActivator) native global





   ; ##### Actor #####
   ;
   ; # makes this actor consume akPotionToDrink
   ; # ( it does not counts as Equip, which means it can be used to for example apply a Stimpak on the actor without the heal animation to be played )
Function DrinkPotion(Actor akActor, Potion akPotionToDrink) native global
   ;
   ; # forces this actor to exit their cover in combat
Function ExitCover(Actor akActor) native global
   ;
   ; # returns the FollowTarget of this actor
ObjectReference Function GetAIFollowTargetRef(Actor akActor) native global
   ;
   ; # returns the current AI target ( "target reference" ) of this actor
   ; # ( target reference is set immediatelly when the NPC's AI begins to target this reference )
   ; # ( it works with all kinds of AI packages and procedures, like Sandbox, Travel, Sit, Command Mode, etc. )
ObjectReference Function GetAITargetRef(Actor akActor) native global
   ;
   ; # returns this actor's animation speed ( practically, the actor's speed )
   ; # ( for reference: walking ~95, running ~350, sneaking ~50 )
Float Function GetActorAnimationSpeed(Actor akActor) native global	
   ;
   ; # returns the CombatStyle of this actor
CombatStyle Function GetCombatStyle(Actor akActor) native global
   ;
   ; # returns all actors whose combat target is akTarget
Actor[] Function GetCombatTargeters(Actor akTarget) native global
   ;
   ; # returns the Eye Height of this actor
   ; # ( e.g., while Sneaking, it returns ~80, while standing, ~120 )
   ; # ( jumping does not cause the value to go above ~120 )
Float Function GetCurrentEyeLevel(Actor akActor) native global
   ;
   ; # returns the Furniture Idle animation that this actor is currently performing while sitting
Idle Function GetCurrentFurnitureIdle(Actor akActor) native global
   ;
   ; # returns the most recent GameHour when this actor's AI package was reevaluated
   ; # ( hour format is like: 4pm = 16, 4am = 4 )
Int Function GetCurrentPackageHourEvaluated(Actor akActor) native global
   ;
   ; # returns the AI Package target, if it's a reference
   ; # ( works similarly to GetAITargetRef )
ObjectReference Function GetCurrentPackageTarget(Actor akActor) native global
   ;
   ; # returns the target speed of this actor
Float Function GetDesiredSpeed(Actor akActor) native global
   ;
   ; # returns the Detection level of this actor
   ; # ( range: -25 - 75 where negative values and 0 mean "undetected" or "hidden" )
Int Function GetDetectionLevel(Actor akActor) native global
   ;
   ; # returns this actor's EditorLocation as Form
Form Function GetEditorLocationForm(Actor akActor) native global
   ;
   ; # returns the Ammo of this actor's equipped weapon
Ammo Function GetEquippedWeaponAmmo(Actor akActor) native global
   ;
   ; # returns the loaded ammo count of this actor's equipped weapon
Int Function GetEquippedWeaponLoadedAmmoCount(Actor akActor) native global
   ;
   ; # returns the total weight of this actor's equipped inventory items
Float Function GetEquippedWeight(Actor akActor) native global
   ;
   ; # returns the MagicEffects of this actor
MagicEffect[] Function GetMagicEffects(Actor akActor) native global
   ;
   ; # returns this actor's EditorLocation as Location
Location Function GetMyEditorLocation(Actor akActor) native global
   ;
   ; # returns the last killer actor of this actor
   ; # ( note: cell reset doesn't clear this variable, it is stored in save games by the vanilla code )
Actor Function GetMyKiller(Actor akActor) native global
   ;
   ; # returns all nearby hostile actors
   ; # ( optional akOrigoRef, if it's = None, the Player will be the origo )
   ; # ( optional afDistance, if it's < 0, there's no distance ( full actor data map is used ) )
Actor[] Function GetNearbyHostiles(ObjectReference akOrigoRef = None, float afDistance = -1.0) native global
   ;
   ; # returns the current Furniture reference this actor
ObjectReference Function GetOccupiedFurnitureRef(Actor akActor) native global
   ;
   ; # returns the MarkerID ( "interact point index" ) of the actor's currently used Furniture reference
   ; # that akActor is currently sitting
Int Function GetOccupiedFurnitureRefMarkerID(Actor akActor) native global
   ;
   ; # returns this actor's Sex
Int Function GetSex(Actor akActor) native global
   ;
   ; # returns this actor's current AnimFaceArchetype attached to them
   ; # through Topic Info >> Response >> Response Text >> Emotion
   ; # ( note: this AnimFaceArchetype doesn't always get cleared when the aktor finishes their dialogue line )
Keyword Function GetSpeakingAnimArchetype(Actor akActor) native global
   ;
   ; # returns the Spells of this actor
Spell[] Function GetSpells(Actor akActor) native global
   ;
   ; # returns the time ( measured in seconds ) of a real-time hardcoded timer that starts when this actor submerges
Float Function GetUnderwaterTimer(Actor akActor) native global
   ;
   ; # returns true if this actor's weapon is drawn
Bool Function GetWeaponMagicDrawn(Actor akActor) native global
   ;
   ; # returns the WeaponState of akActor
   ; # 0 = Sheathed. 1 = WantToDraw. 2 = Drawing. 3 = Drawn. 4 = WantToSheathe. 5 = Sheating.
   ; # ( if akActor is the player and the player is currently in first person mode )
   ; # ( the game immediatelly sets state "drawn", so "drawing" only work for the player )
   ; # ( in third person mode. NPCs are not affected by this of course. )
Int Function GetWeaponState(Actor akActor) native global
   ;
   ; # basically makes the actor act as if they equipped something
   ; # ( optionally culls their bones that were involved in the equip process )
Function HandleItemEquip(Actor akActor, bool bCullBone = false) native global
   ;
   ; # returns true if this actor is avoiding the player
   ; # ( practially it's a getter function for SetAvoidPlayer() )
   ; # ( note: all NPCs are set to avoid the player by default as per vanilla design )
   ; # ( while "avoid" means "do not bump into the player if detected", not actual avoiding )
Bool Function IsAvoidingPlayer(Actor akActor) native global
   ;
   ; # returns true if this actor has a crippled limb
Bool Function IsCrippled(Actor akActor) native global
   ;
   ; # returns true if the current path this actor's pathfinding AI has calculated is valid ( i.e. can be pathed to )
Bool Function IsCurrentPathValid(Actor akActor) native global
   ;
   ; # returns true if this actor is firing their gun
   ; # ( does not apply to melee weapons )
Bool Function IsFiringWeapon(Actor akActor) native global
   ;
   ; # returns true if this actor is firing their gun while aiming ( "sighting" )
Bool Function IsFiringWeaponWhileSighting(Actor akActor) native global
   ;
   ; # returns true if this actor is Invulnerable
Bool Function IsInvulnerable(Actor akActor) native global
   ;
   ; # returns true if this actor is currently jumping
Bool Function IsJumping(Actor akActor) native global
   ;
   ; # returns true if this actor is pathing
Bool Function IsPathing(Actor akActor) native global
   ;
   ; # returns true if this actor just completed pathing
   ; # ( note: it doesn't necessarily mean the actor actually arrived at the path destination )
Bool Function IsPathingComplete(Actor akActor) native global
   ;
   ; # returns true if this actor is quadruped
Bool Function IsQuadruped(Actor akActor) native global
   ;
   ; # returns true if this actor is reloading their weapon
Bool Function IsReloadingWeapon(Actor akActor) native global
   ;
   ; # returns true if this actor is aiming
Bool Function IsSighting(Actor akActor) native global
   ;
   ; # returns true if this actor is taking health damage from an ActiveMagicEffect
Bool Function IsTakingHealthDamageFromActiveEffect(Actor akActor) native global
   ;
   ; # returns true if this actor is taking radiation damage from an ActiveMagicEffect
Bool Function IsTakingRadDamageFromActiveEffect(Actor akActor) native global
   ;
   ; # returns true if this actor is underwater ( i.e. submerged )
Bool Function IsUnderwater(Actor akActor) native global
   ;
   ; # returns true if this actor is holding their weapon "alerted"
   ; # ( e.g. Detection state change "NormalToAlert" ( see Quest >> Detection >> Topics ) triggers the alerted state )
Bool Function IsWeaponAlerted(Actor akActor) native global
   ;
   ; # returns true if this actor's weapon is blocked ( "lowered state" )
Bool Function IsWeaponBlocked(Actor akActor) native global
   ;
   ; # returns true if this actor is holding their weapon relaxed
Bool Function IsWeaponRelaxed(Actor akActor) native global
   ;
   ; # moves an actor instantly to this Furniture reference and makes them sit in it
   ; # optionally, specify the target MarkerID of akFurnitureRef
Function MoveActorToFurniture(Actor akActor, ObjectReference akFurnitureRef, int aiMarkerID = 0) native global
   ;
   ; # makes this actor instantly pick up iCount number of instances of akReferenceToPickUp
   ; # ( Can be used to clone inventory items because the code reattaches the picked up reference's instance data to the newly created inventory items )
Function PickUpObject(Actor akActor, ObjectReference akReferenceToPickUp, int aiCount, bool abPlayPickUpSound) native global
   ;
   ; # can be used to override the AI Package of this actor
Function PutCreatedPackage(Actor akActor, Package akPackage) native global
   ;
   ; # reloads the currently equipped weapon of akActor silently ( i.e. without the reload animation and sound )
Function ReloadWeaponSilent(Actor akActor) native global
   ;
   ; # resets the AI Package data of this actor
   ; # ( can be used to clear certain AI procedure related data, e.g. TargetObjectList of Find procedure )
Function ResetCurrentPackageData(Actor akActor) native global
   ;
   ; # resets the Havok physics of this actor
Function ResetHavokPhysics(Actor akActor) native global
   ;
   ; # changes the loaded ammo count of this actor's equipped weapon to aiAmmoCount
   ; # ( notes: ammo count in the actor's inventory won't be affected; magazine size doesn't matter: one can load 1 or even 500 rounds in a 10mm pistol )
Function SetEquippedWeaponLoadedAmmoCount(Actor akActor, Int aiAmmoCount) native global
   ;
   ; # sets the EditorLocation of this actor to akNewEditoLoc
   ; # ( note: it is only valid in the current game session and it is cleared on game exit )
Location Function SetMyEditorLocation(Actor akActor, Location akNewEditoLoc) native global
   ;
   ; # updates the alpha value of this actor
Function UpdateAlpha(Actor akActor) native global





   ; ##### Actor Finder / Processor #####
   ;
   ; # if aiMustHaveKeywordsMode = -1, akMustHaveKeywords check is skipped
   ; # if aiMustHaveKeywordsMode = 0, actors to be returned are required to have at least one keyword from akMustHaveKeywords ( disjunctive search )
   ; # if aiMustHaveKeywordsMode = 1, actors to be returned are required to have all keywords from akMustHaveKeywords ( conjunctive search )
   ; # same mechanism applies to akExcludeKeywords and aiExcludeKeywordsMode
   ; # if aiLifeState = -1, living/dead check is skipped ( so it returns both dead and living )
   ; # if aiLifeState = 0, the function only returns dead actors
   ; # if aiLifeState = 1, the function only returns living actors
   ; # if ai3DLoadedState = -1, loaded/unloaded check is skipped ( so it returns both loaded and unloaded )
   ; # if ai3DLoadedState = 0, the function only returns unloaded actors
   ; # if ai3DLoadedState = 1, the function only returns loaded actors
   ; # if aiHostileState = -1, friendly/hostile check is skipped ( so it returns both friendly and hostile )
   ; # if aiHostileState = 0, the function only returns friendly actors
   ; # if aiHostileState = 1, the function only returns hostile actors
   ; # if aiSex = -1, female/male check is skipped ( so it returns both female and male )
   ; # if aiSex = 0, the function only returns male actors
   ; # if aiSex = 1, the function only returns female actors
   ; # aiMinLevel and aiMaxLevel: min and max level parameters. -1 means no actor level check.
   ; # akMyCombatTarget: if specified, the function returns actors whose combat target is this actor
   ; # aiMustHaveKeywordsMode: if specified, the function returns only those actors whose combat target/targets has/have this keyword
   ; # asName: if specified, the function returns actors whose name is asName
   ; # aiReturnMode: 0 = all, 1 = only the closest, 2 = random. (Closest/random actor will be at Actor[0]).
   ; # aiReturnOrderMode: 1 = actors will be returned in ascending order by distance from akOrigoRef. 2 = descending. Else = randomly. ( akOrigoRef cannot be None for this parameter to do anything )
   ; # aiSelectiveProcessMode: allows you to select the ActorProcessLevel for FindActors
   ;     0 = all
   ;     1 = highActorProcess ( basically loaded actors )
   ;     2 = lowActorProcess
   ;     3 = middleLowActorProcess
   ;     4 = middleHighActorProcess ( many unloaded )
   ;		it is recommended to use GardenOfEden2.GetAllFormsByType("ACHR") instead of FindActors if you need to find unloaded actors because that is much faster
   ;
   ; # find actors
Actor[] Function FindActors(Keyword[] akMustHaveKeywords, Keyword[] akExcludeKeywords, \
	int aiMustHaveKeywordsMode = 1, int aiExcludeKeywordsMode = 1, ObjectReference akOrigoRef = None, float afDistance = -1.0, \
	int aiLifeState = -1, int ai3DLoadedState = -1, int aiHostileState = -1, int aiSex = -1, int aiMinLevel = -1, int aiMaxLevel = -1, Actor akMyCombatTarget = None, \
	Keyword akMyCombatTargetMustHaveKeyword = None, String asName = "", int aiReturnMode = 0, int aiReturnOrderMode = 1, int aiSelectiveProcessMode = 0) native global
   ;
   ; # iterates/sorts actors
Actor[] Function ProcessActors(Actor[] akActorsToProcess, Keyword[] akMustHaveKeywords, Keyword[] akExcludeKeywords, \
	int aiMustHaveKeywordsMode = 1, int aiExcludeKeywordsMode = 1, ObjectReference akOrigoRef = None, float afDistance = -1.0, \
	int aiLifeState = -1, int ai3DLoadedState = -1, int aiHostileState = -1, int aiSex = -1, int aiMinLevel = -1, int aiMaxLevel = -1, Actor akMyCombatTarget = None, \
	Keyword akMyCombatTargetMustHaveKeyword = None, String asName = "", int aiReturnMode = 0, int aiReturnOrderMode = 1) native global





   ; ##### ActorBase #####
   ;
   ; # About Data flag Set/Get functions:
   ; The ones that are related to
   ; 3D visual changes ( e.g., SetFemale ) require an additional
   ; Disable()-Enable() on the actor to make the engine
   ; refresh the actor's 3D based on the newly set data
   ; Data flag changes will not be stored in save games so, 
   ; upon exiting the game, these changes are cleared
   ;
Bool Function DoesntBleed(ActorBase akActorBase) native global
   ;
Int Function GetBaseDisposition(ActorBase akActorBase) native global
   ;
Int Function GetCalcLevelMax(ActorBase akActorBase) native global
   ;
Int Function GetCalcLevelMin(ActorBase akActorBase) native global
   ;
   ; # returns the Face Template
ActorBase Function GetFaceTemplateActorBase(ActorBase akActorBase) native global
   ;
   ; # returns the Far Away Skin
Armor Function GetFarAwaySkin(ActorBase akActorBase) native global
   ;
   ; # returns the Forced Location Ref Type
LocationRefType Function GetForcedLocRefType(ActorBase akActorBase) native global
   ;
   ; # returns the Gift Filter ( unused in game though )
FormList Function GetGiftFilter(ActorBase akActorBase) native global
   ;
   ; # returns the Power Armor Furniture
Furniture Function GetPowerArmorFurniture(ActorBase akActorBase) native global
   ;
String Function GetShortName(ActorBase akActorBase) native global
   ;
Int Function GetXPValueOffset(ActorBase akActorBase) native global
   ;
Bool Function HasAIDataTemplate(ActorBase akActorBase) native global
   ;
Bool Function HasAIDefPackListTemplate(ActorBase akActorBase) native global
   ;
Bool Function HasAIPackageTemplate(ActorBase akActorBase) native global
   ;
Bool Function HasAttackDataTemplate(ActorBase akActorBase) native global
   ;
Bool Function HasBaseDataTemplate(ActorBase akActorBase) native global
   ;
Bool Function HasBleedoutOverride(ActorBase akActorBase) native global
   ;
Bool Function HasFactionTemplate(ActorBase akActorBase) native global
   ;
Bool Function HasInventoryTemplate(ActorBase akActorBase) native global
   ;
Bool Function HasKeywordTemplate(ActorBase akActorBase) native global
   ;
Bool Function HasOppositeGenderAnims(ActorBase akActorBase) native global
   ;
Bool Function HasScriptTemplate(ActorBase akActorBase) native global
   ;
Bool Function HasSpellTemplate(ActorBase akActorBase) native global
   ;
Bool Function HasStatsTemplate(ActorBase akActorBase) native global
   ;
Bool Function HasTraitsTemplate(ActorBase akActorBase) native global
   ;
Bool Function IsAutoCalcStats(ActorBase akActorBase) native global
   ;
Bool Function IsChargenFacePreset(ActorBase akActorBase) native global
   ;
Bool Function IsFemale(ActorBase akActorBase) native global
   ;
Bool Function IsPCLevelMult(ActorBase akActorBase) native global
   ;
Bool Function IsRespawns(ActorBase akActorBase) native global
   ;
Bool Function IsSimpleActor(ActorBase akActorBase) native global
   ;
Bool Function IsSummonable(ActorBase akActorBase) native global
   ;
Bool Function IsUsesTemplate(ActorBase akActorBase) native global
   ;
Function SetAutoCalcStats(ActorBase akActorBase, bool abSet) native global
   ;
Function SetChargenFacePreset(ActorBase akActorBase, bool abSet) native global
   ;
Function SetDoesntBleed(ActorBase akActorBase, bool abSet) native global
   ;
   ; # sets the face template
   ; # ( this makes all actors templated from akActorBase to have the same appearance as akNewFaceBase but only after calling Disable-Enable() )
   ; # ( it doesn't work on a Traits templated ActorBase if the Traits Template points to a LeveledCharacter )
Function SetFaceTemplateActorBase(ActorBase akActorBase, ActorBase akNewFaceBase) native global
   ;
Function SetFemale(ActorBase akActorBase, bool abSet) native global
   ;
Function SetHasAIDataTemplate(ActorBase akActorBase, bool abSet) native global
   ;
Function SetHasAIDefPackListTemplate(ActorBase akActorBase, bool abSet) native global
   ;
Function SetHasAIPackageTemplate(ActorBase akActorBase, bool abSet) native global
   ;
Function SetHasAttackDataTemplate(ActorBase akActorBase, bool abSet) native global
   ;
Function SetHasBaseDataTemplate(ActorBase akActorBase, bool abSet) native global
   ;
Function SetHasBleedoutOverride(ActorBase akActorBase, bool abSet) native global
   ;
Function SetHasFactionTemplate(ActorBase akActorBase, bool abSet) native global
   ;
Function SetHasInventoryTemplate(ActorBase akActorBase, bool abSet) native global
   ;
Function SetHasKeywordTemplate(ActorBase akActorBase, bool abSet) native global
   ;
Function SetHasOppositeGenderAnims(ActorBase akActorBase, bool abSet) native global
   ;
Function SetHasScriptTemplate(ActorBase akActorBase, bool abSet) native global
   ;
Function SetHasSpellTemplate(ActorBase akActorBase, bool abSet) native global
   ;
Function SetHasStatsTemplate(ActorBase akActorBase, bool abSet) native global
   ;
Function SetHasTraitsTemplate(ActorBase akActorBase, bool abSet) native global
   ;
Function SetPCLevelMult(ActorBase akActorBase, bool abSet) native global
   ;
Function SetRespawns(ActorBase akActorBase, bool abSet) native global
   ;
   ; # sets the Short Name of this actor base to asShortName.
   ; # ( note: ActorBase ShortName is only saved in the current game session, it won't be stored in save games )
String Function SetShortName(ActorBase akActorBase, String asShortName) native global
   ;
Function SetSimpleActor(ActorBase akActorBase, bool abSet) native global
   ;
Function SetSummonable(ActorBase akActorBase, bool abSet) native global
   ;
Function SetUsesTemplate(ActorBase akActorBase, bool abSet) native global





   ; ##### Alias #####
   ;
Bool Function GetAliasAllowDead(Quest akQuest, int aiAliasID) native global
   ;
Bool Function GetAliasAllowDisabled(Quest akQuest, int aiAliasID) native global
   ;
Bool Function GetAliasAllowReuse(Quest akQuest, int aiAliasID) native global
   ;
Bool Function GetAliasAllowsCleared(Quest akQuest, int aiAliasID) native global
   ;
Bool Function GetAliasAllowsDestroyed(Quest akQuest, int aiAliasID) native global
   ;
Bool Function GetAliasAllowsReserved(Quest akQuest, int aiAliasID) native global
   ;
Bool Function GetAliasClearsNameOnRemove(Quest akQuest, int aiAliasID) native global
   ;
Bool Function GetAliasEssential(Quest akQuest, int aiAliasID) native global
   ;
   ; # returns the ExternalQuest's FormID in a hexadecimal form. ExternalQuest is the parent quest of a linked Alias.
   ; # ( for example, FormID [00067FF9] would be like [0x67ff9] )
String Function GetAliasExternalQuestHexFormID(Quest akQuest, int aiAliasID) native global
   ;
Bool Function GetAliasFindActorsOnly(Quest akQuest, int aiAliasID) native global
   ;
Bool Function GetAliasFindLoadedOnly(Quest akQuest, int aiAliasID) native global
   ;
Bool Function GetAliasFindPlayerClosest(Quest akQuest, int aiAliasID) native global
   ;
Bool Function GetAliasForcedFromAlias(Quest akQuest, int aiAliasID) native global
   ;
Bool Function GetAliasInitiallyDisabled(Quest akQuest, int aiAliasID) native global
   ;
Bool Function GetAliasIsDataAlias(Quest akQuest, int aiAliasID) native global
   ;
Bool Function GetAliasIsTransient(Quest akQuest, int aiAliasID) native global
   ;
String Function GetAliasName(Quest akQuest, int aiAliasID) native global
   ;
Bool Function GetAliasNoPickpocket(Quest akQuest, int aiAliasID) native global
   ;
Bool Function GetAliasOptional(Quest akQuest, int aiAliasID) native global
   ;
Bool Function GetAliasProtected(Quest akQuest, int aiAliasID) native global
   ;
Bool Function GetAliasQuestObject(Quest akQuest, int aiAliasID) native global
   ;
Bool Function GetAliasReservesRef(Quest akQuest, int aiAliasID) native global
   ;
Bool Function GetAliasSceneOptional(Quest akQuest, int aiAliasID) native global
   ;
Bool Function GetAliasStoresName(Quest akQuest, int aiAliasID) native global
   ;
Bool Function GetAliasUsesExternalLink(Quest akQuest, int aiAliasID) native global
   ;
Bool Function GetAliasUsesStoredName(Quest akQuest, int aiAliasID) native global
   ;
Int Function GetLinkedExternalAliasID(Quest akQuest, int aiAliasID) native global





   ; ##### Ammo #####
   ;
   ; # returns the ShortName of this ammo ( e.g., ".45" )
String Function GetAmmoShortName(Ammo akAmmo) native global





   ; ##### Book #####
   ;
Static Function GetBookInventoryArt(Book akBook) native global





   ; ##### CameraShot #####
   ;
Float Function GetCamShotMaxTime(CameraShot akCamShot) native global
   ;
Float Function GetCamShotMinTime(CameraShot akCamShot) native global
   ;
Float Function GetGlobalTimeMult(CameraShot akCamShot) native global
   ;
Float Function GetLocationSpring(CameraShot akCamShot) native global
   ;
Float Function GetNearTargetDistance(CameraShot akCamShot) native global
   ;
Float Function GetPlayerTimeMult(CameraShot akCamShot) native global
   ;
Float Function GetRotationOffsetX(CameraShot akCamShot) native global
   ;
Float Function GetRotationOffsetY(CameraShot akCamShot) native global
   ;
Float Function GetRotationOffsetZ(CameraShot akCamShot) native global
   ;
Float Function GetTargetPercentBetweenActors(CameraShot akCamShot) native global
   ;
Float Function GetTargetSpring(CameraShot akCamShot) native global
   ;
Float Function GetTargetTimeMult(CameraShot akCamShot) native global





   ; ##### Cell #####
   ;
   ; returns the WorldSpace of this cell
WorldSpace Function GetCellWorldSpace(Cell akCell) native global





   ; ##### Container #####
   ;
   ; # returns this container's FilterList ( Contains Only list )
FormList Function GetContainOnlyList(Container akContainer) native global
   ;
Sound Function GetContainerCloseSound(Container akContainer) native global
   ;
Sound Function GetContainerOpenSound(Container akContainer) native global
   ;
Sound Function GetContainerTakeAllSound(Container akContainer) native global





   ; ##### Door #####
   ;
String Function GetAltCloseText(Door akDoor) native global
   ;
String Function GetAltOpenText(Door akDoor) native global
   ;
Sound Function GetDoorCloseSound(Door akDoor) native global
   ;
Sound Function GetDoorLoopSound(Door akDoor) native global
   ;
Sound Function GetDoorOpenSound(Door akDoor) native global





   ; ##### EffectShader #####
   ;
Float Function GetAlphaTestEndTime(EffectShader akEffectShader) native global
   ;
Float Function GetAlphaTestEndValue(EffectShader akEffectShader) native global
   ;
Float Function GetAlphaTestStartTime(EffectShader akEffectShader) native global
   ;
Float Function GetAlphaTestStartValue(EffectShader akEffectShader) native global
   ;
Float Function GetEdgeAlphaFadeInTime(EffectShader akEffectShader) native global
   ;
Float Function GetEdgeAlphaFadeOutTime(EffectShader akEffectShader) native global
   ;
Float Function GetEdgeAlphaFullPercent(EffectShader akEffectShader) native global
   ;
Float Function GetEdgeAlphaFullTime(EffectShader akEffectShader) native global
   ;
   ; # PersistentPercent means Alpha Ratio
Float Function GetEdgeAlphaPersistentPercent(EffectShader akEffectShader) native global
   ;
Float Function GetEdgeAlphaPulseAmplitude(EffectShader akEffectShader) native global
   ;
Float Function GetEdgeAlphaPulseFrequency(EffectShader akEffectShader) native global
   ;
   ; # ExponentValue means Fall Off
Float Function GetEdgeExponentValue(EffectShader akEffectShader) native global
   ;
Float Function GetFillAlphaFadeInTime(EffectShader akEffectShader) native global
   ;
Float Function GetFillAlphaFadeOutTime(EffectShader akEffectShader) native global
   ;
Float Function GetFillAlphaFullPercent(EffectShader akEffectShader) native global
   ;
Float Function GetFillAlphaFullTime(EffectShader akEffectShader) native global
   ;
Float Function GetFillAlphaPersistentPercent(EffectShader akEffectShader) native global
   ;
Float Function GetFillAlphaPulseAmplitude(EffectShader akEffectShader) native global
   ;
Float Function GetFillAlphaPulseFrequency(EffectShader akEffectShader) native global
   ;
Float Function GetFillTextureUAnimSpeed(EffectShader akEffectShader) native global
   ;
Float Function GetFillTextureUScale(EffectShader akEffectShader) native global
   ;
Float Function GetFillTextureVAnimSpeed(EffectShader akEffectShader) native global
   ;
Float Function GetFillTextureVScale(EffectShader akEffectShader) native global





   ; ##### EncounterZone #####
   ;
Bool Function GetDisableCombatBoundary(EncounterZone akEncounterZone) native global
   ;
Form Function GetEncounterZoneOwner(EncounterZone akEncounterZone) native global
   ;
Bool Function GetMatchPCBelowMin(EncounterZone akEncounterZone) native global





   ; ##### Explosion #####
   ;
Float Function GetExplosionDamage(Explosion akExplosion) native global
   ;
Float Function GetExplosionForce(Explosion akExplosion) native global
   ;
Float Function GetExplosionImageSpaceRadius(Explosion akExplosion) native global
   ;
ImpactDataSet Function GetExplosionImpactDataSet(Explosion akExplosion) native global
   ;
Float Function GetExplosionInnerRadius(Explosion akExplosion) native global
   ;
Light Function GetExplosionLight(Explosion akExplosion) native global
   ;
Float Function GetExplosionOuterRadius(Explosion akExplosion) native global
   ;
Float Function GetExplosionPlacedObjectAutoFadeDelay(Explosion akExplosion) native global
   ;
Int Function GetExplosionProjectileCount(Explosion akExplosion) native global
   ;
Sound Function GetExplosionSound1(Explosion akExplosion) native global
   ;
Sound Function GetExplosionSound2(Explosion akExplosion) native global
   ;
Projectile Function GetExplosionSpawnedProjectile(Explosion akExplosion) native global
   ;
Float Function GetExplosionSpreadDegrees(Explosion akExplosion) native global
   ;
Float Function GetExplosionVerticalOffsetMult(Explosion akExplosion) native global





   ; ##### Faction #####
   ;
Bool Function GetFactionBuysNonStolen(Faction akFaction) native global
   ;
Bool Function GetFactionBuysStolen(Faction akFaction) native global
   ;
Bool Function GetFactionCrimeArrest(Faction akFaction) native global
   ;
Bool Function GetFactionCrimeAttackOnSight(Faction akFaction) native global
   ;
Int Function GetFactionEndHour(Faction akFaction) native global
   ;
Int Function GetFactionLocationRadius(Faction akFaction) native global
   ;
   ; # returns the Merchant Container reference of this faction
ObjectReference Function GetFactionMerchantContainer(Faction akFaction) native global
   ;
Bool Function GetFactionNotBuySell(Faction akFaction) native global
   ;
   ; # returns the Buy/Sell list of this faction
FormList Function GetFactionSellBuyList(Faction akFaction) native global
   ;
Int Function GetFactionStartHour(Faction akFaction) native global





   ; ##### Form #####
   ;
   ; # returns this form's FormID as a hexadecimal string
   ; # ( works on IsCreated() references too (e.g., "ff012345") )
String Function GetHexFormID(Form akForm) native global
   ;
   ; # returns true if this Static form has the Heading Marker flag
Bool Function IsHeadingMarker(Form akForm) native global
   ;
   ; # returns true if this Static form has the Headtrack Marker flag
Bool Function IsHeadtrackMarker(Form akForm) native global
   ;
   ; # returns true if this form is IgnoredBySandbox ( see Furnitures and Idle Markers )
Bool Function IsIgnoredBySandbox(Form akForm) native global
   ;
   ; # true after event OnInit()
Bool Function IsInitialized(Form akForm) native global
   ;
   ; # convenience function: compares the Player ActorBase/Actor Reference form with another Form/Reference
Bool Function IsPlayer(Form akFormToCompareWith) native global
   ;
Bool Function IsPlayerRef(ObjectReference akReferenceToCompareWith) native global





   ; ##### FormList #####
   ;
   ; # counts how many forms added with AddForm() this form list has
Int Function NumScriptAddedForms(FormList akFormList) native global
   ;
   ; # returns all base forms in this form list as an array
   ; # ( for references, use GetFormListReferences from GardenOfEden2.psc )
Form[] Function ReturnFormListAsArray(FormList akFormList) native global





   ; ##### Furniture #####
   ;
   ; # returns the Associated Form of this furniture
Form Function GetAssociatedForm(Furniture akFurniture) native global
   ;
   ; # returns the Marker Keyword of the Furniture Marker at the given MarkerIndex
   ; # ( this keyword is used to restrict the availability of the furniture marker to actors that have this keyword attached to them, e.g. see FaceGenBarberChair )
Keyword Function GetFurnitureMarkerKeyword(Furniture akFurniture, Int MarkerIndex) native global
   ;
   ; # returns the how many Furniture Markers this furniture has, including both the inactive and active ones
Int Function NumFurnitureMarkers(Furniture akFurniture) native global





   ; ##### Game #####
   ;
   ; # returns the aspect ratio based on the player's resolution setting as string
   ; # for example, for the resolution 1920:1080, it'd be "16:9"
String Function GetAspectRatio() native global
   ;
   ; # returns the current CharGenHUDMode ( see Game.SetCharGenHUDMode() )
Int Function GetChargenHUDMode() native global
   ;
   ; # returns true if someone is Greeting/saying a Hello line to the player
Bool Function GetGreetingPlayer() native global
   ;
   ; # returns true if we're InsideMemoryHUDMode ( see Game.SetInsideMemoryHUDMode(aInsideMemory) )
Bool Function GetIsInsideMemoryHUDMode() native global
   ;
   ; # conveient way to call "UI.IsMenuOpen("LooksMenu")"
Bool Function GetIsLooksMenuOpen() native global
   ;
   ; # returns true if the player is controlled by AI
Bool Function GetIsPlayerAIControlled() native global
   ;
   ; # returns true if the player is controlled by AI from position
Bool Function GetPlayerAIControlledFromPos() native global
   ;
   ; # returns true if the player is controlled by AI to position
Bool Function GetPlayerAIControlledToPos() native global
   ;
   ; # returns the player's ArmorRating
Float Function GetPlayerArmorRating() native global
   ;
   ; # returns true if the player is attacked
Bool Function GetPlayerBeenAttacked() native global
   ;
   ; # returns the CharGen Race of the Player
Race Function GetPlayerCharGenRace() native global
   ;
   ; # conveient way to call "Game.GetPlayer().GetCurrentLocation()"
Location Function GetPlayerCurrentLocation() native global
   ;
   ; # returns true if the player has a [Modded] save game
Bool Function GetPlayerEverModded() native global
   ;
   ; # returns the Eye Height of the Player ( always ~ 120 due to HumanRace data )
Float Function GetPlayerEyeHeight() native global
   ;
   ; # returns the Facial Complexity texture set of the Player
TextureSet Function GetPlayerFacialComplexityTexture() native global
   ;
   ; # conveient way to call "Game.GetPlayer().IsInCombat()"
Bool Function GetPlayerIsInCombat() native global
   ;
   ; # returns the most recently played Holotape in the Pip-Boy ( cleared on game exit )
Holotape Function GetPlayerLastPlayedHolotape() native global
   ;
   ; # return true if the player aims at a target
Bool Function GetPlayerOverAutoAimTarget() native global
   ;
   ; # returns true if the player is saying a Hello or Greeting line
Bool Function GetPlayerSayingHello() native global
   ;
   ; # returns true while the player is in the SleepWaitMenu
   ; # ( note: lying on a bed does not count as sleeping )
Bool Function GetPlayerSleeping() native global
   ;
   ; # returns true if the player is sprinting
Bool Function GetPlayerSprinting() native global
   ;
   ; # returns true if the player's 3rd person model should be shown
   ; # ( note: does not matter if the player's model is actually visible or not )
Bool Function GetPlayerThirdPersonModelShown() native global
   ;
   ; # returns the VATS attacker actor
Actor Function GetVATSAttacker() native global
   ;
   ; # returns how long the VATS camera is delayed to shut down after a kill
Float Function GetVATSCastingAfterKillDelay() native global
   ;
   ; # returns the VATS execute command time ( in seconds )
   ; # ( starts when the Player "Accept" the selection in the VATSMenu )
Float Function GetVATSCommandTime() native global
   ;
   ; # returns the Critical Charge value
   ; # ( valid range: 0 - 100; note: works when VATSMenu is closed )
Float Function GetVATSCriticalCharge() native global
   ;
   ; # returns the current Critical Hits count
   ; # ( note that the player must have the Critical Banker perk to be able to save Critical Hits )
Int Function GetVATSCriticalCount() native global
   ;
   ; # return true after the first VATS shot
Bool Function GetVATSIsFirstAttackExecuted() native global
Bool Function GetVATSIsFirstAttackFired() native global
   ;
   ; # returns true when the VATS camera is ready to shut down
Bool Function GetVATSIsReadyForShutdown() native global
   ;
   ; # VATS time multiplier
Float Function GetVATSMagicTimeSlowdown() native global
   ;
   ; # returns the maximum Critical Count (i.e. the max possible Critical Hit slots the player can have based on their Critical Banker perk rank )
Int Function GetVATSMaxCriticalCount() native global
   ;
   ; # returns 1 during "VATSCamera" playback. Otherwise, -1.
Int Function GetVATSMode() native global
   ;
   ; # returns the Mysterious Stranger's actor form ( determined by an INI or GameSetting )
Actor Function GetVATSMysteriousStranger() native global
   ;
   ; # returns the VATS playback time ( in seconds )
   ; # ( restarts when the Player "Accept" the selection in the VATSMenu )
Float Function GetVATSPlaybackTime() native global
   ;
   ; # VATS time multiplier
Float Function GetVATSPlayerMagicTimeSlowdown() native global
   ;
   ; # returns the VATS target reference
ObjectReference Function GetVATSTarget() native global
   ;
   ; # returns true if the VATS code tries to
   ; # teleport in the Mysterious Stranger
   ; # ( note that this doesn't necessarily mean the Mysterious Stranger actually appears )
Bool Function GetVATSWantsStranger() native global
   ;
   ; # returns true if the player is in 3rd person mode
   ; # ( note: does not matter if the Player's 3D is actually visible or not )
Bool Function Is3rdPersonVisible() native global
   ;
   ; # returns true if the Pip-Boy's flashlight is turned on
Bool Function IsPipboyFlashlightOn() native global
   ;
   ; # returns true if the player's gun is blocked by a close object like a wall or NPC
   ; # ( note: "blocked gun" technically means "lowered weapon" )
Bool Function IsPlayerGunBlocked() native global
   ;
   ; # removes the Power Armor icon from the Pip-Boy's map
   ; # ( the actual Power Armor doesn't get deleted )
Function RemoveLastUsedPowerArmorFromMap() native global
   ;
   ; # makes the game code think the player is in SneakMode ( without the sneak animation )
Function SetPlayerSneaking(bool abStartSneaking) native global
   ;
   ; # sets the VATS Critical Charge
Float Function SetVATSCriticalCharge(float afValue) native global
   ;
   ; # sets the VATS Critical Count
Int Function SetVATSCriticalCount(int aiValue) native global
   ;
   ; # sets the VATS Max Critical Count
   ; # ( note: the player must have the Critical Banker perk )
Int Function SetVATSMaxCriticalCount(int aiValue) native global
   ;
   ; # sets this actor to the Mysterious Stranger
   ; # ( the actor must be prepared to be the Mysterious Stranger in the Creation Kit )
   ; # ( because the game code internally calls Disable() on this NPC once the VATS menu is closed )
   ; # ( the changed actor will not be stored in save games, cleared on game exit )
Actor Function SetVATSMysteriousStranger(Actor akActor) native global





   ; ##### Hazard #####
   ;
Float Function GetHazardFullEffectRadius(Hazard akHazard) native global
   ;
Float Function GetHazardImageSpaceRadius(Hazard akHazard) native global
   ;
ImpactDataSet Function GetHazardImpactDataSet(Hazard akHazard) native global
   ;
Float Function GetHazardLifetime(Hazard akHazard) native global
   ;
Light Function GetHazardLight(Hazard akHazard) native global
   ;
Float Function GetHazardRadius(Hazard akHazard) native global
   ;
Sound Function GetHazardSound(Hazard akHazard) native global
   ;
Float Function GetHazardTaperCurve(Hazard akHazard) native global
   ;
Float Function GetHazardTaperWeight(Hazard akHazard) native global
   ;
Float Function GetHazardTargetInterval(Hazard akHazard) native global





   ; ##### Holotape #####
   ;
String Function GetProgramFile(Holotape akHolotape) native global





   ; ##### Idle #####
   ;
   ; # returns the name of this idle's Anim Event
String Function GetAnimEventName(Idle akIdle) native global
   ;
   ; # returns the name ( the full file path) of this idle's Anim File
String Function GetAnimFileName(Idle akIdle) native global
   ;
   ; # returns the name ( full file path ) of this idle animation's Behavior Graph
   ; # ( like "actors\Character\_1stPerson\Behaviors\RootBehavior.hkx" )
String Function GetBehaviorGraphName(Idle akIdle) native global





   ; ##### IdleMarker #####
   ;
Keyword Function GetAnimArchType(IdleMarker akIdleMarker) native global
   ;
Keyword Function GetFlavorAnim(IdleMarker akIdleMarker) native global





   ; ##### Inventory #####
   ;
   ;
   ; aiItemIndex enumeration starts at 1 unlike most arrays.
   ; Note that upon equipping/unequipping an item
   ; in an item stack, the item's aiItemIndex usually changes,
   ;
   ;
   ; # adds a Keyword to this item's InstanceData
   ; # ( note: only Weapon and Armors items have InstanceData )
Function AddKeywordToNthItemInstanceData(ObjectReference akReference, int aiItemIndex, Keyword akKeyword) native global
   ;
   ; # changes the DisplayName of the Nth item
   ; # ( changed name will be reset once the item is removed from the inventory )
   ; # ( use SetNthItemName ( added in v18.4 ) if you need to keep the changed name after removing the item from the inventory )
Function ChangeNthItemDisplayName(ObjectReference akReference, int aiItemIndex, String asNewName) native global
   ;
   ; # copies the Nth item
Bool Function CopyNthItem(ObjectReference akReference, int aiItemIndex, ObjectReference akTargetReference,  int aiCount = -1) native global
   ;
   ; # drops the Nth item
ObjectReference Function DropNthItem(ObjectReference akReference, int aiItemIndex, int aiCount = -1) native global
ObjectReference Function DropNthItemEx(Actor akActor, int aiItemIndex, ObjectReference akDropTargetRef = None, int aiCount = -1) native global
   ;
   ; # equips the Nth item
Bool Function EquipNthItem(Actor akActor, int aiItemIndex, bool abPlaySound = true, bool abEquipLock = false) native global
   ;
   ; # returns the item indexes of all equipped items
Int[] Function GetEquippedItemIndexes(ObjectReference akReference) native global
   ;
   ; # returns the item indexes of all Favorite items
Int[] Function GetFavoriteItemIndexes(ObjectReference akReference) native global
   ;
   ; # returns the highest aiItemIndex that exists in the inventory
   ; # ( note: it is not equivalent to GetItemCount or GetInventoryItems().Length: the first sums up all items, the latter returns how many different Base Forms the inventory contains )
Int Function GetInventoryItemCount(ObjectReference akReference) native global
   ;
   ; # finds items with the given FormID
Int[] Function GetItemIndexesByFormID(ObjectReference akReference, int aiFormID) native global
   ;
   ; # finds items with the given HexFormID
Int[] Function GetItemIndexesByHexFormID(ObjectReference akReference, String asHexFormID) native global
   ;
   ; # finds items with the given name
Int[] Function GetItemIndexesByName(ObjectReference akReference, String sItemName, bool abExactMatch = true, bool abReversedMode = false) native global
   ;
   ; # returns the BaseID of the Nth item ( some items like Potions have these; this is not the Base Form's FormID )
Int Function GetNthItemBaseID(ObjectReference akReference, int aiItemIndex) native global
   ;
   ; # returns how many of the Nth item's BaseForm can be found in the inventory
Int Function GetNthItemCount(ObjectReference akReference, int aiItemIndex) native global
   ;
   ; # returns the FormID of the Nth item
   ; # ( note: for items whose FormID starts with "FE" (forms added by .esl files), the (signed) int32 Papyrus uses overflows )
   ; # ( native formID is unsigned 32bit integer: uint32 )
   ; # ( use IntToHex() for 0xFF and 0xFE items to avoid overflow then find the form by Game.GetForm() )
Int Function GetNthItemFormID(ObjectReference akReference, int aiItemIndex) native global
   ;
   ; # returns true if the Nth item has the specified ObjectMod ( note: only Armors and Weapons can have ObjectMods )
Int Function GetNthItemHasMod(ObjectReference akReference, int aiItemIndex, ObjectMod akObjectMod) native global
   ;
   ; # returns the HexFormID of the Nth item
String Function GetNthItemHexFormID(ObjectReference akReference, int aiItemIndex, bool addZeroXPrefix = false) native global
   ;
   ; # returns the stacked item index of the Nth item
   ; # ( useful if one would like to know "where" the item is within a stack )
Int Function GetNthItemIndexInStack(ObjectReference akReference, int aiItemIndex) native global
   ;
   ; # returns all InstanceData keywords of the Nth item
Keyword[] Function GetNthItemInstanceDataAllKeywords(ObjectReference akReference, int aiItemIndex) native global
   ;
   ; # returns 1 if the Nth item's InstanceData has this Keyword; 0 if not; -1 if error
Int Function GetNthItemInstanceDataHasKeyword(ObjectReference akReference, int aiItemIndex, Keyword akKeyword) native global
   ;
   ; # returns true if the Nth item is EquipState locked
   ; # ( notes: EquipStateLock behavior is different for NPCs and the player) 
   ; # ( the player can't unequip an EquipState locked item in the Pip-Boy menu, the HUD would display "You can't unequip this item.")
   ; # ( however, EquipState locked items can be removed from the player's inventory without having to release the EquipState lock first )
   ; # ( when equipping an NPC with a Weapon or Armor in the ContainerMenu, the item automatically becomes EquipState locked as per vanilla design so the NPC won't unequip it in combat for example )
   ; # ( the player can unequip EquipState locked items from NPCs easily in the ContainerMenu )
Int Function GetNthItemIsEquipStateLocked(ObjectReference akReference, int aiItemIndex) native global
   ;
   ; # returns true if the Nth item is equipped; returns -1 on error ( e.g. not item exists with the given index )
Int Function GetNthItemIsEquipped(ObjectReference akReference, int aiItemIndex) native global
   ;
   ; # returns true if the Nth item is a Favorite item
Int Function GetNthItemIsFavorite(ObjectReference akReference, int aiItemIndex) native global
   ;
   ;
   ; # returns true if the Nth item is Temporary
Int Function GetNthItemIsTemporary(ObjectReference akReference, int aiItemIndex) native global
   ;
   ;
   ; # returns the ObjectMod flagged as Legendary of the Nth item
ObjectMod Function GetNthItemLegendaryMod(ObjectReference akReference, int aiItemIndex) native global
   ;
   ; # returns the Nth item's name
String Function GetNthItemName(ObjectReference akReference, Int aiItemIndex) native global
   ;
   ; # returns the UniqueID of the Nth item ( some items like Potions have these )
Int Function GetNthItemUniqueID(ObjectReference akReference, int aiItemIndex) native global
   ;
   ; # returns the Nth item's value ( Potions are not implemented yet )
Int Function GetNthItemValue(ObjectReference akReference, int aiItemIndex) native global
   ;
   ; # returns the Nth item's weight
Float Function GetNthItemWeight(ObjectReference akReference, int aiItemIndex) native global
   ;
   ; # returns true if the Nth item has InstanceData ( Weapons and Armors can have those )
   ; # ( InstanceData is mandatory for items to have various non base form inherited data like Keywords )
Bool Function HasInstanceData(ObjectReference akReference, int aiItemIndex) native global
   ;
   ;
   ; # returns certain inventory data in a String[]
   ; # if all parameters are set, the result would look like "[3] Sighted Combat Rifle (E) (F) (L) (Locked) (Q) (DisplayName)" )
   ;
String[] Function PrintInventoryItems(ObjectReference akReference, bool abMarkItemIndex = false, bool abIncludeItemCount = false, \
	bool abMarkEquipped = false, bool abMarkFavorite = false, bool abMarkLegendary = false, bool abMarkEquipStateLocked = false, bool abMarkQuestItem = false, bool abMarkDisplayName = false, \
	bool abIncludeWeapons = true, bool abIncludeArmors = true, bool abIncludePotions = true, \
	bool abIncludeMiscItems = true, bool abIncludeBook = true, bool abIncludeHolotape = true, \
	bool abIncludeKeys = true, bool abIncludeAmmo = true) native global
   ;
   ; # removes a Keyword from this item's InstanceData
   ; # ( note: only Weapon and Armors items have InstanceData )
Function RemoveKeywordFromNthItemInstanceData(ObjectReference akReference, int aiItemIndex, Keyword akKeyword) native global
   ;
   ; # removes the Nth item
Bool Function RemoveNthItem(ObjectReference akReference, int aiItemIndex, int aiCount = -1) native global
   ;
   ; # removes the DisplayName of the Nth item
   ; # ( see ChangeNthItemDisplayName() for details )
Function RemoveNthItemDisplayName(ObjectReference akReference, int aiItemIndex) native global
   ;
   ; # sets/unsets an EquipState lock on the Nth item
Bool Function SetEquipStateLocked(ObjectReference akReference, int aiItemIndex, bool abLock) native global
   ;
   ; # transfers the from one inventory to another
   ; # ( akReference and akTargetReference can be the same reference )
Bool Function TransferNthItem(ObjectReference akReference, int aiItemIndex, ObjectReference akTargetReference, int aiCount = -1) native global
   ;
Bool Function UnequipNthItem(Actor akActor, int aiItemIndex, bool abPlaySound = true, bool abReleaseEquipLock = false) native global





   ; ##### ImageSpaceModifier #####
   ;
Bool Function GetUseTargetForDepthOfField(ImageSpaceModifier akImageSpaceMod) native global
   ;
Bool Function GetUseTargetForRadialBlur(ImageSpaceModifier akImageSpaceMod) native global





   ; ##### Light #####
   ;
Float Function GetAttentuationConstant(Light akLight) native global
   ;
Float Function GetAttentuationExponent(Light akLight) native global
   ;
Float Function GetAttentuationScalar(Light akLight) native global
   ;
Float Function GetFlickerIntensityAmplitude(Light akLight) native global
   ;
Float Function GetFlickerMovementAmplitude(Light akLight) native global
   ;
Float Function GetFlickerPeriod(Light akLight) native global
   ;
Float Function GetGodraysNearClipDistance(Light akLight) native global
   ;
Float Function GetLightFOV(Light akLight) native global
   ;
Float Function GetLightFallOffExponent(Light akLight) native global
   ;
Float Function GetLightNearDistance(Light akLight) native global
   ;
Int Function GetLightRadius(Light akLight) native global
   ;
Float Function GetNearClipDistance(Light akLight) native global





   ; ##### Location #####
   ;
   ; # returns the Actor Fade Mult value ( measured in game units )
Float Function GetActorFadeMult(Location akLocation) native global
   ;
   ; # returns the Cell Keys
Int[] Function GetCellKeys(Location akLocation) native global
   ;
   ; # returns the LocationRefTypes
LocationRefType[] Function GetLocationRefTypes(Location akLocation) native global
   ;
   ; # returns the MusicType
MusicType Function GetMusicType(Location akLocation) native global
   ;
   ; # returns the RefIDs of this location's Parent Spaces ( Worldspaces )
Int[] Function GetParentSpaceIDs(Location akLocation) native global
   ;
   ; # returns the RefIDs of this location's Special Refs
   ; # ( Special Refs highly depend on the location but it includes for example the Workshop reference, Provisioner start/end markers, center marker and the Unique Actors placed in this location in the editor )
Int[] Function GetSpecialRefRefIDs(Location akLocation) native global
   ;
   ; # returns the Special Refs of this location
ObjectReference[] Function GetSpecialRefs(Location akLocation) native global
   ;
   ; # returns the Unique Actors' RefIDs
   ; # ( locations keep an array of Unique Actors; this is how the Story Manager is able to find Unique Actors when starting a quest )
   ; # ( see Quest >> Quest Alias >> Fill Type >> Unique Actor )
Int[] Function GetUniqueActorRefIDs(Location akLocation) native global
   ;
   ; # returns the Unique Actors
Actor[] Function GetUniqueActors(Location akLocation) native global
   ;
   ; # returns the ActorBases of the Unique Actors found in this location
ActorBase[] Function GetUniqueNPCs(Location akLocation) native global

   ;
   ; # returns the World Location Radius value ( measured in game units )
Float Function GetWorldLocRadius(Location akLocation) native global
   ;
   ; # returns the World Location Marker
ObjectReference Function GetWorldLocationMarker(Location akLocation) native global





   ; ##### MagicEffect #####
   ;
   ; # returns the AssociatedItem
   ; # ( Assoc. Item 1 in the Creation Kit )
Form Function GetAssociatedItem(MagicEffect akMagicEffect) native global
   ;
EffectShader Function GetEffectVisualsEffectShader(MagicEffect akMagicEffect) native global
   ;
Explosion Function GetEffectVisualsExplosion(MagicEffect akMagicEffect) native global
   ;
Projectile Function GetEffectVisualsProjectile(MagicEffect akMagicEffect) native global
   ;
   ; # returns the Equip Ability
Spell Function GetEquipAbility(MagicEffect akMagicEffect) native global
   ;
   ; # returns how many Counter Effects akMagicEffect has
Int Function GetNumCounterEffects(MagicEffect akMagicEffect) native global
   ;
   ; # returns the Perk to Apply
Perk Function GetPerkToApply(MagicEffect akMagicEffect) native global
   ;
   ; # returns the Resist Value of this magic effect
ActorValue Function GetResistValue(MagicEffect akMagicEffect) native global
   ;
Float Function GetScriptEffectAIDataDelayTime(MagicEffect akMagicEffect) native global
   ;
Float Function GetScriptEffectAIDataScore(MagicEffect akMagicEffect) native global
   ;
Int Function GetSpellMakingArea(MagicEffect akMagicEffect) native global
   ;
Float Function GetSpellMakingChargeTime(MagicEffect akMagicEffect) native global
   ;
Bool Function IsCloakEffect(MagicEffect akMagicEffect) native global
   ;
Bool Function IsDamageEffect(MagicEffect akMagicEffect) native global
   ;
Bool Function IsDetectLifeEffect(MagicEffect akMagicEffect) native global
   ;
Bool Function IsDetrimentalEffect(MagicEffect akMagicEffect) native global
   ;
Bool Function IsDispelEffect(MagicEffect akMagicEffect) native global
   ;
Bool Function IsDualValueModifierEffect(MagicEffect akMagicEffect) native global
   ;
Bool Function IsEffectHiddenInUI(MagicEffect akMagicEffect) native global
   ;
Bool Function IsFXPersistsOnEffect(MagicEffect akMagicEffect) native global
   ;
Bool Function IsGoryVisualsEffect(MagicEffect akMagicEffect) native global
   ;
Bool Function IsHostileEffect(MagicEffect akMagicEffect) native global
   ;
Bool Function IsImmunityEffect(MagicEffect akMagicEffect) native global
   ;
Bool Function IsInvisibilityEffect(MagicEffect akMagicEffect) native global
   ;
Bool Function IsJetpackEffect(MagicEffect akMagicEffect) native global
   ;
Bool Function IsNightEyeEffect(MagicEffect akMagicEffect) native global
   ;
Bool Function IsNoAreaEffect(MagicEffect akMagicEffect) native global
   ;
Bool Function IsNoDeathDispelEffect(MagicEffect akMagicEffect) native global
   ;
Bool Function IsNoDurationEffect(MagicEffect akMagicEffect) native global
   ;
Bool Function IsNoHitEffect(MagicEffect akMagicEffect) native global
   ;
Bool Function IsNoHitEventEffect(MagicEffect akMagicEffect) native global
   ;
Bool Function IsNoMagnitudeEffect(MagicEffect akMagicEffect) native global
   ;
Bool Function IsNoRecastEffect(MagicEffect akMagicEffect) native global
   ;
Bool Function IsPainlessEffect(MagicEffect akMagicEffect) native global
   ;
Bool Function IsParalyzeEffect(MagicEffect akMagicEffect) native global
   ;
Bool Function IsPeakValueEffect(MagicEffect akMagicEffect) native global
   ;
Bool Function IsPowerAffectsDuration(MagicEffect akMagicEffect) native global
   ;
Bool Function IsPowerAffectsMagnitude(MagicEffect akMagicEffect) native global
   ;
Bool Function IsRecoverEffect(MagicEffect akMagicEffect) native global
   ;
Bool Function IsScriptEffect(MagicEffect akMagicEffect) native global
   ;
Bool Function IsSlowTimeEffect(MagicEffect akMagicEffect) native global
   ;
Bool Function IsStaggerEffect(MagicEffect akMagicEffect) native global
   ;
Bool Function IsStimpakEffect(MagicEffect akMagicEffect) native global
   ;
Bool Function IsValueModifierEffect(MagicEffect akMagicEffect) native global





   ; ##### Message #####
   ;
String Function GetMessageSWFFile(Message akMessage) native global
   ;
String Function GetMessageShortTitle(Message akMessage) native global





   ; ##### MovableStatic #####
   ;
Sound Function GetLoopingSound(MovableStatic akMovableStatic) native global





   ; ##### MusicType #####
   ;
Float Function GetMusicTypeFadeDuration(MusicType akMusicType) native global
   ;
Int Function GetMusicTypePriority(MusicType akMusicType) native global
   ;
   ; # updates akMusicType ( as if the Player changed location )
Function UpdateMusicType(MusicType akMusicType) native global





   ; ##### ObjectReference #####
   ;
   ; # practically triggers FootIK
Function ClampToGround(ObjectReference akReference) native global
   ;
   ; # purges the inventory of this reference ( use with care )
Function DestroyInventoryList(ObjectReference akReference) native global
   ;
   ; # returns the Collision Boundary of this reference
Float Function GetActorHeightOrRefBound(ObjectReference akReference) native global
Float Function GetActorWidthOrRefDiameter(ObjectReference akReference) native global
   ;
   ; # returns the aerial distance between akRef1 and akRef2
   ; # basically, it is GetDistance() without the interior-exterior caused infinite distance
   ; # ( note that the returned value highly depend on the cell's world coordinates if the references are not in the same space, i.e. GardenOfEden3.IsInSameSpace(akRef1, akRef2) == false )
Float Function GetAerialDistance(ObjectReference akRef1,  ObjectReference akRef2) native global
   ;
   ; # returns the name of this reference
   ; # it attempts to return DisplayName first; if the ref doesn't DisplayName, then it returns the name of the reference's base form
   ; # ( note: it works with Static Colls and other "unusual" references )
String Function GetReferenceName(ObjectReference akReference) native global
   ;
   ; # returns true if this reference has Enable Parent
Bool Function HasEnableParent(ObjectReference akReference) native global
   ;
   ; # returns true if this reference has any/all of the specified Keywords
Bool Function HasKeywordInArray(ObjectReference akReference, Keyword[] akKeywords, bool MustHaveAll = false) native global
   ;
   ; # initializes the reference's Havok physics
Function InitHavok(ObjectReference akReference) native global
   ;
   ; # returns true if this reference is an Ash Pile
Bool Function IsAshPile(ObjectReference akReference) native global
   ;
   ; # returns true if acivating this reference by the player would be a crime ( i.e. Activate text is red on the HUD )
Bool Function IsCrimeToActivate(ObjectReference akReference) native global
   ;
   ; # returns true if this reference is an Enable Parent of any other reference
Bool Function IsEnableParent(ObjectReference akReference) native global
   ;
   ; # returns true if this reference can float
   ; # ( see Race >> General Data >> Floats )
Bool Function IsFloating(ObjectReference akReference) native global
   ;
   ; # returns true if this reference is in water
Bool Function IsInWater(ObjectReference akReference) native global
   ;
   ; # returns true if akReference is within the Build Zone of the Workshop location where akSourceRef can be found,
   ; # ( note: akSourceRef can be any reference in the Build Zone, not just the Workshop Workbench )
Bool Function IsRefWithinBuildableArea(ObjectReference akSourceRef, ObjectReference akReference) native global
   ;
   ; # returns true if this reference is talking
Bool Function IsTalking(ObjectReference akReference) native global
   ;
   ; # returns true if this reference is a Workshop Workbench
Bool Function IsWorkshop(ObjectReference akReference) native global
   ;
   ; # marks akReference for "forced" deletion and forces the game code to ignore any reference deletion delay such as persistence
   ; # ( note: the remaining "nullptr" element is cleaared of RefCollAliases but not from Papyrus arrays; use for debug only )
Function MarkForForcedDeletion(ObjectReference akReference) native global
   ;
   ; # pauses this reference's current dialogue
Function PauseCurrentDialogue(ObjectReference akReference) native global
   ;
   ; # unequips worn items
   ; # ( note: items don't get removed from the inventory)
Function RemoveAllObjectsWorn(ObjectReference akReference) native global
   ;
   ; # resets this reference's inventory
Function ResetInventory(ObjectReference akReference, bool abDoLeveledOnly) native global
   ;
   ; # resumes this reference's current dialogue
Function ResumeCurrentDialogue(ObjectReference akReference) native global
   ;
   ; # sets the Console reference to this reference
Function SetCurrentConsoleRef(ObjectReference akReference) native global
   ;
   ; # changes the Key that opens this reference
   ; # ( notes: akKey cannot be None; the reference must have Lock data set up in the editor )
Function SetKey(ObjectReference akReference, Key akKey) native global
   ;
   ; # sorts an array of references based on their names
   ; # abExactMatch; if True, then asName = "Piper" only returns Piper (RefID: 2F1F)
   ; # if False, then sName = "Piper" would also return "Piper's Terminal" too
ObjectReference[] Function SortRefsByName(ObjectReference[] akReferences, String asName, bool abExactMatch = true, bool abReversedMode = false) native global
   ;
   ; # stops this reference's current dialogue
Function StopCurrentDialogue(ObjectReference akReference, bool abForceStop) native global
   ;
   ; # updates the light of this reference
   ; # ( light is evaluated based on hardcoded timers and is used by the Detection formula )
Function UpdateReferenceLight(ObjectReference akReference, float Delta) native global





   ; ##### Outfit #####
   ;
   ; # returns the Forms of akOutfit as an array
Form[] Function GetOutfitForms(Outfit akOutfit) native global





   ; ##### Package #####
   ;
   ; # returns how many actors have this package as their current package
Int Function GetPackageActorCount(Package akPackage) native global
   ;
   ; # returns the CombatStyle of this AI package
CombatStyle Function GetPackageCombatStyle(Package akPackage) native global
   ;
Idle Function GetPackageEventDataOnBeginIdle(Package akPackage) native global
   ;
Idle Function GetPackageEventDataOnChangeIdle(Package akPackage) native global
   ;
Idle Function GetPackageEventDataOnEndIdle(Package akPackage) native global
   ;
Int Function GetPackageScheduleDataDate(Package akPackage) native global
   ;
Int Function GetPackageScheduleDataDayOfWeek(Package akPackage) native global	
   ;
   ; # returns the Duration of this package; measuresd in in game minutes like 240 = 4 ingame hours. -1 = "Any"
Int Function GetPackageScheduleDataDuration(Package akPackage) native global
   ;
Int Function GetPackageScheduleDataHour(Package akPackage) native global
   ;
Int Function GetPackageScheduleDataMin(Package akPackage) native global
   ;
Int Function GetPackageScheduleDataMonth(Package akPackage) native global
   ;
   ; # returns true if akMobileActor is at their package target
   ; # ( abOtherRadius is an optional custom distance for this function )
Bool Function IsPackageActorAtTargetRef(Package akPackage, Actor akMobileActor, int abOtherRadius = 0) native global





   ; ##### Perk #####
   ;
Sound Function GetPerkSound(Perk akPerk) native global





   ; ##### Projectile #####
   ;
Sound Function GetActiveSoundLoop(Projectile akProjectile) native global
   ;
Sound Function GetCountdownSound(Projectile akProjectile) native global
   ;
Sound Function GetDeactivateSound(Projectile akProjectile) native global
   ;
TextureSet Function GetDecalTextureSet(Projectile akProjectile) native global
   ;
Explosion Function GetExplosion(Projectile akProjectile) native global
   ;
Light Function GetMuzzleFlashLight(Projectile akProjectile) native global
   ;
Light Function GetProjectileLight(Projectile akProjectile) native global
   ;
Projectile Function GetVATSProjectile(Projectile akProjectile) native global
   ;
Weapon Function GetWeaponSource(Projectile akProjectile) native global





   ; ##### Quest #####
   ;
   ; # returns true if this quest has ever been run / running
Bool Function GetQuestAlreadyRun(Quest akQuest) native global
   ;
   ; # returns the Quest Completion XP global ( see Quest >> Quest Data tab )
GlobalVariable Function GetQuestCompleteXPGlobal(Quest akQuest) native global
   ;
   ; # returns the Current Stage of this quest ( same as the Console equivalent )
Int Function GetQuestCurrentStage(Quest akQuest) native global
   ;
   ; # returns the Event ID ( Quest Data dropdown menu ) of this quest
   ; # ScriptEvent = 5. No event= -1.
Int Function GetQuestEventID(Quest akQuest) native global
   ;
   ; # returns the Priority of this quest
Int Function GetQuestPriority(Quest akQuest) native global
   ;
   ; # returns the SWF file ( full path )
String Function GetQuestSWFFile(Quest akQuest) native global
   ;
   ; # returns this quest's scenes in a Scene[]
Scene[] Function GetQuestScenes(Quest akQuest) native global
   ;
   ; # returns how many ObjectReferences are "aliased" by this quest's Quest Aliases
   ; # ( works with both RefAliases and RefCollAliases )
   ; # ( note that LocationAliases cannot point to object references )
Int Function GetQuestTotalRefsAliased(Quest akQuest) native global
   ;
   ; # returns the QuestType of this quest
   ; # None = 0. MainQuest = 1. BoS = 2. Institute = 3. Minutemen = 4.  Railroad = 5. Misc = 6. SideQuest = 7.
Int Function GetQuestType(Quest akQuest) native global				
   ;
   ; # returns all references held by this quest's Quest Aliases ( RefAliases + RefColls )
   ; # ( if aiAliasID >= 0, the function only returns refs held by the alias with the speficied ID )
ObjectReference[] Function GetRefsAliased(Quest akQuest , int aiAliasID = -1) native global





   ; ##### Race #####
   ;
   ; # returns Race >> General Data >> Size
   ; # Small = 1. Medium = 2. Large = 3. ExtraLarge = 4.
Int Function GetRaceSizeType(Race akRace) native global





   ; ##### Scene #####
   ;
   ; # returns the Template Scene of this scene
   ; # ( only works if akScene has been previously played )
Scene Function GetSceneTemplate(Scene akScene) native global
   ;
   ; # returns the if the phase with the given aiPhaseIndex is running
Bool Function IsScenePhaseRunning(Scene akScene, Int aiPhaseIndex) native global





   ; ##### SoundCategory #####
   ;
SoundCategory Function GetParentSoundCategory(SoundCategory akSoundCategory) native global
   ;
SoundCategory Function GetSliderSoundCategory(SoundCategory akSoundCategory) native global





   ; ##### Static #####
   ;
Float Function GetStaticLeafAmplitude(Static akStatic) native global

Float Function GetStaticLeafFrequency(Static akStatic) native global





   ; ##### TalkingActivator #####
   ;
VoiceType Function GetTalkingActivatorVoiceType(TalkingActivator akTalkActivator) native global





   ; ##### TopicInfo #####
   ;
GlobalVariable Function GetTopicInfoResetGlobal(TopicInfo akTopicInfo) native global





   ; ##### Utility #####
   ;
   ; # capitalizes the first character in asSource
String Function CapitalizeStr(String asSource) native global
   ;
   ; # removes certain characters from asSource
   ; # ( aiFrom: the position of the character to be removed )
   ; # ( aiTo: how many characters to be removed in total; -1 means "use full length of asSource" )
String Function EraseStr(String asSource, int aiFrom = 0, int aiTo = -1) native global
   ;
   ; # extracts the digits from the end of the string; for example, asSource = "012String345" would return "345"
String Function ExtractLastDigits(String asSource) native global
   ;
   ; # extracts the double quoted text in asSource, starting from the end of the string;
   ; # for example, asSource = "It returns return the \"double quoted part\" of a string." would return "double quoted part"
String Function ExtractLastQuotedText(String asSource) native global
   ;
   ; # returns the value ( bool, float, int, string ) of asSettingName as string;
   ; # asSettingName = the ini setting from Fallout4.ini, or Fallout4Prefs.ini or Fallout4Custom.ini.
   ; # Use it like ( asSettingName = "bShowCompass:Interface" ). Note: it's case-insensitive.
   ; # Returns the value as string due to error-check: if it would return for example a bool and
   ; # one mistypes asSettingName, it would return False as if the actual value was False.
   ; # If there's no ini setting with the given asSettingName, it returns "" ( empty string ).
   ; # The function returns the value as it is in the ini ( note: boolean is either "1" or "0" ) so it can be casted to its respective type
String Function GetINISetting(String asSettingName) native global
   ;
   ; # converts an int to hex; for example, 425977 would be 67ff9, or 0x67ff9 if addZeroXPrefix is set
String Function IntToHex(Int sourceInt, bool addZeroXPrefix = false) native global
   ;
   ; # replaces a string in another string; asFrom = what to be replaced in asSource; asTo = what to replace it with
String Function ReplaceStr(String asSource, String asFrom, String asTo) native global
   ;
   ; # finds findString in sourceString and returns the occurrence count
Int Function StrFind(String sourceString, String findString, int aiStartAt = 0, bool abCaseSensitive = false) native global
   ;
   ; # returns the length of sourceString
Int Function StrLength(String sourceString) native global
   ;
   ; # substring function; aiLength = -1 means no length limit
String Function SubStr(String sourceString, int aiStartAt = 0, int aiLength = -1) native global
   ;
   ; # lowers all characters in asSource ( e.g., "Hello World!" ==> "hello world!" )
String Function ToLowerStr(String asSource) native global
   ;
   ; # capitalizes all characters in asSource ( e.g., "Hello World!" ==> "HELLO WORLD!" )
String Function ToUpperStr(String asSource) native global





   ; ##### Version #####
   ;
   ; # returns the release version of Garden of Eden (e.g., v8.2 is 82)
Int Function GetVersionRelease() native global




