ScriptName GardenOfEden3 Native Hidden

; #### This file is part of the mod "Garden of Eden Papyrus Script Extender" (F4SE plugin) by LarannKiar ####





   ; ##### Actor #####
   ;
   ; # makes this actor jump; uses default jump height if afJumpHeight <= 0.0
   ; # ( returns true if the Jump request is sent and not if the actor actually jumps )
Bool Function ActorJump(Actor akActor, float afJumpHeight = 0.0) native global
   ;
   ; # clears the eyetrack target of this actor
Bool Function ClearEyeTracking(Actor akActor) native global
   ;
   ; # returns true if the furniture targeted/occupied by this actor has the given keyword
Bool Function CurrentFurnitureHasKeyword(Actor akActor, Keyword akKeyword) native global
   ;
   ; # returns true if a Power Armor piece covers this actor's limb
   ; # Limbs:
   ; 	 0 = Torso
   ; 	 1 = Head1
   ; 	 5 = Head2
   ; 	 6 = LeftArm1
   ; 	 7 = LeftArm2
   ; 	 8 = RightArm1
   ; 	 9 = RightArm2
   ;   10 = LeftLeg1
   ;   11 = LeftLeg2
   ;   12 = LeftLeg3
   ;   13 = RightLeg1
   ;   14 = RightLeg2
   ;   15 = RightLeg3
   ;   18 = Root
   ;   12 = Camera
   ;   22 = OffsetRoot
   ;   23 = LeftFoot
   ;   24 = RightFoot
   ;   25 = FaceTargetSource
   ;
Bool Function DoesPowerArmorCoverLimb(Actor akActor, Int aiLimbIndex) native global
   ;
   ; # equips the highest scored weapon on this actor
   ; # ( "highest score" is determined by the vanilla code it's mostly based on damage output and rate of fire )
   ; # ( works with NPCs only )
Bool Function EquipHighestScoredWeapon(Actor akActor) native global
   ;
   ; # returns the appearance source actor base of this actor
ActorBase Function GetAppearanceSource(Actor akActor) native global
   ;
   ; # AI timer: Breath timer
Float Function GetBreathTimer(Actor akActor) native global
   ;
   ; # returns the ProcessLevel of this actor
   ; # ( -1 = error, 0 = high, 1 = middleHigh, 2 = middleLow, 3 = low )
Int Function GetCurrentProcessLevel(Actor akActor) native global
   ;
   ; # AI timer: Evaluate Package timer
Float Function GetEvaluatePackageTimer(Actor akActor) native global
   ;
   ; # returns the current or the last reference this actor is greeting or greeted
ObjectReference Function GetGreetRef(Actor akActor) native global
   ;
   ; # AI timer: Greeting timer
Float Function GetGreetingTimer(Actor akActor) native global
   ;
   ; # returns the distance between the ground and the specified limb's root NiNode
   ; # ( if called on the player, it only works in 3rd person )
Float Function GetGroundDistanceFromLimb(Actor akActor, Int aiLimbIndex) native global
   ;
   ; # returns all valid headtrack targets of this actor
   ; # ( the vanilla code may select from these references based on distances, heading angles etc. )
ObjectReference[] Function GetHeadtrackTargets(Actor akActor) native global
   ;
   ; # AI timer: Hello timer
Float Function GetHelloTimer(Actor akActor) native global
   ;
   ; # returns how many of these actors are hostiles
Int Function GetHostileCount(Actor[] akActors) native global
   ;
   ; # AI timer: Idle Chatter timer
Float Function GetIdleChatterTimer(Actor akActor) native global
   ;
Struct TintingData
	Int iBodyColorR
	Int iBodyColorG
	Int iBodyColorB
	Int iBodyColorA
	Int iHairColorR
	Int iHairColorG
	Int iHairColorB
	Float fHairColorRemapIndex
	Int FaceHairColorR
	Int FaceHairColorG
	Int FaceHairColorB
	Float fFaceHairColorRemapIndex
EndStruct
   ;
   ; # returns body and facial finting data
TintingData Function GetTintingData(Actor akActor) native global
   ;
   ; # AI timer: Wait timer
Float Function GetWaitTimer(Actor akActor) native global
   ;
   ; # causes the source actor to damage the target actor ( silently, i.e. without activating combat AI )
Bool Function HitActor(Actor akSource, Actor akTarget, Float afDamage) native global
   ;
   ; # returns true if this actor is eating ( happens usually when idling in a furniture )
Bool Function IsEating(Actor akActor) native global
   ;
   ; # returns true if this actor is fleeing
Bool Function IsFleeing(Actor akActor) native global
   ;
   ; # returns true if this actor is turning
Bool Function IsTurning(Actor akActor) native global
   ;
   ; # resets the facial expression ( AnimFaceArchetype ) of this actor to the default ( i.e. editor defined ) one
Bool Function ResetFacialExpression(Actor akActor) native global
   ;
   ; # AI timer: Breath timer
Bool Function SetBreathTimer(Actor akActor, Float afValue) native global
   ;
   ; # AI timer: Evaluate Package timer
Bool Function SetEvaluatePackageTimer(Actor akActor, Float afValue) native global
   ;
   ; # sets this actor's eyetrack target actor
   ; # ( the target actor must have FaceGen data, i.e. HumanRace )
Bool Function SetEyeTarget(Actor akActor, Actor akTarget) native global
   ;
   ; # AI timer: Greeting timer
Bool Function SetGreetingTimer(Actor akActor, Float afValue) native global
   ;
   ; # AI timer: Hello timer
Bool Function SetHelloTimer(Actor akActor, Float afValue) native global
   ;
   ; # AI timer: Idle Chatter timer
Bool Function SetIdleChatterTimer(Actor akActor, Float afValue) native global
   ;
   ; # AI timer: Wait timer
Bool Function SetWaitTimer(Actor akActor, Float afValue) native global





   ; ##### Book #####
   ;
   ; # returns the Book Text of this Book form
String Function GetBookText(Book akBook) native global





   ; ##### Cell #####
   ;
   ; # returns all references in a cell ( can cause a stutter, use for debug only )
ObjectReference[] Function GetCellReferences(Cell akCell) native global
   ;
Int Function GetInteriorAmbient(Cell akCell) native global
   ;
Float Function GetInteriorClipDist(Cell akCell) native global
   ;
Int Function GetInteriorDirectional(Cell akCell) native global
   ;
Float Function GetInteriorDirectionalAmbientLightingColorFresnelPower(Cell akCell) native global
   ;
Int Function GetInteriorDirectionalAmbientLightingColorValue(Cell akCell, Int aiIndex) native global
   ;
Float Function GetInteriorDirectionalFade(Cell akCell) native global
   ;
Int Function GetInteriorDirectionalXY(Cell akCell) native global
   ;
Int Function GetInteriorDirectionalZ(Cell akCell) native global
   ;
Int Function GetInteriorFogColorFar(Cell akCell) native global
   ;
Int Function GetInteriorFogColorHighFar(Cell akCell) native global
   ;
Int Function GetInteriorFogColorHighNear(Cell akCell) native global
   ;
Int Function GetInteriorFogColorNear(Cell akCell) native global
   ;
Float Function GetInteriorFogFar(Cell akCell) native global
   ;
Float Function GetInteriorFogFarColorScale(Cell akCell) native global
   ;
Float Function GetInteriorFogFarHeightMid(Cell akCell) native global
   ;
Float Function GetInteriorFogFarHeightRange(Cell akCell) native global
   ;
Float Function GetInteriorFogHeightMid(Cell akCell) native global
   ;
Float Function GetInteriorFogHeightRange(Cell akCell) native global
   ;
Float Function GetInteriorFogHighDensityScale(Cell akCell) native global
   ;
Float Function GetInteriorFogHighFarColorScale(Cell akCell) native global
   ;
Float Function GetInteriorFogHighNearColorScale(Cell akCell) native global
   ;
Float Function GetInteriorFogMax(Cell akCell) native global
   ;
Float Function GetInteriorFogNear(Cell akCell) native global
   ;
Float Function GetInteriorFogNearColorScale(Cell akCell) native global
   ;
Float Function GetInteriorFogPower(Cell akCell) native global
   ;
Float Function GetInteriorLightFadeEnd(Cell akCell) native global
   ;
Float Function GetInteriorLightFadeStart(Cell akCell) native global
   ;
   ; # returns true if this cell has the Player Followers Can't Travel Here flag
Bool Function GetPlayerFollowersCantTravelHere(Cell akCell) native global
   ;
   ; # returns true if this cell has precomputed visibility ("previs") data
Bool Function HasPrecomputedVisibility(Cell akCell) native global
   ;
   ; # returns true of this cell is in the cell buffer
Bool Function IsCellBuffered(Cell akCell) native global
   ;
Bool Function SetInteriorAmbient(Cell akCell, Int aiAmbient) native global
   ;
Bool Function SetInteriorClipDist(Cell akCell, Float afClipDist) native global
   ;
Bool Function SetInteriorDirectional(Cell akCell, Int aiDirectional) native global
   ;
Bool Function SetInteriorDirectionalAmbientLightingColorFresnelPower(Cell akCell, Float afFresnelPower) native global
   ;
Bool Function SetInteriorDirectionalAmbientLightingColorValue(Cell akCell, Int aiIndex, Int aiColorIndex) native global
   ;
Bool Function SetInteriorDirectionalFade(Cell akCell, Float afDirectionalFade) native global
   ;
Bool Function SetInteriorDirectionalXY(Cell akCell, Int aiDirectionalXY) native global
   ;
Bool Function SetInteriorDirectionalZ(Cell akCell, Int aiDirectionalZ) native global
   ;
Bool Function SetInteriorFogColorFar(Cell akCell, Int aiFogColorFar) native global
   ;
Bool Function SetInteriorFogColorHighFar(Cell akCell, Int aiFogColorHighFar) native global
   ;
Bool Function SetInteriorFogColorHighNear(Cell akCell, Int aiFogColorHighNear) native global
   ;
Bool Function SetInteriorFogColorNear(Cell akCell, Int aiFogColorNear) native global
   ;
Bool Function SetInteriorFogFar(Cell akCell, Float afFogFar) native global
   ;
Bool Function SetInteriorFogFarColorScale(Cell akCell, Float afFogFarColorScale) native global
   ;
Bool Function SetInteriorFogFarHeightMid(Cell akCell, Float afFogFarHeightMid) native global
   ;
Bool Function SetInteriorFogFarHeightRange(Cell akCell, Float afFogFarHeightRange) native global
   ;
Bool Function SetInteriorFogHeightMid(Cell akCell, Float afFogHeightMid) native global
   ;
Bool Function SetInteriorFogHeightRange(Cell akCell, Float afFogHeightRange) native global
   ;
Bool Function SetInteriorFogHighDensityScale(Cell akCell, Float afFogHighDensityScale) native global
   ;
Bool Function SetInteriorFogHighFarColorScale(Cell akCell, Float afFogHighFarColorScale) native global
   ;
Bool Function SetInteriorFogHighNearColorScale(Cell akCell, Float afFogHighNearColorScale) native global
   ;
Bool Function SetInteriorFogMax(Cell akCell, Float afFogMax) native global
   ;
Bool Function SetInteriorFogNear(Cell akCell, Float afFogNear) native global
   ;
Bool Function SetInteriorFogNearColorScale(Cell akCell, Float afFogNearColorScale) native global
   ;
Bool Function SetInteriorFogPower(Cell akCell, Float afFogPower) native global
   ;
Bool Function SetInteriorLightFadeEnd(Cell akCell, Float afLightFadeEnd) native global
   ;
Bool Function SetInteriorLightFadeStart(Cell akCell, Float afLightFadeStart) native global





   ; ##### Inventory #####
   ;
   ;
   ;
   ; # aiItemHandle:
   ; # Handles can be used to keep track of inventory items in a game session.
   ; # There's a handle for each item stack in an inventory.
   ; # Inventory item handles are automatically cleared and regenerated OnPlayerLoadGame.
   ; # Stacked items:
   ; #    The vanilla code usually keeps identical ( indistinguishable ) items in one stack, e.g. "Short Combat Rifle (3)" in the Pip-Boy is likely belong to one stack.
   ; #    However, items ( even if they are identical ) are sometimes not held in one stack as per vanilla design, e.g. the 3 Short Combat Rifles could be in 1, 2 or even 3 stacks.
   ; #    ( Use ExportInventory() on a reference with a larger inventory that contains a lot of weapons and armors to get a better view on how items are stored ).
   ; # A handle is removed when the item stack is removed.
   ; # If an item in a stack gets modified ( e.g. the player modifies one of the Short Combat Rifles which becomes "Marksman's Combat Rifle" ), then
   ; # the handle remains valid for the items left in the stack (the 2 Short Combat Rifles because the modified one recieves a new stack).
   ; # A stack is removed if all items in it are removed from the inventory.
   ; # If all items in a stack get modified, the stack ( and the handle ) would still exist but only for one item.
   ; # ( If you store item handles in an Int[], you'd need to update the array in OnItemRemoved() or OnContainerChanged() ).
   ;
   ;
   ;
struct InventoryItemHandle
	ObjectReference owner
	Int itemindex
endStruct
   ;
   ; # returns the inventory owner and the item index by the given item handle
InventoryItemHandle Function GetItemByHandle(Int aiItemHandle) native global
   ;
   ; # returns the item handles, optionally for this reference only
   ; # ( it is highly recommended to specify akReference to filter the results )
Int[] Function GetItemHandles(ObjectReference akReference = None) native global
   ;
   ; # returns the indexes of all items which have the given Attach Parent keywords
Int[] Function GetItemIndexesByAttachParentKeywords(ObjectReference akReference, Keyword[] akAttachParentKeywords, Bool abMustHaveAll = false) native global
   ;
   ; # returns the indexes of all items with the given form type ( e.g. "ARMO" )
Int[] Function GetItemIndexesByFormType(ObjectReference akReference, String asFormType) native global
   ;
   ; # returns the indexes of all items which have the given keywords
Int[] Function GetItemIndexesByKeywords(ObjectReference akReference, Keyword[] akKeywords, Bool abMustHaveAll = false) native global
   ;
   ; # returns the Accuracy of the Nth item ( must be Weapon )
Float Function GetNthItemAccuracy(ObjectReference akReference, Int aiItemIndex) native global
   ;
   ; # returns the Attach Parent Slot Keywords of the Nth item
Keyword[] Function GetNthItemAttachParentKeywords(ObjectReference akReference, Int aiItemIndex) native global
   ;
   ; # returns the Biped Slots of the Nth item ( e.g. 33 = BODY )
   ; # ( works on both Weapon and Armor items but abIncludeArmorAddons is applicable to Armors only )
Int[] Function GetNthItemBipedSlots(ObjectReference akReference, Int aiItemIndex, bool abIncludeArmorAddons = true) native global
   ;
   ; # returns the Biped Slots value of the Nth item
   ; # ( this value in actually an uint32_t )
Int Function GetNthItemBipedSlotsValue(ObjectReference akReference, Int aiItemIndex) native global
   ;
   ; # returns the DamageType values of the Nth item ( must be Weapon )
struct DamageTypeData
	Form damagetype
	Float value
endStruct
DamageTypeData[] Function GetNthItemDamageTypes(ObjectReference akReference, int aiItemIndex) native global
   ;
   ; # returns the inventory item handles of the specified inventory item
Int Function GetNthItemHandle(ObjectReference akReference, Int aiItemIndex) native global
   ;
   ; # returns 1 if the Nth item has the specified Biped Slot ( valid range: 30 - 61 ), 0 if not and -1 on error
Int Function GetNthItemHasBipedSlot(ObjectReference akReference, Int aiItemIndex, Int aiBipedSlot) native global
   ;
   ; # returns the Range of the Nth item ( must be Weapon )
Float Function GetNthItemRange(ObjectReference akReference, Int aiItemIndex) native global
   ;
   ; # returns the Rate of Fire of the Nth item ( must be Weapon )
Float Function GetNthItemRateOfFire(ObjectReference akReference, Int aiItemIndex) native global
   ;
   ; # returns the Resistance values of the Nth item ( must be Armor )
struct ResistanceData
	Form damagetype
	Float value
endStruct
ResistanceData[] Function GetNthItemResistances(ObjectReference akReference, int aiItemIndex) native global
   ;
   ; # returns 1 if the Nth items would overlap ( i.e. share a Biped Slot ), 0 if not and -1 on error
Int Function GetNthItemsBipedSlotsOverlap(ObjectReference akReference, Int aiItemIndex1, Int aiItemIndex2) native global
   ;
   ; # returns true if this inventory item handle is valid
Bool Function IsItemHandleValid(Int aiItemHandle) native global
   ;
   ; # updates this inventory item's data
   ; # ( note: it does not refresh instance naming rules )
Bool Function UpdateInventoryItemData(ObjectReference akReference, Int aiItemIndex) native global





   ; ##### ObjectReference Finders #####
   ;
   ; # returns the closest reference with the given form type
ObjectReference Function FindClosestReferencesWithFormType(String[] asFormTypes, ObjectReference akOrigo, Float afAerialDistance) native global





   ; ##### Form #####
   ;
   ; # adds the given keyword to this form
Bool Function AddKeywordToForm(Form akForm, Keyword akKeyword) native global
   ;
   ; # returns true if this form is an Obstacle
Bool Function IsObstacle(Form akForm) native global
   ;
   ; # removes the given keyword from this form
Bool Function RemoveKeywordFromForm(Form akForm, Keyword akKeyword) native global
   ;
   ; # sets/unsets this form Obstacle
   ; # ( Obstacle form flag, e.g. CollisionMarker [STAT:00000021] )
Bool Function SetObstacle(Form akForm, Bool abSet) native global





   ; ##### Game #####
   ;
   ; # returns true if the player can create a save game
Bool Function CanSaveGame() native global
   ;
   ; # returns the actor the player is commanding
Actor Function GetCommandedActor() native global
   ;
   ; # returns the Dialogue Camera target reference
ObjectReference Function GetDialogueCameraTarget() native global
   ;
Struct CommandLocation
	Bool valid
	Float x
	Float y
	Float z
	Cell targetcell
	Location targetlocation
	WorldSpace targetworld
EndStruct
   ;
   ; # returns the coordinates of the player's most recent command location
   ; # ( check whether the coordinates exist with the "valid" variable )
CommandLocation Function GetLastCommandLocation() native global
   ;
   ; # returns true if the November 2025 ("Anniversary Update") is not installed
Bool Function IsPreAEUpdate() native global
   ;
   ; # opens the Pip-Boy menu at the given submenu
   ; # aiSubMenu:
   ;	 -1: use the previous ( i.e. where the Pip-Boy was last closed )
   ;	  0: Stats
   ;	  1: Inventory
   ;	  2: Data
   ;	  3: Map
   ;	  4: Radio
   ;
Bool Function OpenPipBoyMenu(Int aiSubMenu = -1) native global
   ;
   ; # refreshes Pip-Boy menu data
   ; # ( it is refreshed regularly so there's no visible effect; you likely want to use UpdateInventoryItemData() instead )
Bool Function RefreshPipBoyMenuData() native global
   ;
   ; # request the game code to render the player's first/third person body
   ; # ( note: bit wonky because the vanilla code wasn't designed to handle this request anytime )
Bool Function RenderPlayerBody(Bool abThirdPerson, Bool abFirstPerson) native global
   ;
   ; # switches between first and third person mode ( only the body and anim graph, i.e. without changing the camera )
Bool Function ShowFirstPersonBody(Bool abShow) native global





   ; ##### LeveledList #####
   ;
   ; # returns the Override Name of this leveled list
String Function GetLeveledListOverrideName(Form akLeveledList) native global





   ; ##### ObjectMod #####
   ;
   ; # returns the Description of this Object Mod
String Function GetObjectModDescription(ObjectMod akObjectMod) native global





   ; ##### ObjectReference #####
   ;
   ; # adds all references to this RefColl and returns how many of the passed references are in the RefColl
Int Function AddRefsToRefColl(ObjectReference[] akReferences, RefCollectionAlias akRefColl) native global
   ;
   ; # recalculates this actor's path to their AI target location
Bool Function CalculatePath(Actor akActor) native global
   ;
   ; # disables/enables the collision of this reference
Bool Function DisableCollision(ObjectReference akReference, Bool abDisable = true) native global
   ;
   ; # exports this reference's inventory to .\\Data\\F4SE\\Plugins
Bool Function ExportInventory(ObjectReference akReference, String asFileName = "") native global
   ;
Struct ActorValueModifier
	ActorValue AV
	Float fModifierPermanent
	Float fModifierTemporary
	Float fModifierDamage
EndStruct
   ;
   ; # returns this reference's all ActorValue modifiers
ActorValueModifier[] Function GetActorValueModifiers(ObjectReference akReference) native global
   ;
   ; # returns reference this reference is AttachTo
ObjectReference Function GetAttachToRef(ObjectReference akReference) native global
   ;
   ; # returns the first free furniture marker index ( i.e. where this actor would sit )
Int Function GetFirstUnoccupiedFurnitureMarkerIndex(ObjectReference akFurniture, Actor akActor, Bool abIgnoreReserved = false) native global
   ;
   ; # returns the actor who has been reserving the Furniture Marker with the given marker index
   ; # ( about reserving: when an actor targets a furniture to sit in it usually through a Sandbox AI Procedure, the target marker where the actor wants to sit gets reserved by the vanilla code immediatelly for this actor so that other actors can't target it while the actor is approaching to the furniture )
Actor Function GetFurnitureMarkerReserverActor(ObjectReference akReference, Int aiMarkerIndex) native global
   ;
   ; # returns the actor who has been using the Furniture Marker with the given marker index
Actor Function GetFurnitureMarkerUserActor(ObjectReference akReference, Int aiMarkerIndex) native global
   ;
Struct LoadDoorData
	Float posx
	Float posy
	Float posz
	Float rotx
	Float roty
	Float rotz
	ObjectReference destinationdoor
	Cell transitioninterior
EndStruct
   ;
   ; # returns load door related data
   ; # ( the position and rotation values like posx and rotx are the travel destination's coordinates )
LoadDoorData Function GetLoadDoorData(ObjectReference akLoadDoorRef) native global
   ;
   ; # returns the movement state of this reference ( if the return value is above 0, it means the reference is moving )
Float Function GetMovementState(ObjectReference akReference) native global
   ;
   ; # returns Length, Width and Height in a 3 element float array
Float[] Function GetReferenceBounds(ObjectReference akReference) native global
   ;
   ; # returns the terrain height at the given reference
   ; # ( works in exterior )
Float Function GetTerrainHeightAtReference(ObjectReference akReference) native global
   ;
   ; # finds the Topic Info for this NPC based on the specified parameters
   ; # it returns a sayable topic info, i.e. it doesn't find topic infos of not running quests, Condition blocked or already said Say Once topic infos etc.
   ; # also takes the Quest Priorities of the running quests available to the NPC into account
   ;
   ; # Example usage:
   ;
   ;     TopicInfo PiperGrenadeThrownTopicInfo = GetTopicInfo(PiperRef, 3, 35)
   ;     Topic PiperGrenadeThrownParentTopic = GetParentTopic(PiperGrenadeThrownTopicInfo)
   ;     PiperRef.Say(PiperGrenadeThrownParentTopic)
   ;
   ; # for the complete list of aiDialogueTypes and aiDialogueSubtypes, please refer to GardenOfEden2.psc
   ;
TopicInfo Function GetTopicInfo(ObjectReference akSpeakerRef, Int aiDialogueType, Int aiDialogueSubtype, ObjectReference akTargetRef = None, Topic akPreviousTopic = None, Form akDialogueBranch = None, Keyword akDialogueBranchkeyword = None) native global
   ;
   ; # returns true if the given keyword is added to this reference by a Quest Alias
Bool Function HasAliasKeyword(ObjectReference akReference, Keyword akKeyword) native global
   ;
   ; # returns true if this reference has all specified Papyrus scripts attached to them
Bool Function HasAllVMScripts(ObjectReference akReference, String[] asScriptNames) native global
   ;
   ; # returns true if this reference's AnimGraphManager is initialized
Bool Function HasAnimGraphManager(ObjectReference akReference) native global
   ;
   ; # returns true if this reference has any of the specified Papyrus scripts attached to them
Bool Function HasAnyVMScript(ObjectReference akReference, String[] asScriptNames) native global
   ;
   ; # returns true if this reference's collision is disabled
Bool Function HasNoCollision(ObjectReference akReference) native global
   ;
   ; # returns true if these two references are in the same space (same interior or same exterior worldspace)
Bool Function IsInSameSpace(ObjectReference akReference1, ObjectReference akReference2) native global
   ;
   ; # returns true if this is a reference of a precombined geometry
   ; # FO4Edit >> Cell >> XCRI - Combined References >> References >> Reference >> Combined Mesh
Bool Function IsReferenceCombinedGeometry(ObjectReference akReference, Cell akCell) native global
   ;
   ; # returns true if this workshop object is scrappable
Bool Function IsWorkshopObjectScrappable(ObjectReference akReference) native global
   ;
   ; # sets the specified load door reference's destination travel coords ( use with care )
Bool Function SetDestinationCoords(ObjectReference akLoadDoorRef, Float afTeleportPosX, Float afTeleportPosY, Float afTeleportPosZ, Float afTeleportRotX, Float afTeleportRotY, Float afTeleportRotZ) native global
   ;
   ; # sets the specified load door reference's destination door ( use with care )
Bool Function SetDestinationDoor(ObjectReference akLoadDoorRef, ObjectReference akDestinationLoadDoorRef) native global
   ;
   ; # changes the visibility state of this reference's 3D
Bool Function SetModelVisible(ObjectReference akReference, Bool abSet) native global
   ;
   ; # sets the specified load door reference's transition interior ( use with care )
Bool Function SetTransitionInterior(ObjectReference akLoadDoorRef, Cell akTransitionInterior) native global
   ;
   ; # updates the animations of this reference
Bool Function UpdateAnimation(ObjectReference akReference, Float afDelta = 0.2) native global





   ; ##### Scene #####
   ;
   ; # returns all actors whoe are in this scene
Actor[] Function GetActorsInScene(Scene akScene) native global





   ; ##### Sorter functions #####
   ;
   ; # sorts references by the IsInSameSpace function
ObjectReference[] Function SortReferencesByIsInSameSpace(ObjectReference[] akReferences, ObjectReference akReferenceToBeInSameSpaceWith, Bool abMustBeInSameSpace) native global





   ; ##### TimeStamp #####
   ;
   ;
   ; # Time Stamps can be used to measure real-time, they're mostly for profiling purposes.
   ; # Once a Time Stamp is generated with GenerateTimeStamp,
   ; # GetElapsedTimeSinceTimeStamp can return how many seconds passed since the Time Stamp was generated.
   ; # A previously generated Time Stamp can be renewed with RenewTimeStamp.
   ; # A Time Stamp exists (IsTimeStampValid) as long as the player doesn't exit the game.
   ; # Exiting back to the Main Menu or loading the same or another save game doesn't remove the Time Stamp.
   ; # The generated Time Stamp's ID (aiTimeStamp) is a unique, random int32_t number.
   ;
   ;
   ; # generates a Time Stamp and returns its ID
Int Function GenerateTimeStamp() native global
   ;
   ; # returns how many seconds passed since the Time Stamp was generated (or renewed, see below)
Float Function GetElapsedTimeSinceTimeStamp(Int aiTimeStampID) native global
   ;
   ; # returns the time this Time Stamp was generated (or renewed)
String Function GetTimeStampAsString(Int aiTimeStampID) native global
   ;
   ; # returns true if the Time Stamp with the given ID exists
Bool Function IsTimeStampValid(Int aiTimeStampID) native global
   ;
   ; # renews the Time Stamp
Bool Function RenewTimeStamp(Int aiTimeStampID) native global





   ; ##### TopicInfo #####
   ;
   ; # returns the parent Topic of this Topic Info
Topic Function GetParentTopic(TopicInfo akTopicInfo) native global

   ;
   ; # returns the Starts Scene of this topic info
Scene Function GetTopicInfoScene(TopicInfo akTopicInfo) native global





   ; ##### Utility #####
   ;
   ; # returns the file size of this file in bytes
   ; # ( note that INT32_MAX can overflow for large files; for them, use GetFileSizeKB )
Int Function GetFileSize(String asFileName, String asFilePath = "") native global
   ;
   ; # returns the file size of this file in kilobytes
Float Function GetFileSizeKB(String asFileName, String asFilePath = "") native global
   ;
   ; # converts this integer to RGB ( e.g. 1516584 to 40, 36, 23)
Int[] Function IntToRGB(Int aiColorValue) native global
   ;
   ; # converts these RGB values to integer
Int Function RGBToInt(Int aiRed, Int aiGreen, Int aiBlue) native global





   ; ##### Weather #####
   ;
Float Function GetWeatherCloudAlpha(Weather akWeather, Int aiIndex1, Int aiIndex2) native global
   ;
Int Function GetWeatherCloudColorData(Weather akWeather, Int aiIndex1, Int aiIndex2) native global
   ;
Int Function GetWeatherCloudLayerSpeedX(Weather akWeather, Int aiIndex) native global
   ;
Int Function GetWeatherCloudLayerSpeedY(Weather akWeather, Int aiIndex) native global
   ;
String Function GetWeatherCloudTexture(Weather akWeather, Int aiIndex) native global
   ;
Int Function GetWeatherColorData(Weather akWeather, Int aiIndex1, Int aiIndex2) native global
   ;
Int Function GetWeatherCouldLayerCount(Weather akWeather) native global
   ;
Int Function GetWeatherData(Weather akWeather, Int aiIndex) native global
   ;
Float Function GetWeatherDirectionalAmbientLightingColorFresnelPower(Weather akWeather, Int aiIndex) native global
   ;
Int Function GetWeatherDirectionalAmbientLightingColorValue(Weather akWeather, Int aiIndex1, Int aiIndex2) native global
   ;
Float Function GetWeatherFogColorScales(Weather akWeather, Int aiIndex1, Int aiIndex2) native global
   ;
Float Function GetWeatherFogData(Weather akWeather, Int aiIndex) native global
   ;
Form Function GetWeatherGodRays(Weather akWeather, Int aiIndex) native global
   ;
Static[] Function GetWeatherSkyStatics(Weather akWeather) native global
   ;
struct WeatherSound
	Sound soundform
	Int type
endStruct
   ;
WeatherSound[] Function GetWeatherSounds(Weather akWeather) native global
   ;
Form Function GetWeatherSunGlareLensFlare(Weather akWeather) native global
   ;
Float Function GetWeatherVisibilityMult(Weather akWeather) native global
   ;
Float Function GetWeatherVolatilityMult(Weather akWeather) native global
   ;
Bool Function SetWeatherCloudAlpha(Weather akWeather, Int aiIndex1, Int aiIndex2, Float afCloudAlpha) native global
   ;
Bool Function SetWeatherCloudColorData(Weather akWeather, Int aiIndex1, Int aiIndex2, Int aiColorData) native global
   ;
Bool Function SetWeatherCloudLayerSpeedX(Weather akWeather, Int aiIndex, Int aiCloudLayerSpeedX) native global
   ;
Bool Function SetWeatherCloudLayerSpeedY(Weather akWeather, Int aiIndex, Int aiCloudLayerSpeedY) native global
   ;
Bool Function SetWeatherCloudTexture(Weather akWeather, Int aiIndex, String asTextureName) native global
   ;
Bool Function SetWeatherColorData(Weather akWeather, Int aiIndex1, Int aiIndex2, Int aiWeatherColorData) native global
   ;
Bool Function SetWeatherCouldLayerCount(Weather akWeather, Int aiCouldLayerCount) native global
   ;
Bool Function SetWeatherData(Weather akWeather, Int aiIndex, Int aiWeatherData) native global
   ;
Bool Function SetWeatherDirectionalAmbientLightingColorFresnelPower(Weather akWeather, Int aiIndex, Float afFresnelPower) native global
   ;
Bool Function SetWeatherDirectionalAmbientLightingColorValue(Weather akWeather, Int aiIndex1, Int aiIndex2, Int aiColorValue) native global
   ;
Bool Function SetWeatherFogColorScales(Weather akWeather, Int aiIndex1, Int aiIndex2, Float afFogColorScales) native global
   ;
Bool Function SetWeatherFogData(Weather akWeather, Int aiIndex, Float afFogData) native global
   ;
Bool Function SetWeatherGodRays(Weather akWeather, Int aiIndex, Form akGodRays) native global
   ;
Bool Function SetWeatherSkyStatics(Weather akWeather, Static[] akSkyStatics) native global
   ;
Bool Function SetWeatherSounds(Weather akWeather, WeatherSound[] akWeatherSounds) native global
   ;
Bool Function SetWeatherSunGlareLensFlare(Weather akWeather, Form akSunGlareLensFlare) native global
   ;
Bool Function SetWeatherVisibilityMult(Weather akWeather, Float afVisibilityMult) native global
   ;
Bool Function SetWeatherVolatilityMult(Weather akWeather, Float afVolatilityMult) native global
   ;
   ; # updates weather sounds; if akWeather is None, the current weather will be used
   ; # ( it can apply new weather sounds set by SetWeatherSounds() without having to the reload the current location )
Bool Function UpdateWeatherSounds(Weather akWeather = None) native global





   ; ##### Dev #####
   ;
   ; # exports the inventory item handles array to .\\Data\\F4SE\\Plugins\\ItemHandles.txt
Bool Function DumpItemHandles(String asFileName = "") native global
   ;
   ; # enables/disables logging for the Condition Runner
Function EnableConditionRunnerLogging(Bool abEnable) native global




