ScriptName GardenOfEden2 Native Hidden

; #### This file is part of the mod "Garden of Eden Papyrus Script Extender" (F4SE plugin) by LarannKiar ####





   ; ##### Activator #####
   ;
Function SetActivatorActivateSound(Activator akActivator, Sound akSound) native global
   ;
Function SetActivatorLoopSound(Activator akActivator, Sound akSound) native global
   ;
Function SetTalkingActivatorVoiceType(TalkingActivator akTalkingActivator, VoiceType akVoiceType) native global
   ;
Function SetWaterType(Activator akActivator, WaterType akWaterType) native global





   ; ##### Actor #####
   ;
   ; # GetActiveMagicEffect functions:
   ;     They work like this: Piper equips the Press Cap --> the Press Cap has an ObjectEffect "EnchClothingIntelligence" [192196] -->
   ;                                     Piper receives a MagicEffect "abFortifyIntelligence [4C938]" --> the "SourceEffect" ( function below returns this ) is
   ;                                     the Object Effect "EnchClothingIntelligence" [192196].
   ;                                     Note: SourceEffect can be Spell, Object Effect or Potion.
   ;
   ;     They return arrays: because the same akAppliedEffect on the same akActor could add multiple ActiveMagicEffects to akActor,
   ;                                             for example if Piper is equipped with two items that both have the Object Effect "EnchClothingIntelligence".
   ;                                             Or, for example if Piper wears a 1) Lab Coat and 2) a Press Cap --> in this case she
   ;                                             would have two ActiveMagicEffects added by the same MagicEffect:
   ;                                             1) Lab Coat has "EnchClothingIntelligence2" [2483D3] that adds her the MagicEffect "AbFortifyIntelligence" with a Magnitude of 2
   ;                                             2) Press Cap has "EnchClothingIntelligence" [192196] that adds her the MagicEffect "AbFortifyIntelligence" with a Magnitude of 1
   ;    So, use the function below to get the SourceEffect then one of the Float[] functions to get further information about akActor's ActiveMagicEffect added by the source effect.
   ;
Float[] Function GetActiveMagicEffectElapsedTimes(Actor akActor, MagicEffect akAppliedEffect) native global
Float[] Function GetActiveMagicEffectMagnitudes(Actor akActor, MagicEffect akAppliedEffect) native global
Float[] Function GetActiveMagicEffectRemainingDurations(Actor akActor, MagicEffect akAppliedEffect) native global
Form[] Function GetActiveMagicEffectSourceEffects(Actor akActor, MagicEffect akAppliedEffect) native global
   ;
   ; # adds the given perk to these actors ( native code checks HasPerk() check so no need to call HasPerk() in Papyrus; returns the number of actors it added the perk to )
Int Function AddPerkToAll(Actor[] akActors, Perk akPerk) native global
   ;
   ; # evaluates the AI Package of these actors; returns the number of actors it evaluates the packages of
Int Function EvaluatePackageForAll(Actor[] akActors, bool abResetAI = false) native global
   ;
   ; # forces this actor to stop their current Idle Animation
Bool Function ForceTransitionToIdle(Actor akActor, bool abUpdate3D = false, float afDelta = 0.2) native global
   ;
   ; # returns all currently processed actors by the native code ( optional flag to filter the array: HighProcessLevel )
Actor[] Function GetAllActors(bool abHighProcessLevelOnly = false) native global
   ;
   ; # returns the Anim Archetype keyword of this actor
Keyword Function GetAnimArchetypeKeyword(Actor akActor) native global
   ;
   ; # returns the Anim Face Archetype keyword of this actor
Keyword Function GetAnimFaceArchetypeKeyword(Actor akActor) native global
   ;
   ; # return the member count of this actor's combat group
   ; # use these if you only need the combat group member count and not the actors themselves as even though all functions are native, it is still faster than GetCombatGroupMembers().Length )
Int Function GetCombatGroupMemberCount(Actor akActor) native global
   ;
   ; # returns all members ( "combat allies" ) of the actor's combat group
Actor[] Function GetCombatGroupMembers(Actor akActor, bool abExcludeSelf = false) native global
   ;
   ; # return the target count of this actor's combat group
   ; # use these if you only need the combat group target count and not the actors themselves as even though all functions are native, it is still faster than GetCombatGroupTargets().Length )
Int Function GetCombatGroupTargetCount(Actor akActor) native global
   ;
   ; # returns all targets of the actor's combat group
Actor[] Function GetCombatGroupTargets(Actor akActor) native global
   ;
   ; # returns CommandType ( see Actor.psc for the aiCommandType values )
Int Function GetCommandTypePerforming(Actor akActor) native global
   ;
   ; # returns this actor's "threat level" based on the vanilla combat calculation ( higher weapon damage output and less powerful combat target ==> higher threat level )
Float Function GetCurrentCombatThreatLevel(Actor akActor) native global
   ;
   ; # returns the accuracy of this actor's equipped weapon
Float Function GetEquippedWeaponAccuracy(Actor akActor) native global
   ;
   ; # returns the ballistic damage of this actor's equipped weapon
Float Function GetEquippedWeaponDamage(Actor akActor) native global
   ;
   ; # returns the range of this actor's equipped weapon
Float Function GetEquippedWeaponRange(Actor akActor) native global
   ;
   ; # returns the rate of fire of this actor's equipped weapon
Float Function GetEquippedWeaponRateOfFire(Actor akActor) native global
   ;
   ; # returns all actors that are member of this faction
Actor[] Function GetFactionMembers(Faction akFaction) native global
   ;
   ; # returns the Factions this actor is member of
Faction[] Function GetFactions(Actor akActor) native global
   ;
   ; # returns the angle ( rotation ) of this actor's head; actually it works like GetAngleZ() but for the actor's head and not body
   ; # ( set bRelative to True to return GetHeadAngle() - akActor.GetAngleZ() )
   ; # If bRelative is set and GetHeadAngle() returns:
   ;     positive, then akActor is looking at right
   ;     zero, then akActor's looking exactly forward
   ;     negative, then akActor is looking at the left
Float Function GetHeadAngle(Actor akActor, bool bRelative = false) native global
   ;
   ; # returns how many items this actor has in their inventory with the given keyword
Int Function GetKeywordItemCount(ObjectReference akReference, Keyword akKeyword) native global
   ;
   ; # returns this actor's Knock State enum
Float Function GetKnockStateEnum(Actor akActor) native global
   ;
   ; # calculates the Perk Modifier on this actor based on their equipped Weapon ( e.g. 2.0 if they have Gunslinger with Rank 5 and currently have a pistol equipped )
Float Function GetModWeaponAttackDamagePerkMultiplier(Actor akActor) native global
   ;
   ; # returns the Perks of this actor
Perk[] Function GetPerks(Actor akActor) native global
   ;
   ; # returns the Actors that are curently visible on the screen ( i.e. "fully rendered" )
Actor[] Function GetRenderedActors() native global
   ;
   ; # returns the Weapon Animation Type of this actor's equipped weapon ( enumerated list )
Float Function GetWeaponAnimType(Actor akActor) native global
   ;
   ; # removes the given perk from these actors ( native code checks HasPerk() check so no need to call HasPerk() in Papyrus; returns the number of actors it removed the perk from )
Int Function RemovePerkFromAll(Actor[] akActors, Perk akPerk) native global
   ;
   ; # returns how many equipped armors this actor has in their inventory with the given keyword
Int Function WornApparelHasKeywordCount(Actor akActor, Keyword akKeyword) native global





   ; ##### ActorBase #####
   ;
Float Function GetMaxHeight(ActorBase akActorBase) native global
   ;
Float Function GetMinHeight(ActorBase akActorBase) native global
   ;
Function SetBaseDisposition(ActorBase akActorBase, int aiBaseDisposition) native global
   ;
Function SetCalcLevelMax(ActorBase akActorBase, int aiCalcLevelMax) native global
   ;
Function SetCalcLevelMin(ActorBase akActorBase, int aiCalcLevelMin) native global
   ;
Function SetFarAwaySkin(ActorBase akActorBase, Armor akFarAwaySkin) native global
   ;
Function SetForcedLocRefType(ActorBase akActorBase, LocationRefType akLocRefType) native global
   ;
Function SetGiftFilter(ActorBase akActorBase, FormList akGiftFilter) native global
   ;
Function SetMaxHeight(ActorBase akActorBase, float fValue) native global
   ;
Function SetMinHeight(ActorBase akActorBase, float fValue) native global
   ;
Function SetPowerArmorFurniture(ActorBase akActorBase, Furniture akPowerArmorFurniture) native global
   ;
Function SetXPValueOffset(ActorBase akActorBase, int aiXPValueOffset) native global





   ; ##### Alias #####
   ;
   ; # returns the AliasID ( "alias index" ) of this Alias
Int Function GetAliasID(Alias akAlias) native global
   ;
Bool Function SetAliasAllowDead(Quest akQuest, int aiAliasID, bool bSet) native global
   ;
Bool Function SetAliasAllowDisabled(Quest akQuest, int aiAliasID, bool bSet) native global
   ;
Bool Function SetAliasAllowReuse(Quest akQuest, int aiAliasID, bool bSet) native global
   ;
Bool Function SetAliasAllowsCleared(Quest akQuest, int aiAliasID, bool bSet) native global
   ;
Bool Function SetAliasAllowsDestroyed(Quest akQuest, int aiAliasID, bool bSet) native global
   ;
Bool Function SetAliasAllowsReserved(Quest akQuest, int aiAliasID, bool bSet) native global
   ;
Bool Function SetAliasClearsNameOnRemove(Quest akQuest, int aiAliasID, bool bSet) native global
   ;
Bool Function SetAliasEssential(Quest akQuest, int aiAliasID, bool bSet) native global
   ;
Bool Function SetAliasFindLoadedOnly(Quest akQuest, int aiAliasID, bool bSet) native global
   ;
Bool Function SetAliasFindPlayerClosest(Quest akQuest, int aiAliasID, bool bSet) native global
   ;
Bool Function SetAliasForcedFromAlias(Quest akQuest, int aiAliasID, bool bSet) native global
   ;
Bool Function SetAliasInitiallyDisabled(Quest akQuest, int aiAliasID, bool bSet) native global
   ;
Bool Function SetAliasIsDataAlias(Quest akQuest, int aiAliasID, bool bSet) native global
   ;
Bool Function SetAliasIsTransient(Quest akQuest, int aiAliasID, bool bSet) native global
   ;
String Function SetAliasName(Quest akQuest, int aiAliasID, String asName) native global
   ;
Bool Function SetAliasNoPickpocket(Quest akQuest, int aiAliasID, bool bSet) native global
   ;
Bool Function SetAliasOptional(Quest akQuest, int aiAliasID, bool bSet) native global
   ;
Bool Function SetAliasProtected(Quest akQuest, int aiAliasID, bool bSet) native global
   ;
Bool Function SetAliasQuestObject(Quest akQuest, int aiAliasID, bool bSet) native global
   ;
Bool Function SetAliasReservesRef(Quest akQuest, int aiAliasID, bool bSet) native global
   ;
Bool Function SetAliasSceneOptional(Quest akQuest, int aiAliasID, bool bSet) native global
   ;
Bool Function SetAliasStoresName(Quest akQuest, int aiAliasID, bool bSet) native global
   ;
Bool Function SetAliasUsesExternalLink(Quest akQuest, int aiAliasID, bool bSet) native global
   ;
Bool Function SetAliasUsesStoredName(Quest akQuest, int aiAliasID, bool bSet) native global





   ; ##### Ammo #####
   ;
Float Function GetAmmoDamage(Ammo akAmmo) native global
   ;
Int Function GetAmmoHealth(Ammo akAmmo) native global
   ;
Projectile Function GetAmmoProjectile(Ammo akAmmo) native global
   ;
Bool Function SetAmmoDamage(Ammo akAmmo, Float fValue) native global
   ;
Bool Function SetAmmoHealth(Ammo akAmmo, Int iValue) native global
   ;
Bool Function SetAmmoProjectile(Ammo akAmmo, Projectile akProjectile) native global
   ;
   ; # changes the Short Name of this ammo
String Function SetAmmoShortName(Ammo akAmmo, String asName) native global





   ; ##### Armor #####
   ;
   ; # returns true of these two armor would overlap ( which would cause the already equipped one to get automatically unequipped when equipping the other )
Bool Function DoArmorSlotsOverlap(Armor akArmor1, Armor akArmor2) native global





   ; ##### Bitwise #####
   ;
Int Function BitwiseAnd(Int aiNumber1, Int aiNumber2) native global
   ;
   ; # shifts like "aiNumber1 << aiNumber2"
Int Function BitwiseLeftShift(Int aiNumber1, Int aiNumber2) native global
   ;
Int Function BitwiseNot(Int aiNumber) native global
   ;
Int Function BitwiseOr(Int aiNumber1, Int aiNumber2) native global
   ;
Int Function BitwiseRightShift(Int aiNumber1, Int aiNumber2) native global
   ;
Int Function BitwiseXor(Int aiNumber1, Int aiNumber2) native global
   ;
Int Function SetBit(Int aiNumber, Int aiBit) native global

Int Function UnsetBit(Int aiNumber, Int aiBit) native global





   ; ##### Book #####
   ;
Function SetBookInventoryArt(Book akBook, Static akInventoryArt) native global





   ; ##### CameraShot #####
   ;
Function SetCamShotMaxTime(CameraShot akCameraShot, float afValue) native global
   ;
Function SetCamShotMinTime(CameraShot akCameraShot, float afValue) native global
   ;
Function SetGlobalTimeMult(CameraShot akCameraShot, float afValue) native global
   ;
Function SetLocationSpring(CameraShot akCameraShot, float afValue) native global
   ;
Function SetNearTargetDistance(CameraShot akCameraShot, float afValue) native global
   ;
Function SetPlayerTimeMult(CameraShot akCameraShot, float afValue) native global

Function SetRotationOffsetX(CameraShot akCameraShot, float afValue) native global

Function SetRotationOffsetY(CameraShot akCameraShot, float afValue) native global

Function SetRotationOffsetZ(CameraShot akCameraShot, float afValue) native global

Function SetTargetPercentBetweenActors(CameraShot akCameraShot, float afValue) native global

Function SetTargetSpring(CameraShot akCameraShot, float afValue) native global

Function SetTargetTimeMult(CameraShot akCameraShot, float afValue) native global





   ; ##### Cell #####
   ;
   ; # returns true if the Can Wait Here flag is set on this cell
Bool Function GetCantWaitHere(Cell akCell) native global
   ;
   ; # returns the EncounterZone of this cell
EncounterZone Function GetCellEncounterZone(Cell akCell) native global
   ;
   ; # returns the Location of this cell
Location Function GetCellLocation(Cell akCell) native global
   ;
   ; # sets the Worldspace of this cell
Function SetCellWorldSpace(Cell akCell, WorldSpace akWorldSpace) native global






   ; ##### Conditions #####
   ;
   ; You can run (evaluate) Conditions on ObjectReferences
   ; Return values: -1: error (e.g. akConditionHolder has no Condition). 0: false. 1: true
   ; akConditionHolder: Form that holds the Condition
   ; akActionRef: the "Run on: Subject" reference. Mandatory to specify a reference, however, if you set a specific reference in the editor like "Run on: Player" as well, the Player will be used and not akActionRef (in other words, "Run on: Subject" is adaptive while "Run on: some_fixed_ref" is not).
   ; akTargetRef: the [ TARGET ] reference. Optional. Does anything only if the Condition requires a target (e.g. IsInSameSpace) AND there's no target defined in the editor. Otherwise it is ignored.
   ;                        So,  if you specify akTargetRef in Papyrus:
   ;                                                                                                     --> the console function seen in the Creation Kit as { SubjectRef.IsInSameSpace [ TARGET ] == 1.00 } would work, target will be the reference you set akTargetRef to.
   ;                                                                                                     --> however, { SubjectRef.IsInSameSpace 'Reference: PlayerRef' == 1.00 } would take PlayerRef as target regardless of akTargetRef. It's due to the default target conflict handling:
   ;                                                                                                     -->    IsConditionTrueOn favors the targetRef defined in the editor over the parameter akTargetRef if both are specified.
   ;                                                                                                     -->    This allows you to mix conditions with different targets in a single condition field.
   ;                                                                                                     -->    E.g. if you add the two IsInSameSpace conditions I mentioned above to one single condition field, then you'll be able to check whether SubjectRef is in the same space as both [ TARGET ] (so akTargetRef) AND the player (due to Referece: PlayerRef).
   ; aiConditionIndex: if < 0, then all conditions of the akConditionHolder are processed (so the whole condition field). If >= 0, then only the one at the given aiConditionIndex. Enumeration starts at 0. (For reference, check out 'MinRadiantOwned01Forcegreet'. Its GetStage condition is at 1 while the GetStageDone is at 0).
   ; aiConditionIdentifier1: some forms have multiple condition fields (e.g., Terminals, Scenes). In this case, the Condition field must be identified.
   ; Scenes:
   ;   If akForm is a Scene && aiConditionIdentifier1 >= 0 && iConditionListIdentifier2 == 1 then: Phase.Start Conditions
   ;   If akForm is a Scene && aiConditionIdentifier1 >= 0 && iConditionListIdentifier2 == 2 then: Phase.Completion Conditions
   ; Terminals:
   ;   If akForm is a Terminal && aiConditionIdentifier1 == MenuItem.ID && iConditionListIdentifier2 < 0 then: conditions of the MenuItem with the given Menu ID
   ;   If akForm is a Terminal && aiConditionIdentifier1 == MenuItem.ID && iConditionListIdentifier2 >= BodyText.Index then: conditions of the Body Text (with the given BodyText Index) of the MenuItem (with the given Menu ID)
   ; Quest:
   ;   If akForm is a Quest && aiConditionIdentifier1 == 1 && iConditionListIdentifier2 < 0 then: objective related, under investigation
   ;   If akForm is a Quest && aiConditionIdentifier1 == 2 && iConditionListIdentifier2 < 0 then: Story Manager Conditions
   ;   If akForm is a Quest && aiConditionIdentifier1 == 2 && iConditionListIdentifier2 == AliasID: Match Conditions of the alias with the given Alias ID
   ; IsConditionTrueOn was tested on Aliases and Packages before its initial release (v17.1)
   ; Implemented (supported) form types for akConditionHolder: Package, Magic Effect, Topic Info, Idle, Load Screen, Perk, Camera Shot, Camera Path, Scene (with Phases), ColorForm, Faction, Terminal (Menu Items and Body Texts), Quest (with Aliases), HeadPart
   ; Notes on Factions: it has an optional "Vendor Conditions" tab.
   ; Notes on Quests: its doesn't have to IsRunning() == true. Stopped quest are supprted too.
   ; Examples:
   ; #1 ::  IsConditionTrueOn(RaiderReload [FormID: BDDA6], PlayerRef, None, -1, -1, -1)   -->   True if the Player is not reloading (this form has GetGraphVariableInt 'isReloading' == 0)
   ; #2 ::  IsConditionTrueOn(DogRecoil [FormID: 148C26], PlayerRef, None, -1, -1, -1)   -->   50% chance of returning True (this form has GetRandomPercent == 50)
   ; SortRefsByCondition: returns the references from akActionRefs that the Condition/Conditions of akConditionHolder is true
   ;
Int Function IsConditionTrueOn(Form akConditionHolder, ObjectReference akActionRef, ObjectReference akTargetRef = None, int aiConditionIndex = -1, int aiConditionIdentifier1 = -1, int aiConditionIdentifier2 = -1) native global
   ;
ObjectReference[] Function SortRefsByCondition(Form akConditionHolder, ObjectReference[] akActionRefs, ObjectReference[] akTargetRefs, int aiConditionIndex = -1, int aiConditionIdentifier1 = -1, int aiConditionIdentifier2 = -1) native global
   ;
   ;
   ; Note: the vanilla code short-circuits after the first Condition item that returns false
   ; afOverrideComparisonValues: allows you to specify Comparison Values
   ; afOverrideComparisonCases: allows you to specify Comparison Cases
   ;    Example:
   ;	Float[] overrideComparisonValues = new Float[0]
   ;	overrideComparisonValues.Add(50.0)
   ;
   ;	the first Condition item will be compared to 50.0 instead
   ;	of the one defined in the editor
   ;
   ;
   ; # returns the actual result of the each Condition item's Condition function in a Condition field
Float[] Function GetConditionResults(Form akConditionHolder, ObjectReference akActionRef, ObjectReference akTargetRef = None, int aiConditionIndex = -1, int aiConditionIdentifier1 = -1, int aiConditionIdentifier2 = -1, \
	Float[] afOverrideComparisonValues = None, Int[] afOverrideComparisonCases = None) native global
   ;
   ; # returns each Condition item's Comparison Value (the one defined in the editor)
Float[] Function GetConditionComparisonValues(Form akConditionHolder, ObjectReference akActionRef, ObjectReference akTargetRef = None, int aiConditionIndex = -1, int aiConditionIdentifier1 = -1, int aiConditionIdentifier2 = -1, \
	Float[] afOverrideComparisonValues = None, Int[] afOverrideComparisonCases = None) native global
   ;
   ;
   ; # returns the Comparison Case/Mode
   ;     0 = Equal
   ;     1 = NotEqual
   ;     2 = GreaterThan
   ;     3 = GreaterThanEqual
   ;     4 = LessThan
   ;     5 = LessThanEqual
   ;
   ;
Int[] Function GetConditionComparisonCases(Form akConditionHolder, ObjectReference akActionRef, ObjectReference akTargetRef = None, int aiConditionIndex = -1, int aiConditionIdentifier1 = -1, int aiConditionIdentifier2 = -1, \
	Float[] afOverrideComparisonValues = None, Int[] afOverrideComparisonCases = None) native global
   ;
   ; # returns the result of each Condition Item ( true or false )
Bool[] Function GetConditionComparisonResults(Form akConditionHolder, ObjectReference akActionRef, ObjectReference akTargetRef = None, int aiConditionIndex = -1, int aiConditionIdentifier1 = -1, int aiConditionIdentifier2 = -1, \
	Float[] afOverrideComparisonValues = None, Int[] afOverrideComparisonCases = None) native global





   ; ##### ConstructibleObject #####

   ;
   ; # returns the Recipe Filter keywords of this constructible object
Keyword[] Function GetRecipeFilterKeywords(ConstructibleObject akCOBJ) native global
   ;
   ; # returns true if this constructible object is a Scrap Recipe
Bool Function IsScrapRecipe(ConstructibleObject akCOBJ) native global





   ; ##### Container #####
   ;
Function SetContainOnlyList(Container akContainer, FormList akList) native global
   ;
Function SetContainerCloseSound(Container akContainer, Sound akSound) native global
   ;
Function SetContainerOpenSound(Container akContainer, Sound akSound) native global
   ;
Function SetContainerTakeAllSound(Container akContainer, Sound akSound) native global





   ; ##### Door #####
   ;
Function SetAltCloseText(Door akDoor, String asText) native global
   ;
Function SetAltOpenText(Door akDoor, String asText) native global
   ;
Function SetDoorCloseSound(Door akDoor, Sound akSound) native global
   ;
Function SetDoorLoopSound(Door akDoor, Sound akSound) native global
   ;
Function SetDoorOpenSound(Door akDoor, Sound akSound) native global





   ; ##### EffectShader #####
   ;
Function SetAlphaTestEndTime(EffectShader akEffectShader, float afValue) native global
   ;
Function SetAlphaTestEndValue(EffectShader akEffectShader, float afValue) native global
   ;
Function SetAlphaTestStartTime(EffectShader akEffectShader, float afValue) native global
   ;
Function SetAlphaTestStartValue(EffectShader akEffectShader, float afValue) native global
   ;
Function SetEdgeAlphaFadeInTime(EffectShader akEffectShader, float afValue) native global
   ;
Function SetEdgeAlphaFadeOutTime(EffectShader akEffectShader, float afValue) native global
   ;
Function SetEdgeAlphaFullPercent(EffectShader akEffectShader, float afValue) native global
   ;
Function SetEdgeAlphaFullTime(EffectShader akEffectShader, float afValue) native global
   ;
   ; # PersistentPercent means Alpha Ratio
Function SetEdgeAlphaPersistentPercent(EffectShader akEffectShader, float afValue) native global
   ;
Function SetEdgeAlphaPulseAmplitude(EffectShader akEffectShader, float afValue) native global
   ;
Function SetEdgeAlphaPulseFrequency(EffectShader akEffectShader, float afValue) native global
   ;
   ; # ExponentValue means Fall Off
Function SetEdgeExponentValue(EffectShader akEffectShader, float afValue) native global
   ;
Function SetFillAlphaFadeInTime(EffectShader akEffectShader, float afValue) native global
   ;
Function SetFillAlphaFadeOutTime(EffectShader akEffectShader, float afValue) native global
   ;
Function SetFillAlphaFullPercent(EffectShader akEffectShader, float afValue) native global
   ;
Function SetFillAlphaFullTime(EffectShader akEffectShader, float afValue) native global
   ;
Function SetFillAlphaPersistentPercent(EffectShader akEffectShader, float afValue) native global
   ;
Function SetFillAlphaPulseAmplitude(EffectShader akEffectShader, float afValue) native global
   ;
Function SetFillAlphaPulseFrequency(EffectShader akEffectShader, float afValue) native global
   ;
Function SetFillTextureUAnimSpeed(EffectShader akEffectShader, float afValue) native global
   ;
Function SetFillTextureUScale(EffectShader akEffectShader, float afValue) native global
   ;
Function SetFillTextureVAnimSpeed(EffectShader akEffectShader, float afValue) native global
   ;
Function SetFillTextureVScale(EffectShader akEffectShader, float afValue) native global





   ; ##### EncounterZone #####
   ;
Function SetDisableCombatBoundary(EncounterZone akEncounterZone, bool bSet) native global
   ;
Function SetEncounterZoneOwner(EncounterZone akEncounterZone, Form akOwner) native global
   ;
Function SetMatchPCBelowMin(EncounterZone akEncounterZone, bool bSet) native global





   ; ##### Explosion #####
   ;
Function SetExplosionDamage(Explosion akExplosion, float afValue) native global
   ;
Function SetExplosionForce(Explosion akExplosion, float afValue) native global
   ;
Function SetExplosionImageSpaceRadius(Explosion akExplosion, float afValue) native global
   ;
Function SetExplosionImpactDataSet(Explosion akExplosion, ImpactDataSet akImpactDataSet) native global
   ;
Function SetExplosionInnerRadius(Explosion akExplosion, float afValue) native global
   ;
Function SetExplosionLight(Explosion akExplosion, Light akLight) native global
   ;
Function SetExplosionOuterRadius(Explosion akExplosion, float afValue) native global
   ;
Function SetExplosionPlacedObjectAutoFadeDelay(Explosion akExplosion, float afValue) native global
   ;
Function SetExplosionProjectileCount(Explosion akExplosion, int aiValue) native global
   ;
Function SetExplosionSound1(Explosion akExplosion, Sound akSound) native global
   ;
Function SetExplosionSound2(Explosion akExplosion, Sound akSound) native global
   ;
Function SetExplosionSpawnedProjectile(Explosion akExplosion, Projectile akProjectile) native global
   ;
Function SetExplosionSpreadDegrees(Explosion akExplosion, float afValue) native global
   ;
Function SetExplosionVerticalOffsetMult(Explosion akExplosion, float afValue) native global





   ; ##### Faction #####
   ;
Function SetFactionBuysNonStolen(Faction akFaction, bool bSet) native global
   ;
Function SetFactionBuysStolen(Faction akFaction, bool bSet) native global
   ;
Function SetFactionCrimeArrest(Faction akFaction, bool bSet) native global
   ;
Function SetFactionCrimeAttackOnSight(Faction akFaction, bool bSet) native global
   ;
Function SetFactionEndHour(Faction akFaction, int aiValue) native global
   ;
Function SetFactionLocationRadius(Faction akFaction, int aiValue) native global
   ;
Function SetFactionMerchantContainer(Faction akFaction, ObjectReference akMerchantContainerRef) native global
   ;
Function SetFactionNotBuySell(Faction akFaction, bool bSet) native global
   ;
Function SetFactionSellBuyList(Faction akFaction, FormList akSellBuyList) native global
   ;
Function SetFactionStartHour(Faction akFaction, int aiValue) native global





   ; ##### Flora #####
   ;
   ; # returns the Produce Form of this flora
Form Function GetProduceForm(Flora akFlora) native global
   ;
   ; # sets the Produce Form of this flora
Bool Function SetProduceForm(Flora akFlora, Form akNewProduceForm) native global





   ; ##### Form #####
   ;
   ; # finds ActorBase forms by their names
ActorBase[] Function GetActorBasesByFullName(String asFullName) native global
   ;
   ; # returns all forms with the given FormTypes
   ; # ( if bAllowReferences is set, the function also accepts FormTypes "REFR" and "ACHR" which is an expensive function call )
Form[] Function GetAllFormsByType(String asFormType, String asLastOverridePluginFileName = "", bool bAllowReferences = False) native global
   ;
   ; # returns the ChangeFlag of this form as string
String Function GetChangeFlagsAsHex(Form akForm) native global
   ;
   ; # returns the ChangeFlag of this form as integer
Int Function GetChangeFlagsAsInt(Form akForm) native global
   ;
   ; # finds a form by their EditorID
Form Function GetFormByEditorID(String asEditorID) native global
   ;
   ; # returns the EditorID of this form; the game keeps EditorIDs in the memory of Cell (interior-only), Quest, Keyword, Global, Voice Type, Idle, Image Space Modifier, Music Type forms
String Function GetFormEditorID(Form akForm) native global
   ;
   ; # returns the FormFlag of this form as a hexadecimal string
String Function GetFormFlagsAsHex(Form akForm) native global
   ;
   ; # returns the FormFlag of this form as integer
Int Function GetFormFlagsAsInt(Form akForm) native global
   ;
   ; # finds FormList forms by their names
FormList[] Function GetFormListsByFullName(String asFullName) native global
   ;
   ; # returns the FormType of this form; like "ACHR", "FURN", "STAT", "NPC_"
String Function GetFormTypeAsString(Form akForm) native global
   ;
   ; # finds HeadPart forms by their names
HeadPart[] Function GetHeadPartsByFullName(String asFullName) native global
   ;
   ; # returns true if the ChangeFlag with the given value is set; ChangeFlag is a uint16_t data flag, a special type of flag designed to be set/unsets by the native code at runtime; 0x1 ( in hex ) is for example the Temporary [T] flag
Bool Function GetIsChangeFlagSet(Form akForm, Int aiChangeFlag) native global
   ;
   ; # returns true if the FormFlag with the given value is set; FormFlag is a uint32_t data flag; 0x400 ( in hex ) is for example the Persistence [EP] or [PP] flag
Bool Function GetIsFormFlagSet(Form akForm, Int aiFormFlag) native global
   ;
   ; # finds Keyword forms by their names
Keyword[] Function GetKeywordsByFullName(String asFullName) native global
   ;
   ; # returns the name of the plugin that actually determines this form's form data; if this form's record is overwritten, then this plugin is the conflict winner; if not overwritten, then this plugin is the one where this form is defined in
String Function GetLastOverridePluginFile(Form akForm) native global
   ;
   ; # returns how many forms in akForm1 can be found in akForm2
Int Function GetMatchingElementCount(Form[] akForm1, Form[] akForm2) native global
   ;
   ; # finds Quest forms by their names
Quest[] Function GetQuestsByFullName(String asFullName) native global
   ;
   ; # returns the "recipes" of this form; so the Constructible Objects that this form is set as a "Created Object"; it also works with any Constructible Object whose Created Object is a FormList containing this form
ConstructibleObject[] Function GetRecipes(Form akForm) native global
   ;
   ; # returns true if the this form is None ( existing unattached Papyrus Object to a nullptr form could be caused by mod removal )
Bool Function IsNullptrForm(Form akForm = None) native global
   ;
   ; # returns the name of the source plugin ( the plugin in which this form is defined in )
String Function LookupPluginNameByForm(Form akForm) native global
   ;
   ; # sets/unsets a ChangeFlag on this form
Bool Function SetChangeFlag(Form akForm, Bool abSet, Int aiChangeFlag) native global
   ;
   ; # sets/unsets a FormFlag on this form
Bool Function SetFormFlag(Form akForm, Bool abSet, Int aiFormFlag) native global
   ;
   ; # sorts akSourceForms by akTargetForms
   ; 	 abReversedMode:
   ; 		false = returns only those forms found in akSourceForms which can be found in akTargetForms too
   ; 		true = return only those forms found in akSourceForms which cannot be found in akTargetForms
Form[] Function SortFormsByForms(Form[] akSourceForms, Form[] akTargetForms, bool abReversedMode = false) native global
   ;
   ; # sorts akSourceForms by their source plugins, e.g. "Something.esp"
Form[] Function SortFormsBySourcePlugins(Form[] akSourceForms, String[] akSourcePlugins, bool abReversedMode = false) native global





   ; ##### FormList #####
   ;
   ; # adds the forms from this array to the target form list
Bool Function AddFormsToFormList(FormList akTargetFormList, Form[] akForms) native global
   ;
   ; # returns the name of this form list ( vanilla F4SE GetName() doesn't return that because formlist are treated differently than most Base Form names )
String Function GetFormListFullName(FormList akFormList) native global
   ;
   ; # returns the RefIDs of the references found in the form list
Int[] Function GetFormListRefIDs(FormList akList) native global
   ;
   ; # returns the references found in the form list ( see ReturnFormListAsArray for Base Forms in GardenOfEden.psc )
ObjectReference[] Function GetFormListReferences(FormList akList) native global
   ;
   ; # adds the forms from this array of forms lists to the target form list; optionally includes script added ( AddForm() ) forms
Bool Function MergeFormLists(FormList akTargetFormList, FormList[] akFormLists, bool abAddScriptAdded = true) native global





   ; ##### Furniture #####
   ;
   ; # sets the Associated Form of this furniture
Bool Function SetAssociatedForm(Furniture akFurniture, Form akForm) native global
   ;
   ; # assigns/changes the Furniture Marker keyword of this furniture at the given Furniture Marker index
Bool Function SetFurnitureMarkerKeyword(Furniture akFurniture, int aiMarkerIndex, Keyword akKeyword) native global





   ; ##### Game #####
   ;
   ; # adds a line to the Console history
Bool Function AddToConsoleHistory(String asText) native global
   ;
   ; # returns true if there are hostiles nearby; the game actually uses this function to determine whether the Player can fast travel
Bool Function AreHostileActorsNear() native global
   ;
   ; # aligns the cursor to center in a Menu
Function CenterMenuCursor() native global
   ;
   ; # clears the Console history
Bool Function ClearConsoleHistory() native global
   ;
   ;
   ; # creates a MessageBox; the callback function must have one Int parameter
   ;  Callback:
   ;     Function HandleMessageBoxCallback(Int aiButtonIndex) global
   ;     	Debug.MessageBox("HandleMessageBoxCallback: aiButtonIndex [" + aiButtonIndex + "].")
   ;     EndFunction
   ;
Bool Function CreateMessageBox(String asHeader, String asBody, String asCallbackScriptName, String asCallbackFunctionName, String asButton0, String asButton1 = "", String asButton2 = "", String asButton3 = "") native global
   ;
   ; # calls this Console Command ( optionally sets a reference as Console selected ref before the command is called )
Bool Function ExecuteConsoleCommand(String asCommand, ObjectReference akSelectRef = None) native global
   ;
   ; # returns all actors detected by this actor
   ; # ( DetectedBy with bMustHaveLOS = true if called on PlayerRef is pretty similar to GetRenderedActors )
   ; # ( DetectedBy if called on PlayerRef requests the game code to perform an AI detection check ( which is basically a derived value from audio, sound and visual detection ) )
Actor[] Function GetActorsDetectedBy(Actor akActor, bool bMustHaveLOS = false) native global
   ;
   ; # returns all actors detecting this actor
Actor[] Function GetActorsDetecting(Actor akActor, bool bMustHaveLOS = false) native global
   ;
   ; # returns all actors that are members of the given factions
Actor[] Function GetActorsInFactions(Faction[] akFactions, ObjectReference akOrigoRef, float afAerialDistance = 10000.0, bool bMustHaveAll = false) native global
   ;
   ; # returns all actors with the given perks
Actor[] Function GetActorsWithPerks(Perk[] akPerks, ObjectReference akOrigoRef, float afAerialDistance = 10000.0, bool bMustHaveAll = false) native global
   ;
   ; # returns all actors with the given spells
Actor[] Function GetActorsWithSpells(Spell[] akSpells, ObjectReference akOrigoRef, float afAerialDistance = 10000.0, bool bMustHaveAll = false) native global
   ;
   ; # returns the current zoom offset of the third person camera ( 0.0 - 1.0 )
Float Function GetCameraCurrentZoomOffset() native global
   ;
   ; # returns the direction ( Euler angles, -180 - 180 ) of the camera
Float[] Function GetCameraDirection() native global
   ;
   ; # returns the heading of the camera
Float Function GetCameraHeading() native global
   ;
   ; # returns the position ( X, Y, Z global coordinates ) of the camera
Float[] Function GetCameraPosition() native global
   ;
   ; # returns the target zoom offset of the third person camera ( 0.0 - 1.0 )
Float Function GetCameraTargetZoomOffset() native global
   ;
   ; # returns the Console history ( i.e. the Console log )
String Function GetConsoleHistory() native global
   ;
   ; # returns the refs selectable in the Console ( by scrolling the mouse wheel for example )
ObjectReference[] Function GetConsoleSelectableRefs() native global
   ;
   ; # returns the "CrosshairMode"
   ;    1 = Idle
   ;    2 = Melee
   ;    4 = WeaponDrawn
   ;    5 = Aiming
   ;    6 = Scope
   ;    7 = CommandMode
   ;    8 = ActivateMode (note: equivalent to GetInActivateMode = true)
Int Function GetCrosshairMode() native global
   ;
   ; # returns the index of the selected console reference
Int Function GetCurrentConsoleRefIndex() native global
   ;
   ; # returns the player's Detection State: 0 - 3 (Hidden - Danger)
Int Function GetDetectionState() native global
   ;
   ; # return true if there's someone/something in the crosshair within Activate distance
Bool Function GetInActivateMode() native global
   ;
   ; # returns true if the Crosshair "is in Crime" (i.e. Red colored)
Bool Function GetIsCrosshairModeCrime() native global
   ;
   ; # returns true if the Player can pick the lock (not terminal) of the specified lock level
   ;    0 = Novice
   ;    1 = Advanced
   ;    2 = Expert
   ;    3 = Master
   ;    4 = Requires Key
   ;    5 = Inaccessible
Int Function GetIsLockPickable(int aiLockLevelEnum) native global
   ;
   ; # returns ContainerMenu >> target ContainerRef
ObjectReference Function GetMenuTargetContainerRef() native global
   ;
   ; # returns BarterMenu >> vendor Actor
Actor Function GetMenuTargetVendorActor() native global
   ;
   ; # returns BarterMenu >> vendor Actor's VendorChestRef
ObjectReference Function GetMenuTargetVendorChestRef() native global
   ;
   ; # returns the VATS target's actual HP percent
Float Function GetVATSTargetHealthPercent() native global
   ;
   ; # returns how many Health Points the VATS target would lose if the player would hit the target in VATS ( range: 0-100; -1 means error )
Float Function GetVATSTargetPrecalculatedRemainingHealthPercent() native global
   ;
   ; # returns true if HUD notifications are suppressed ( see SuppressHUDMessages() )
Bool Function IsHUDMessagingSuppressed() native global
   ;
   ; # returns true if the May 2024 ("Next-Gen") update is not installed
Bool Function IsPreNGUpdate() native global
   ;
   ; # hides the grenade trajectory shader, if rendered
Function RemoveGrenadeTrajectory() native global
   ;
   ; # changes the 3rd zoom ( aiZoom range is 0 - 1000 where vanilla is 0 - 14 )
Bool Function SetCameraTargetZoomOffset(int aiZoom) native global
   ;
   ; # sets the Console history to the specified text ( returns error if asText exceeds 8192 characters due to vanilla buffer limit )
Bool Function SetConsoleHistory(String asText) native global
   ;
   ; # sets the player's CharGenRace
Function SetPlayerCharGenRace(Race akRace) native global
   ;
   ; # sets the player's Facial Complexity Texture
Function SetPlayerFacialComplexityTexture(TextureSet akTextureSet) native global
   ;
   ; # disable/enable HUD notifications
Function SuppressHUDMessages(bool abSuppress) native global
   ;
   ; # returns true if the Player is using a gamepad
Bool Function UsingGamepad() native global





   ; ##### Hazard #####
   ;
Function SetHazardFullEffectRadius(Hazard akHazard, float afValue) native global
   ;
Function SetHazardImageSpaceRadius(Hazard akHazard, float afValue) native global
   ;
Function SetHazardImpactDataSet(Hazard akHazard, ImpactDataSet akImpactDataSet) native global
   ;
Function SetHazardLifetime(Hazard akHazard, float afValue) native global
   ;
Function SetHazardLight(Hazard akHazard, Light akLight) native global
   ;
Function SetHazardRadius(Hazard akHazard, float afValue) native global
   ;
Function SetHazardSound(Hazard akHazard, Sound akSound) native global
   ;
Function SetHazardTaperCurve(Hazard akHazard, float afValue) native global
   ;
Function SetHazardTaperWeight(Hazard akHazard, float afValue) native global
   ;
Function SetHazardTargetInterval(Hazard akHazard, float afValue) native global





   ; ##### Holotape #####
   ;
Function SetProgramFile(Holotape akHolotape, String asName) native global





   ; ##### Idle #####
   ;
Function SetAnimEventName(Idle akIdle, String akName) native global
   ;
Function SetAnimFileName(Idle akIdle, String akName) native global
   ;
Function SetBehaviorGraphName(Idle akIdle, String akName) native global





   ; ##### IdleMarker #####
   ;
Function SetAnimArchType(IdleMarker akIdleMarker, Keyword akAnimArchetypeKeyword) native global
   ;
Function SetFlavorAnim(IdleMarker akIdleMarker, Keyword akFlavorAnimKeyword) native global





   ; ##### INI Writer & Reader #####
   ;
   ; Ini files created with WriteIni are in Fallout 4/Data/F4SE
   ;
Bool Function DoesIniExist(string sFileName) native global
   ;
String Function ReadIni(string sFileName, string sSection, string sKey) native global
   ;
Bool Function WriteIni(string sFileName, string sSection, string sKey, string sValue) native global





   ; ##### Inventory #####

   ;
   ; # attaches an ObjectMod to the Nth item
   ;	 abRemoveInvalidMods:
   ;		default setting; auto-removes any OMODs which are incompatible with akObjectMod
   ;	 abApplyDataInstantly: if it's True, then:
   ;		OMOD data is reevaluated instantly (i.e., the inventory owner reference's S.P.E.C.I.A.L. stat instantly increases upon applying a Legendary mod)
   ;		the item receives a new ItemIndex
   ;		the item gets removed then readded (and unequipped it was equipped)
   ;	 abApplyDataInstantly: if it's False, then:
   ;		OMOD stats change the next time the item is dropped from the inventory
   ;	 Returns:
   ;		-2 if the item already had (AttachMod) / did not have (RemoveMod) the specified akObjectMod
   ;		-1: another error (e.g., no item at the specified aiItemIndex)
   ;		0: could not change OMOD data (shouldn't happen)
   ;		1: successfully changed OMOD data
   ;
Int Function AttachModToNthItem(ObjectReference akReference, int aiItemIndex, ObjectMod akObjectMod, int aiAttachIndex = 0, int aiRank = 0, bool abRemoveInvalidMods = true, bool abApplyDataInstantly = true) native global
   ;
   ; # returns the indexes of the inventory items that have the specified ObjectMods
Int[] Function GetItemIndexesByMods(ObjectReference akReference, ObjectMod[] akMods, bool bMustHaveAll) native global
   ;
   ; # returns true if the Nth item is a Quest Item ( -1 if error and 0 if not a Quest Item )
Int Function GetNthItemIsQuestItem(ObjectReference akReference, int aiItemIndex) native global
   ;
   ; # returns all ObjectMods attached to the Nth item; optionally excludes ModCollections
ObjectMod[] Function GetNthItemMods(ObjectReference akReference, int aiItemIndex, bool bExcludeModColls = false) native global
   ;
   ; # returns the [PP] forms of the Nth item
String[] Function GetNthItemPersistentPromoters(ObjectReference akReference, int aiItemIndex, bool addZeroXPrefix = false) native global
   ;
   ; # returns the RefID of the Nth item ( note: only persistent and editor-placed references added to an inventory keep their RefID as these references, after picking them up, don't get actually removed )
String Function GetNthItemRefID(ObjectReference akReference, int aiItemIndex, bool addZeroXPrefix = false) native global
   ;
   ; # returns the Quest the Nth item is a Quest Item of
Quest Function GetNthQuestItemOwnerQuest(ObjectReference akReference, int aiItemIndex) native global
   ;
   ; # returns the indexes of all Quest Items found in this reference's inventory
Int[] Function GetQuestItemIndexes(ObjectReference akReference) native global
   ;
   ; # removes an ObjectMod from the Nth item ( see AttachModToNthItem() for details )
Int Function RemoveModFromNthItem(ObjectReference akReference, int aiItemIndex, ObjectMod akObjectMod, int aiAttachIndex = 0, bool abApplyDataInstantly = true) native global
   ;
   ; # renames the Nth item; the new name won't be removed when the item gets removed from the inventory; empty asName removes the DisplayName of the item and resets the default ( i.e. Base Form derived ) one
Bool Function SetNthItemName(ObjectReference akReference, int aiItemIndex, String asName) native global





   ; ##### ImageSpaceModifier #####
   ;
Function SetUseTargetForDepthOfField(ImageSpaceModifier akImageSpaceModifier, bool bSet) native global
   ;
Function SetUseTargetForRadialBlur(ImageSpaceModifier akImageSpaceModifier, bool bSet) native global





   ; ##### LeveledList #####
   ;
   ; # returns the form at the given index in this Leveled List ( i.e. FormList GetAt() equivalent )
Form Function GetLeveledListFormByIndex(Form akLeveledList, Int aiIndex) native global
   ;
   ; # returns the index of the given form in this Leveled List ( i.e. FormList Find() equivalent )
Int Function GetLeveledListFormIndex(Form akLeveledList, Form akForm) native global
   ;
   ; # returns the forms in this Leveled List ( which can be LeveledCharacter, Leveled Spell and Leveled Item )
Form[] Function GetLeveledListForms(Form akLeveledList) native global
   ;
   ; # returns the size of this Leveled List ( i.e. FormList GetSize() equivalent )
Int Function GetLeveledListSize(Form akLeveledList) native global
   ;
   ; # returns true of the given form is in this Leveled List ( i.e. FormList HasForm() equivalent )
Bool Function HasLeveledListForm(Form akLeveledList, Form akForm) native global





   ; ##### Light #####
   ;
   ; # RGB in decimal
Int Function GetLightColor(Light akLight) native global
   ;
Function SetAttentuationConstant(Light akLight, float afValue) native global
   ;
Function SetAttentuationExponent(Light akLight, float afValue) native global
   ;
Function SetFlickerIntensityAmplitude(Light akLight, float afValue) native global
   ;
Function SetFlickerMovementAmplitude(Light akLight, float afValue) native global
   ;
Function SetFlickerPeriod(Light akLight, float afValue) native global
   ;
Function SetGodraysNearClipDistance(Light akLight, float afValue) native global
   ;
Function SetLightColor(Light akLight, int aiRed, int aiGreen, int aiBlue) native global
   ;
Function SetLightFOV(Light akLight, float afValue) native global
   ;
Function SetLightFallOffExponent(Light akLight, float afValue) native global
   ;
Function SetLightNearDistance(Light akLight, float afValue) native global
   ;
Function SetLightRadius(Light akLight, int aiValue) native global
   ;
Function SetNearClipDistance(Light akLight, float afValue) native global





   ; ##### LoadScreen #####
   ;
String Function GetLoadScreenText(Form akLoadScreen) native global
   ;
Bool Function SetLoadScreenText(Form akLoadScreen, String asText) native global





   ; ##### Location #####
   ;
Function SetActorFadeMult(Location akLocation, float afValue) native global
   ;
Function SetMusicType(Location akLocation, MusicType akMusicType) native global
   ;
Function SetWorldLocRadius(Location akLocation, float afValue) native global





   ; ##### MagicEffect #####
   ;
Function SetAssociatedItem(MagicEffect akMagicEffect, Form akForm) native global
   ;
Function SetEffectVisualsEffectShader(MagicEffect akMagicEffect, EffectShader akEffectShader) native global
   ;
Function SetEffectVisualsExplosion(MagicEffect akMagicEffect, Explosion akExplosion) native global
   ;
Function SetEffectVisualsProjectile(MagicEffect akMagicEffect, Projectile akProjectile) native global
   ;
Function SetEquipAbility(MagicEffect akMagicEffect, Spell akSpell) native global
   ;
Function SetPerkToApply(MagicEffect akMagicEffect, Perk akPerk) native global
   ;
Function SetResistValue(MagicEffect akMagicEffect, ActorValue akActorValue) native global
   ;
Function SetScriptEffectAIDataDelayTime(MagicEffect akMagicEffect, float afValue) native global
   ;
Function SetScriptEffectAIDataScore(MagicEffect akMagicEffect, float afValue) native global
   ;
Function SetSpellMakingArea(MagicEffect akMagicEffect, int aiValue) native global
   ;
Function SetSpellMakingChargeTime(MagicEffect akMagicEffect, float afValue) native global





   ; ##### Message #####
   ;
String Function GetMessageText(Message akMessage) native global
   ;
Function SetMessageSWFFile(Message akMessage, String asName) native global
   ;
Function SetMessageShortTitle(Message akMessage, String asName) native global





   ; ##### MiscItem #####
   ;
   ; # returns the ObjectMods of this Loose Mod; while one Loose Mod is typically assigned to only one ObjectMod, the engine actually allows more
ObjectMod[] Function GetObjectMods(MiscObject akLooseMod) native global





   ; ##### MusicType #####
   ;
Function SetMusicTypeFadeDuration(MusicType akMusicType, float afValue) native global
   ;
Function SetMusicTypePriority(MusicType akMusicType, int aiValue) native global





   ; ##### ObjectMod #####
   ;
   ; # returns the Loose Mod ( OMOD >> LNAM - Loose Mod ) of this object mod
MiscObject Function GetLooseMod(ObjectMod akObjectMod) native global





   ; ##### ObjectReference #####
   ;
   ; # clears the ActorCause of this reference
   ; # ( note: if akRef is a thrown grenade, it wouldn't deal damage as it has no owner )
Bool Function ClearActorCause(ObjectReference akRef) native global
   ;
   ; # deletes this reference but keeps certain ( such as script instance data ) in the save game ("partial cleanup")
   ; # should only be used for debugging or testing
Function DeleteNoCleanup(ObjectReference akReference) native global
   ;
   ; # returns the ActorCause of this reference
   ; # ( not all refs have ActorCause; spawned projectile references have for example; note: if akRef is a grenade that was just thrown, it'd return the actor that thrown it )
Actor Function GetActorCause(ObjectReference akRef) native global
   ;
   ; # returns the quests that keep this reference in a Quest Alias
Quest[] Function GetAliasHolderQuests(ObjectReference akReference) native global
   ;
   ; # returns the aliases that hold this reference
Alias[] Function GetAliases(ObjectReference akReference) native global
   ;
   ; # returns the node index of this reference's closest node to the specified position
Int Function GetClosestNodeToParentRelativePosition(ObjectReference akReference, Float[] afPosition) native global
Int Function GetClosestNodeToPosition(ObjectReference akReference, Float[] afPosition) native global
   ;
   ; # returns the node index of this reference's closest node to another reference ( can be the same reference )
Int Function GetClosestNodeToReference(ObjectReference akReference1, ObjectReference akReference2) native global
   ;
   ; # returns the Workshop Workbench reference of the BuildZone where akOrigoRef can be found; if there are more workshopRefs, then the closest one
   ; # if akOrigoRef = None, the function would take the PlayerRef as origo; negative afAerialDistance values mean skip distance check
ObjectReference Function GetCurrentWorkshopRef(ObjectReference akOrigoRef = None, float afAerialDistance = -1.0) native global
   ;
   ; # returns the EnableState parent of this reference
ObjectReference Function GetEnableParent(ObjectReference akReference) native global
   ;
   ; # returns the Keywords of this reference
Keyword[] Function GetKeywords(ObjectReference akReference) native global
   ;
   ; # returns the most recent reference in the crosshair which was/is within Activate distance
ObjectReference Function GetLastActivateTargetRef() native global
   ;
   ; # returns the Map Marker reference of this location ( finds it through Location data LocRefType MapMarker )
ObjectReference Function GetLocationMapMarker(Location akLocation) native global
   ;
   ; # returns the 3D model's name of this reference
String Function GetModelName(ObjectReference akReference) native global
   ;
   ; # returns how many actual NiNodes this reference's 3D has
Int Function GetModelNodeCount(ObjectReference akReference) native global
   ;
   ; # returns the actually attached NiNodes to this reference's 3D
String[] Function GetModelNodes(ObjectReference akReference) native global
   ;
   ; # returns how many actual parent nodes this reference's 3D has
Int Function GetModelParentNodeCount(ObjectReference akReference) native global
   ;
   ; # returns the parent nodes of this reference's 3D
String[] Function GetModelParentNodes(ObjectReference akReference) native global
   ;
   ; # returns the scale of this reference's model ( technically the root node's scale )
Float Function GetModelScale(ObjectReference akReference) native global
   ;
   ; # returns the distance between two nodes of the same reference
Float Function GetNthNodeDistanceFromNode(ObjectReference akReference, Int aiNodeIndex1, Int aiNodeIndex2) native global
   ;
   ; # returns the distance between the Nth node and the specified position
Float Function GetNthNodeDistanceFromParentRelativePosition(ObjectReference akReference, Int aiNodeIndex, Float[] afPosition) native global
Float Function GetNthNodeDistanceFromPosition(ObjectReference akReference, Int aiNodeIndex, Float[] afPosition) native global
   ;
   ; # returns the distance between the Nth nodes of two references ( can be the same reference )
Float Function GetNthNodeDistanceFromReference(ObjectReference akReference1, Int aiNodeIndex1, ObjectReference akReference2, Int aiNodeIndex2) native global
   ;
   ; # returns the Nth node's name
String Function GetNthNodeName(ObjectReference akReference, Int aiNodeIndex) native global
   ;
   ; # returns the distance between two nodes of the same reference
Float Function GetNthNodeParentRelativeDistanceFromNode(ObjectReference akReference, Int aiNodeIndex1, Int aiNodeIndex2) native global
   ;
   ; # returns the parent ( root ) relative position of this reference ( note: relative position can be seen in NifSkope )
Float[] Function GetNthNodeParentRelativePosition(ObjectReference akReference, Int aiNodeIndex) native global
   ;
   ; # returns the position of this reference's Nth node
Float[] Function GetNthNodePosition(ObjectReference akReference, Int aiNodeIndex) native global
   ;
   ; # returns the scale of the Nth node
Float Function GetNthNodeScale(ObjectReference akReference, Int aiNodeIndex) native global
   ;
   ; # returns the position ( X, Y, Z ) of this reference in an array
Float[] Function GetPosition(ObjectReference akReference) native global
   ;
   ; # returns the reference linked to this reference; optionally with a keyword ( note: unloaded non-persistent reference cannot be found with this function )
ObjectReference Function GetRefLinkedToMe(ObjectReference akReference, Keyword akKeyword = None) native global
   ;
   ; # returns the ObjectMods attached to this reference ( only Armors and Weapons can have those ). Optionally excludes ModCollections.
ObjectMod[] Function GetReferenceMods(ObjectReference akReference, bool bExcludeModColls = false) native global
   ;
   ; # returns the Map Marker the Vertibird is currently flying to during a Vertibird travel
ObjectReference Function GetVertibirdTravelRef() native global
   ;
   ; # returns all refs ( "Workshop Objects" ) connected to any PowerGrid of this Workshop Workbench reference
   ; # ( loaded settlements are preferred for reliability )
ObjectReference[] Function GetWorkshopPoweredObjects(ObjectReference akWorkshopRef) native global
   ;
   ; # returns the array of Forms that are "Stored in the Workbench."
Form[] Function GetWorkshopStoredForms(ObjectReference akWorkshopRef) native global
   ;
   ; # returns how many Forms are "Stored in the Workbench."
Int[] Function GetWorkshopStoredFormsCount(ObjectReference akWorkshopRef) native global
   ;
   ; # returns true if this reference's Is Full LOD flag is set
Bool Function IsFullLOD(ObjectReference akReference) native global
   ;
   ; # returns true if this Flora reference is harvested
Bool Function IsHarvested(ObjectReference Ref) native global
   ;
   ; # returns true if this reference is Temporary ( [T] flag in Console )
Bool Function IsTemporaryReference(ObjectReference akReference) native global
   ;
   ; # convenience function that tries to find and if found, remove the PlayerRef from this array
ObjectReference[] Function RemovePlayerFromArray(ObjectReference[] akRefArray) native global
   ;
   ; # sends an animation event to this reference's animation behavior graph, like: SendAnimationEvent(ActorRef, "jumpStart")
Bool Function SendAnimationEvent(ObjectReference akReference, String asEventName) native global
   ;
   ; # Adds/changes the DisplayName on the reference.
   ; # Empty asName will remove any DisplayName the reference may have.
   ; # Note that certain references which are held in a quest alias may already 
   ; # have a DisplayName and quest alias derived DisplayNames have higher priority.
   ; # The function returns true if it completes without
   ; # an error and not if asName == GetDisplayName() so it
   ; # is advised to verify the new display name after calling SetDisplayName().
   ; # Note that for certain type of references ( e.g. several Static forms ) can't be renamed.
Bool Function SetDisplayName(ObjectReference akReference, String asName) native global
   ;
   ; # sets/unsets this reference's Is Full LOD flag
Bool Function SetFullLOD(ObjectReference akReference, bool abSet) native global
   ;
   ; # changes the scale of this reference's model ( the root node technically )
Bool Function SetModelScale(ObjectReference akReference, Float afScale) native global
   ;
   ; # sets/unsets the No AI Acquire flag on this reference ( note: this flag is not stored in save games )
   ; # ( No AI Acquire if checked, it disables the combat behavior "search for better weapon in the area" )
Bool Function SetNoAIAcquire(ObjectReference akReference, bool abSet) native global
   ;
   ; # sets/unsets the No Respawn flag on this reference ( note: this flag is not stored in save games )
Bool Function SetNoRespawn(ObjectReference akReference, bool abSet) native global
   ;
   ; # changes the Nth node's name
Bool Function SetNthNodeName(ObjectReference akReference, Int aiNodeIndex, String asName) native global
   ;
   ; # changes the parent relative position of this reference's Nth node
Bool Function SetNthNodeParentRelativePosition(ObjectReference akReference, Int aiNodeIndex, Float[] afPosition) native global
   ;
   ; # changes the position of this reference's Nth node
Bool Function SetNthNodePosition(ObjectReference akReference, Int aiNodeIndex, Float[] afPosition) native global

   ; # changes the scale of this reference's model ( the root node's scale technically )
Bool Function SetNthNodeScale(ObjectReference akReference, Int aiNodeIndex, Float afScale) native global
   ;
   ; # sets/unsets the Temporary flag on this reference
   ; # ( if an IsCreated() reference is not persistent and is temporary, the game tries to completely remove it ("full cleanup") on the next chance it gets, typically OnUnload )
Bool Function SetTemporaryReference(ObjectReference akReference, bool abTemporary) native global
   ;
   ; # removes deleted ( if abRemoveDeleted = true ) or non deleted references from this array
ObjectReference[] Function SortRefsByDeleted(ObjectReference[] akSourceRefs, bool abRemoveDeleted) native global
   ;
   ; # sorts references by Keywords
ObjectReference[] Function SortRefsByKeywords(ObjectReference[] akSourceRefs, Keyword[] akKeywords, bool bMustHaveAll = false) native global





   ; ##### ObjectReference Finders #####
   ;
   ; asFormTypes:
   ;         does not accept "REFR" or "ACHR"; use the FormType of the reference's BaseObject, e.g. "NPC_" for actor references, "FURN" for furniture references and so on ( see GetFormTypeAsString for FormTypes )
   ; asNames:
   ;         the function internally calls GetReferenceName for the name check
   ; abExactMatch:
   ;         true = to find references with the exact name ("Piper" to find "Piper")
   ;         false = to perform inclusive name search ("Pipe" to find "Piper" and a nearby "Pipe Pistol" for example)
   ; akOrigoRef:
   ;         if None, it'd use the PlayerRef
   ; afAerialDistance:
   ;         similar to GetDistance() but it ignores the exterior/interior caused "infinite distance" (negative value means no distance check)
   ; abReversedMode:
   ;         recommended to use distance check otherwise the functions may return a lot of references
   ; akItem:
   ;         to find references whose inventory contains a form found in the array akItem (at least one or all, see bMustHaveAll)
   ; akObjectsOrKeywords:
   ;         accepts base forms (e.g. NPCClipboardWithPen to find all references with this base), keywords (iteration of this list is completely disjunctive) and FormLists (of BaseForms and Keywords)
   ;
   ;
ObjectReference[] Function FindAllReferencesByArray(Form[] akObjectsOrKeywords, ObjectReference akOrigoRef, float afAerialDistance = 10000.0) native global
;
ObjectReference[] Function FindAllReferencesWithFormType(String[] asFormTypes, ObjectReference akOrigoRef, float afAerialDistance = 10000.0) native global
   ;
ObjectReference[] Function FindAllReferencesWithItem(Form[] akItem, ObjectReference akOrigoRef, float afAerialDistance = 10000.0, bool bMustHaveAll = false) native global
   ;
ObjectReference[] Function FindAllReferencesWithItemKeywords(Keyword[] akKeywords, ObjectReference akOrigoRef, float afAerialDistance = 10000.0, bool bMustHaveAll = false) native global
   ;
ObjectReference[] Function FindAllReferencesWithName(String[] asNames, ObjectReference akOrigoRef, float afAerialDistance = 10000.0, bool abExactMatch = true, bool abReversedMode = false) native global





   ; ##### Outfit #####
   ;
Bool Function AddToOutfitForms(Outfit akOutfit, Form akNewForm) native global
   ;
Bool Function RemoveAllOutfitForms(Outfit akOutfit) native global
   ;
Bool Function RemoveNthOutfitForm(Outfit akOutfit, int aiIndex) native global
   ;
Bool Function RemoveOutfitForm(Outfit akOutfit, Form akFormToRemove) native global





   ; ##### Package #####
   ;
Bool Function SetPackageCombatStyle(Package akPackage, CombatStyle akCombatStyle) native global
   ;
Bool Function SetPackageEventDataOnBeginIdle(Package akPackage, Idle akIdle) native global
   ;
Bool Function SetPackageEventDataOnChangeIdle(Package akPackage, Idle akIdle) native global
   ;
Bool Function SetPackageEventDataOnEndIdle(Package akPackage, Idle akIdle) native global
   ;
Function SetPackageScheduleDataDate(Package akPackage, int aiValue) native global
   ;
Function SetPackageScheduleDataDayOfWeek(Package akPackage, int aiValue) native global
   ;
Function SetPackageScheduleDataDuration(Package akPackage, int aiValue) native global
   ;
Function SetPackageScheduleDataHour(Package akPackage, int aiValue) native global
   ;
Function SetPackageScheduleDataMin(Package akPackage, int aiValue) native global
   ;
Function SetPackageScheduleDataMonth(Package akPackage, int aiValue) native global





   ; ##### Perk #####
   ;
Bool Function SetPerkSound(Perk akPerk, Sound akSound) native global





   ; ##### Persistence #####
   ;
   ; Editing persistence is
   ; not recommended in general;
   ; doing so may only be useful
   ; before deleting the reference itself.
   ; Some functions use HexFormID as input
   ; as it is not possible to reliably check persistence in
   ; a Papyrus function because the vanilla code internally 
   ; sets any reference temporarly persistent as long as they
   ; are in a script variable or in an active Papyrus stack.
   ; So I designed these functions to take HexFormIDs as input.
   ; Persistent Promoter [PP]:
   ;     a Form that keeps akReference persistent
   ;     set by the vanilla code
   ;     (e.g. reference in a quest alias will result in the quest becoming a promoter)
   ; Editor Persistence [EP]:
   ;     "base-level" of persistence
   ;      either defined in the editor (Record flag) or set by the vanilla code
   ; Additional info:
   ;        as per vanilla design, the Console Command "ForcePersistent" causes the reference to became its own promoter.
   ;        From v18.4 the [PP] forms returned by Garden of Eden will include special hardcoded forms ( like 0x28A that the native code calls "PapyrusPersistenceForm" or 0x28B so "InventoryPersistentForm" ).
   ;        Technically the persistence FormFlag is 0x400. Both [EP] and [PP] sets this flag.
   ;
   ;
   ; # forces the game to reevaluate the persistence of this reference; note: it does not add or remove any promoters
Bool Function ForceEvaluatePersistence(String asHexFormID) native global
   ;
   ; # Papyrus equivalent of the Console Command
Bool Function ForcePersistent(ObjectReference akReference, bool abForcePersist) native global
   ;
   ; # returns the HexFormID of the [PP] forms
String[] Function GetPersistentPromoters(ObjectReference akReference, bool addZeroXPrefix = false) native global	
   ;
   ; # returns true if this reference is persistent; if abMustMatch is true, the persistence of akReference must match the [EP] and [PP] arguments
Bool Function IsPersistent(String asHexFormID, bool abEditorPersistent = true, bool abPromotedPersistent = true, bool abMustMatch = false) native global
   ;
   ; # removes all forms from the reference's [PP] data
Bool Function RemoveAllPersistentPromoters(ObjectReference akReference) native global
   ;
   ; # removes one forms from the reference's [PP] data
Bool Function RemovePersistentPromoter(ObjectReference akReference, int aiFormID) native global
   ;
   ; # sets/unsets Editor Persistence on this reference
   ; # ( if bIgnoreHierarchy is set, [EP] gets cleared even if the reference has [PP] ( as the vanilla code may set [EP] automatically is the reference has [PP] ) )
   ; # ( the vanilla code may re-add the [EP] later automatically if it detects [EP] "should be" given to the reference )
Bool Function SetEditorPersistence(String asHexFormID, bool abSetPersistent, bool abIgnoreHierarchy = false) native global





   ; ##### Projectile #####
   ;
   ; returns true if the Pass Through Small Transparent flag is set on this projectile form
Bool Function CanPassThroughSmallTransparent(Projectile akProjectile) native global
   ;
Form Function GetCollisionLayer(Projectile akProjectile) native global
   ;
Function SetActiveSoundLoop(Projectile akProjectile, Sound akSound) native global
   ;
Function SetCollisionLayer(Projectile akProjectile, Form akCollisionLayer) native global
   ;
Function SetCountdownSound(Projectile akProjectile, Sound akSound) native global
   ;
Function SetDeactivateSound(Projectile akProjectile, Sound akSound) native global
   ;
Function SetDecalTextureSet(Projectile akProjectile, TextureSet akTextureSet) native global
   ;
Function SetExplosion(Projectile akProjectile, Explosion akExplosion) native global
   ;
Function SetMuzzleFlashLight(Projectile akProjectile, Light akLight) native global
   ;
Function SetProjectileLight(Projectile akProjectile, Light akLight) native global
   ;
Function SetVATSProjectile(Projectile akProjectile, Projectile akVATSProjectile) native global
   ;
Function SetWeaponSource(Projectile akProjectile, Weapon akWeapon) native global





   ; ##### Quest #####
   ;
   ; # returns the Locations "aliased" by this quest's LocationAliases; note: see GetRefsAliased() in GardenOfEden.psc for aliased references
Location[] Function GetLocationsAliased(Quest akQuest) native global
   ;
   ; # returns true if this quest is flagged as failed
Bool Function IsQuestFailed(Quest akQuest) native global
   ;
   ; # changes the Quest Complete XP global of this quest
Function SetQuestCompleteXPGlobal(Quest akQuest, GlobalVariable akXPGlobal) native global
   ;
   ; # sets/unsets this quest failed
Function SetQuestFailed(Quest akQuest, bool abSetFailed = true) native global
   ;
   ; # changes the Priority of this Quest
Bool Function SetQuestPriority(Quest akQuest, int aiPriority) native global
   ;
   ; # changes the SWF file of this quest
   ; # ( note: only takes effect after reloading a save )
Function SetQuestSWFFile(Quest akQuest, String asSWFFile) native global





   ; ##### Race #####
   ;
Bool Function SetRaceSizeType(Race akRace, int aiRaceType) native global





   ; ##### Scene #####
   ;
   ; # sets a Scene Template for this scene
Function SetSceneTemplate(Scene akScene, Scene akSceneTemplate) native global





   ; ##### SoundCategory #####
   ;
Function SetParentSoundCategory(SoundCategory akSoundCategory, SoundCategory akPerentSoundCategory) native global
   ;
Function SetSliderSoundCategory(SoundCategory akSoundCategory, SoundCategory akSliderSoundCategory) native global





   ; ##### Static #####
   ;
Form[] Function GetStaticCollectionForms(Form akStatColl) native global
   ;
Function SetLoopingSound(MovableStatic akMovableStatic, Sound akSound) native global
   ;
Function SetStaticLeafAmplitude(Static akStatic, float afValue) native global
   ;
Function SetStaticLeafFrequency(Static akStatic, float afValue) native global





   ; ##### Terminal #####
   ;
   ;
   ; Create/Remove/Edit Terminal Menu Items at runtime
   ; Changes are not stored in save games. Cleared on game exit.
   ; They work on both the Pip-Boy and Terminal interfaces.
   ;   aiMenuItemType=1 (Submenu)
   ;   aiMenuItemType=2 (DisplayText)
   ;   aiMenuItemType=3 (Submenu + Return Top Level)
   ;   aiMenuItemType=4 (Submenu + Force Redraw)
   ;   aiMenuItemID and aiMenuItemIndex: enumerations start at 1 (just like the CK)
   ;   abPermitOverlap=True (then SetMenuItemID() is allowed to set the same ID that another MenuItem in the specified Terminal has)
   ; LogNthMenuItemData (used for development; dumps all MenuItem data to the log file Documents\My Games\Fallout4\F4SE\GardenOfEdenPapyrusScriptExtender.log).
   ; Functions whose parameters contain ( int aiMenuItemID = 0, int aiMenuItemIndex = 0 ), these parameters are optional: one of them must be specified to get the MenuItem
   ;
   ;
Bool Function CreateTerminalMenuItem(Terminal akTerminal, int aiMenuItemID, int aiMenuItemType, int aiMenuItemIndex = 0, String asItemText = "", String asResponseText = "",  String asDisplayText = "", Terminal akSubmenu = None) native global
   ;
String Function GetHeaderText(Terminal akTerminal) native global
   ;
Int Function GetMenuItemIDByIndex(Terminal akTerminal, int aiMenuItemIndex) native global
   ;
Int Function GetMenuItemIndexByID(Terminal akTerminal, int aiMenuItemID) native global
   ;
String Function GetNthBodyText(Terminal akTerminal, int aiBodyTextIndex) native global
   ;
String Function GetNthMenuItemDisplayText(Terminal akTerminal, int aiMenuItemID) native global
   ;
String Function GetNthMenuItemItemText(Terminal akTerminal, int aiMenuItemID) native global
   ;
String Function GetNthMenuItemResponseText(Terminal akTerminal, int aiMenuItemID) native global
   ;
Terminal Function GetNthMenuItemSubmenu(Terminal akTerminal, int aiMenuItemID) native global
   ;
Int Function GetNthMenuItemType(Terminal akTerminal, int aiMenuItemID) native global
   ;
Int Function GetTerminalBodyTextCount(Terminal akTerminal) native global
   ;
Int Function GetTerminalMenuItemCount(Terminal akTerminal) native global
   ;
String Function GetWelcomeText(Terminal akTerminal) native global
   ;
String Function LogNthMenuItemData(Terminal akTerminal, int aiMenuItemID = 0, int aiMenuItemIndex = 0) native global
   ;
Bool Function RemoveNthMenuItem(Terminal akTerminal, int aiMenuItemID) native global
   ;
Bool Function SetHeaderText(Terminal akTerminal, String asText) native global
   ;
Bool Function SetMenuItemID(Terminal akTerminal, int aiNewMenuItemID, int aiMenuItemID = 0, int aiMenuItemIndex = 0, bool abPermitOverlap = false) native global
   ;
Bool Function SetMenuItemIndex(Terminal akTerminal, int aiNewMenuItemIndex, int aiMenuItemID = 0, int aiMenuItemIndex = 0) native global
   ;
Bool Function SetNthBodyText(Terminal akTerminal, int aiBodyTextIndex, String asText) native global
   ;
Bool Function SetNthMenuItemDisplayText(Terminal akTerminal, int aiMenuItemID, String asText) native global
   ;
Bool Function SetNthMenuItemItemText(Terminal akTerminal, int aiMenuItemID, String asText) native global
   ;
Bool Function SetNthMenuItemResponseText(Terminal akTerminal, int aiMenuItemID, String asText) native global
   ;
Bool Function SetNthMenuItemSubmenu(Terminal akTerminal, int aiMenuItemID, Terminal akSubmenu) native global
   ;
Bool Function SetNthMenuItemType(Terminal akTerminal, int aiMenuItemID, int aiMenuItemType) native global
   ;
Bool Function SetWelcomeText(Terminal akTerminal, String asText) native global





   ; ##### Topic #####
   ;
   ; # returns all Topics of this quest ( e.g. COMPiperHellos [00162C56] )
Topic[] Function GetAllQuestTopics(Quest akQuest) native global
   ;
   ;
   ; Dialogue Types
   ;
   ; [0: PlayerDialogue]
   ; [1: CommandDialogue]
   ; [3: Combat]
   ; [4: Favors]
   ; [5: Detection]
   ; [7: Misc]
   ;
   ;
   ; Dialogue Subtypes
   ;
   ; [DialogueType: 0] [DialogueSubtype: 0] [Name: Custom|CUST]
   ; [DialogueType: 0] [DialogueSubtype: 1] [Name: ForceGreet|PFGT]
   ; [DialogueType: 0] [DialogueSubtype: 2] [Name: Rumors|RUMO]
   ; [DialogueType: 1] [DialogueSubtype: 3] [Name: Custom|FVDL]
   ; [DialogueType: 1] [DialogueSubtype: 4] [Name: Call|INTI]
   ; [DialogueType: 1] [DialogueSubtype: 5] [Name: Follow|FLAT]
   ; [DialogueType: 1] [DialogueSubtype: 6] [Name: Move|BRIB]
   ; [DialogueType: 1] [DialogueSubtype: 7] [Name: Attack|ASKG]
   ; [DialogueType: 1] [DialogueSubtype: 8] [Name: Inspect|GIFF]
   ; [DialogueType: 1] [DialogueSubtype: 9] [Name: Retrieve|ASKF]
   ; [DialogueType: 1] [DialogueSubtype: 10] [Name: Stay|STAY]
   ; [DialogueType: 1] [DialogueSubtype: 11] [Name: Release|RELE]
   ; [DialogueType: 1] [DialogueSubtype: 12] [Name: ShowRelationships|SHRE]
   ; [DialogueType: 1] [DialogueSubtype: 13] [Name: Reject|FRJT]
   ; [DialogueType: 1] [DialogueSubtype: 14] [Name: Heal|HEAL]
   ; [DialogueType: 1] [DialogueSubtype: 15] [Name: Assign|ASSI]
   ; [DialogueType: 1] [DialogueSubtype: 16] [Name: Enter|ENTE]
   ; [DialogueType: 2] [DialogueSubtype: 17] [Name: Custom|SCEN]
   ; [DialogueType: 4] [DialogueSubtype: 18] [Name: Show|SHOW]
   ; [DialogueType: 4] [DialogueSubtype: 19] [Name: Agree|AGRE]
   ; [DialogueType: 4] [DialogueSubtype: 20] [Name: Refuse|REFU]
   ; [DialogueType: 4] [DialogueSubtype: 21] [Name: ExitFavorState|FEXT]
   ; [DialogueType: 4] [DialogueSubtype: 22] [Name: MoralRefusal|MREF]
   ; [DialogueType: 4] [DialogueSubtype: 23] [Name: Trade|TRAD]
   ; [DialogueType: 4] [DialogueSubtype: 24] [Name: PathingRefusal|PRJT]
   ; [DialogueType: 3] [DialogueSubtype: 25] [Name: Attack|ATCK]
   ; [DialogueType: 3] [DialogueSubtype: 26] [Name: PowerAttack|POAT]
   ; [DialogueType: 3] [DialogueSubtype: 27] [Name: Bash|BASH]
   ; [DialogueType: 3] [DialogueSubtype: 28] [Name: Hit|HIT_]
   ; [DialogueType: 3] [DialogueSubtype: 29] [Name: Flee|FLEE]
   ; [DialogueType: 3] [DialogueSubtype: 30] [Name: BleedOut|BLED]
   ; [DialogueType: 3] [DialogueSubtype: 31] [Name: AvoidThreat|AVTH]
   ; [DialogueType: 3] [DialogueSubtype: 32] [Name: Death|DETH]
   ; [DialogueType: 3] [DialogueSubtype: 33] [Name: Block|BLOC]
   ; [DialogueType: 3] [DialogueSubtype: 34] [Name: Taunt|TAUT]
   ; [DialogueType: 3] [DialogueSubtype: 35] [Name: ThrowGrenade|THGR]
   ; [DialogueType: 3] [DialogueSubtype: 36] [Name: AllyKilled|ALKL]
   ; [DialogueType: 3] [DialogueSubtype: 37] [Name: OrderFallback|ORFB]
   ; [DialogueType: 3] [DialogueSubtype: 38] [Name: OrderMoveUp|ORAV]
   ; [DialogueType: 3] [DialogueSubtype: 39] [Name: OrderFlank|ORFL]
   ; [DialogueType: 3] [DialogueSubtype: 40] [Name: OrderTakeCover|ORTC]
   ; [DialogueType: 3] [DialogueSubtype: 41] [Name: Retreat|FLBK]
   ; [DialogueType: 3] [DialogueSubtype: 42] [Name: CoverMe|RQST]
   ; [DialogueType: 3] [DialogueSubtype: 43] [Name: SuppressiveFire|BGST]
   ; [DialogueType: 3] [DialogueSubtype: 44] [Name: CrippledLimb|CRIL]
   ; [DialogueType: 3] [DialogueSubtype: 45] [Name: PairedAttack|PATT]
   ; [DialogueType: 3] [DialogueSubtype: 46] [Name: Steal|STEA]
   ; [DialogueType: 3] [DialogueSubtype: 47] [Name: Yield|YIEL]
   ; [DialogueType: 3] [DialogueSubtype: 48] [Name: AcceptYield|ACYI]
   ; [DialogueType: 3] [DialogueSubtype: 49] [Name: PickpocketCombat|PICC]
   ; [DialogueType: 3] [DialogueSubtype: 50] [Name: Assault|ASSA]
   ; [DialogueType: 3] [DialogueSubtype: 51] [Name: Murder|MURD]
   ; [DialogueType: 3] [DialogueSubtype: 52] [Name: AssaultNC|ASNC]
   ; [DialogueType: 3] [DialogueSubtype: 53] [Name: MurderNC|MUNC]
   ; [DialogueType: 3] [DialogueSubtype: 54] [Name: PickpocketNC|PICN]
   ; [DialogueType: 3] [DialogueSubtype: 55] [Name: StealFromNC|STFN]
   ; [DialogueType: 3] [DialogueSubtype: 56] [Name: TrespassAgainstNC|TRAN]
   ; [DialogueType: 3] [DialogueSubtype: 57] [Name: Trespass|TRES]
   ; [DialogueType: 3] [DialogueSubtype: 58] [Name: UNUSED01|WTCR]
   ; [DialogueType: 3] [DialogueSubtype: 59] [Name: VoicePowerStartShort|VPSS]
   ; [DialogueType: 3] [DialogueSubtype: 60] [Name: VoicePowerStartLong|VPSL]
   ; [DialogueType: 3] [DialogueSubtype: 61] [Name: VoicePowerEndShort|VPES]
   ; [DialogueType: 3] [DialogueSubtype: 62] [Name: VoicePowerEndLong|VPEL]
   ; [DialogueType: 5] [DialogueSubtype: 63] [Name: AlertIdle|ALIL]
   ; [DialogueType: 5] [DialogueSubtype: 64] [Name: LostIdle|LOIL]
   ; [DialogueType: 5] [DialogueSubtype: 65] [Name: NormalToAlert|NOTA]
   ; [DialogueType: 5] [DialogueSubtype: 66] [Name: NormalToCombat|NOTC]
   ; [DialogueType: 5] [DialogueSubtype: 67] [Name: NormalToLost|NOTL]
   ; [DialogueType: 5] [DialogueSubtype: 68] [Name: AlertToNormal|ALTN]
   ; [DialogueType: 5] [DialogueSubtype: 69] [Name: AlertToCombat|ALTC]
   ; [DialogueType: 5] [DialogueSubtype: 70] [Name: CombatToNormal|COTN]
   ; [DialogueType: 5] [DialogueSubtype: 71] [Name: CombatToLost|COLO]
   ; [DialogueType: 5] [DialogueSubtype: 72] [Name: LostToNormal|LOTN]
   ; [DialogueType: 5] [DialogueSubtype: 73] [Name: LostToCombat|LOTC]
   ; [DialogueType: 5] [DialogueSubtype: 74] [Name: DetectFriendDie|DFDA]
   ; [DialogueType: 6] [DialogueSubtype: 75] [Name: ServiceRefusal|SERU]
   ; [DialogueType: 6] [DialogueSubtype: 76] [Name: Repair|REPA]
   ; [DialogueType: 6] [DialogueSubtype: 77] [Name: Travel|TRAV]
   ; [DialogueType: 6] [DialogueSubtype: 78] [Name: Training|TRAI]
   ; [DialogueType: 6] [DialogueSubtype: 79] [Name: BarterExit|BAEX]
   ; [DialogueType: 6] [DialogueSubtype: 80] [Name: RepairExit|REEX]
   ; [DialogueType: 6] [DialogueSubtype: 81] [Name: Recharge|RECH]
   ; [DialogueType: 6] [DialogueSubtype: 82] [Name: RechargeExit|RCEX]
   ; [DialogueType: 6] [DialogueSubtype: 83] [Name: TrainingExit|TREX]
   ; [DialogueType: 7] [DialogueSubtype: 84] [Name: ObserveCombat|OBCO]
   ; [DialogueType: 7] [DialogueSubtype: 85] [Name: NoticeCorpse|NOTI]
   ; [DialogueType: 7] [DialogueSubtype: 86] [Name: TimeToGo|TITG]
   ; [DialogueType: 7] [DialogueSubtype: 87] [Name: Goodbye|GBYE]
   ; [DialogueType: 7] [DialogueSubtype: 88] [Name: Hello|HELO]
   ; [DialogueType: 7] [DialogueSubtype: 89] [Name: SwingMeleeWeapon|SWMW]
   ; [DialogueType: 7] [DialogueSubtype: 90] [Name: ShootBow|FIWE]
   ; [DialogueType: 7] [DialogueSubtype: 91] [Name: ZKeyObject|ZKEY]
   ; [DialogueType: 7] [DialogueSubtype: 92] [Name: Jump|JUMP]
   ; [DialogueType: 7] [DialogueSubtype: 93] [Name: KnockOverObject|KNOO]
   ; [DialogueType: 7] [DialogueSubtype: 94] [Name: DestroyObject|DEOB]
   ; [DialogueType: 7] [DialogueSubtype: 95] [Name: StandonFurniture|STOF]
   ; [DialogueType: 7] [DialogueSubtype: 96] [Name: LockedObject|LOOB]
   ; [DialogueType: 7] [DialogueSubtype: 97] [Name: PickpocketTopic|PICT]
   ; [DialogueType: 7] [DialogueSubtype: 98] [Name: PursueIdleTopic|PURS]
   ; [DialogueType: 7] [DialogueSubtype: 99] [Name: SharedInfo|IDAT]
   ; [DialogueType: 7] [DialogueSubtype: 100] [Name: SceneChoice|SCCH]
   ; [DialogueType: 7] [DialogueSubtype: 101] [Name: PlayerCastProjectileSpell|PCPS]
   ; [DialogueType: 7] [DialogueSubtype: 102] [Name: PlayerCastSelfSpell|PCSS]
   ; [DialogueType: 7] [DialogueSubtype: 103] [Name: PlayerShout|PCSH]
   ; [DialogueType: 7] [DialogueSubtype: 104] [Name: Idle|IDLE]
   ; [DialogueType: 7] [DialogueSubtype: 105] [Name: EnterSprintBreath|BREA]
   ; [DialogueType: 7] [DialogueSubtype: 106] [Name: EnterBowZoomBreath|ENBZ]
   ; [DialogueType: 7] [DialogueSubtype: 107] [Name: ExitBowZoomBreath|EXBZ]
   ; [DialogueType: 7] [DialogueSubtype: 108] [Name: ActorCollidewithActor|ACAC]
   ; [DialogueType: 7] [DialogueSubtype: 109] [Name: PlayerinIronSights|PIRN]
   ; [DialogueType: 7] [DialogueSubtype: 110] [Name: OutofBreath|OUTB]
   ; [DialogueType: 7] [DialogueSubtype: 111] [Name: CombatGrunt|GRNT]
   ; [DialogueType: 7] [DialogueSubtype: 112] [Name: LeaveWaterBreath|LWBS]
   ; [DialogueType: 7] [DialogueSubtype: 113] [Name: ImpatientPostitive|IMPT]
   ; [DialogueType: 7] [DialogueSubtype: 114] [Name: ImpatientNegative|IMNG]
   ; [DialogueType: 7] [DialogueSubtype: 115] [Name: ImpatientNeutral|IMNU]
   ; [DialogueType: 7] [DialogueSubtype: 116] [Name: ImpatientQuestion|IMQU]
   ; [DialogueType: 7] [DialogueSubtype: 117] [Name: WaitingForPlayerInput|WFPI]
   ; [DialogueType: 7] [DialogueSubtype: 118] [Name: Greeting|GREE]
   ; [DialogueType: 7] [DialogueSubtype: 119] [Name: PlayerActivateDoor|PADR]
   ; [DialogueType: 7] [DialogueSubtype: 120] [Name: PlayerActivateTerminals|PATR]
   ; [DialogueType: 7] [DialogueSubtype: 121] [Name: PlayerActivateFurniture|PAFU]
   ; [DialogueType: 7] [DialogueSubtype: 122] [Name: PlayerActivateActivators|PAAC]
   ; [DialogueType: 7] [DialogueSubtype: 123] [Name: PlayerActivateContainer|PACO]
   ; [DialogueType: 7] [DialogueSubtype: 124] [Name: PlayerAquireFeaturedItem|PAFI]
   ;
   ; # returns the Topic/Topics with the given subtype
Topic[] Function GetQuestTopicsBySubtype(Quest akQuest, int aiSubtype) native global





   ; ##### TopicInfo #####
   ;
Function SetTopicInfoResetGlobal(TopicInfo akTopicInfo, GlobalVariable akTopicInfoResetGlobal) native global





   ; ##### UI #####
   ;
   ; # cancels the trade if there are items selected to trade
Bool Function ClearBarterMenuTradingData() native global
   ;
   ; # completes the trade if there are items selected to trade
Bool Function CompleteBarterMenuTrade() native global
   ;
   ;
   ; aiPriorityDepth determines the hierarchy between Menus.
   ; When a Menu is opened, the native game code constructs a MenuInstance based on hardcoded data;
   ; this hardcoded data contains their priority too.
   ; MenuInstances are added to a "Menu Stack".
   ; A MenuInstance lives as long as they're open. Upon closing, the vanilla code destructs the instance.
   ; SetMenuPriorityDepth() edits the priority of a specified MenuInstance.
   ; Due to the vanilla auto-destruction, effects applied by any of the functions below are in effect only while UI.IsMenuOpen(asMenuName) == True.
   ; So, Menus opened later won't be affected.
   ; Why priority necessary: because there are cases when multiple MenuInstances are on the Menu Stack simultaneously (e.g., PipboyMenu + CursorMenu)
   ; What priority determines: 1) which MenuInstance is rendered "on top"; 2) which menu receives keyboard+mouse or controller input.
   ; Different Menus react differently.. could be a few trial and errors to get the desired results (or it might not even be possible with certain Menus)..
   ; Priority example: Console has almost the highest priority (see below), consequently: players can always write text in the console regardless of what menu is beneath it and it's always rendered "above" all lower priority Menus.
   ; When modifying the priority of a MenuInstance, make sure to test the modified MenuInstance with all other Menus which could be possibly opened while it lives (typically PauseMenu (opened by Esc) and MessageBoxMenu).
   ;
   ;  aiPriorityDepth native values:
   ;  0=undefined
   ;  1=3DUnderHUD
   ;  2=Book
   ;  3=Scope
   ;  4=SWFLoader
   ;  5=HUD
   ;  6=Standard
   ;  7=Standard3DModel
   ;  8=PipBoy
   ;  9=Terminal
   ;  10=GameMessage
   ;  11=PauseMenu
   ;  12=LoadingFader
   ;  13=Loading3DModel
   ;  14=LoadingMenu
   ;  15=Message
   ;  16=ButtonBarMenu
   ;  17=ButtonBarSuppressingMenu
   ;  18=Debug
   ;  19=Console
   ;  20=Cursor
   ;
   ;
   ; # returns this menu's Depth Priority
Int[] Function GetMenuPriorityDepth(String asMenuName) native global
   ;
   ; # requests refreshing the Menu ( note: menus are refreshed constantly so it is not followed by any "visual effect" )
Bool Function RefreshMenu(String asMenuName) native global
   ;
   ; # hides the BarterMenu ( this behavior is seen in vanilla when the player presses the Esc button while UI.IsMenuOpen("BarterMenu") == True )
Bool Function SetBarterMenuSuppressed(bool abSuppressed) native global
   ;
   ; # changes this menu's Depth Priority ( see GetMenuPriorityDepth() for details )
Int Function SetMenuPriorityDepth(String asMenuName, int aiPriorityDepth, bool abSet) native global





   ; ##### Utility #####
   ;
   ;
   ; # File handlers:
   ;     asFileName:
   ;		must contain the file extension like "myFile.txt"
   ;     asFilePath example:
   ;		".\\Data\\F4SE\\Plugins\\MySubfolder\\AnotherSubfolder\\"
   ;		default file path is ".\\Data\\F4SE\\"
   ;
   ; # counts all lines ( including empty lines ) in a file
Int Function CountLinesOfFile(String asFileName, String asFilePath = "") native global
   ;
   ; # returns true if the given file exists
   ;  ( default asFilePath is ".\\Data\\" )
Bool Function DoesFileExist(String asFileName, String asFilePath = "") native global
   ;
   ; # returns true if this script's .pex file exist ( as a loose file; i.e. it doesn't scan .ba2 archives )
   ; 	asFilePath:
   ;                   default file path is ".\\Data\\Scripts\\"
   ;                   For any other folder than the default, specify it like ".\\Data\\Scripts\\MyMod\\"
   ;                   ".pex" is set internally so asFileName cannot not contain the file extension.
Bool Function DoesPEXFileExist(String asFileName, String asFilePath = "") native global
   ;
   ; # returns the last occurance of numbers as string from the given string
   ; # ( note: the numbers doesn't need to be at the end of the string; e.g. ExtractLastOccuranceOfDigits("fd3cf42s") and ExtractLastOccuranceOfDigits("fd3cf42") would both return "42")
String Function ExtractLastOccuranceOfDigits(String asStr) native global
   ;
   ; # returns a comma delimited string as string array ( if asString = "some,thing" then "some" and "thing" )
String[] Function GetCommaDelimitedStringAsArray(String asString) native global
   ;
   ; # returns the current date and time ( format: YEAR-MONTH-DAY_HOUR-MINUTE-SECOND )
String Function GetCurrentDateAndTimeAsString() native global
   ;
   ; # returns the Time of Day
Float Function GetCurrentTime() native global
   ;
   ; # returns the Day of Week; 0 - 6 (Monday - Sunday)
Int Function GetDayOfWeek() native global
   ;
   ; # returns the HexFormID from this file at the given line
   ; # ( the line must start with a HexFormID )
   ; # ( to get it as Form, use for example -> Form akForm = Game.GetForm(HexFormIDToInt(GetHexFormIDFromFile(asFileName, aiLine))) )
   ; Parameter info:
   ;	  aiLine:
   ;		note that the function skips empty lines so technically aiLine = all lines - empty ones.
   ;	  asFilePath:
   ;		default file path is: ".\\Data\\F4SE\\"
   ; # returns the HexFormID in a file; the line must start with a HexFormID; 
String Function GetHexFormIDFromFile(String asFileName, int aiLine, String asFilePath = "") native global
   ;
   ; # returns the line in a file
String Function GetLineFromFile(String asFileName, int aiLine, String asFilePath = "") native global
   ;
   ; # returns lines in a file
String[] Function GetLinesFromFile(String asFileName, String asFilePath = "") native global
   ;
   ; # returns a random Float from the given array
Float Function GetRandomFloatFromArray(Float[] afNumbers, float afErrorResult = -9999999.0) native global	
   ;
   ; # returns a random Int from the given array; returns aiErrorResult on error ( e.g., 0 length array )
Int Function GetRandomIntFromArray(Int[] aiNumbers, int aiErrorResult = -9999999) native global
   ;
   ; # returns the words in this string as string array ( if asString = "some thing" then "some" and "thing" )
String[] Function GetWordsInStringAsArray(String asString) native global
   ;
   ; # converts HexFormID to int
   ; # ( functions that return RefID/BaseID in hex should be passed to int FormID with this function )
   ; # ( use it like HexFormIDToInt("fe101f99"), HexFormIDToInt("0xfe101f99"), HexFormIDToInt("0x5dda9") )
Int Function HexFormIDToInt(String sHexFormID) native global





   ; ##### Dev #####
   ;
Function EnableOnActivateGlobalEventLogging(bool abEnable) native global
   ;
Function EnableOnCellAttachDetachEventLogging(bool bEnable) native global
   ;
Function EnableOnCombatStateChangedEventLogging(bool bEnable) native global
   ;
   ; # enables/disables global native event logging
   ; # ( see EnableNativeEventLogging() in GardenOfEdenEvents.psc to quickly enable/disable all )
Function EnableOnHitEventLogging(bool bEnable) native global
   ;
Function EnableOnMenuOpenCloseEventLogging(bool abEnable) native global





