ScriptName GardenOfEdenEvents Native Hidden

; #### This file is part of the mod "Garden of Eden Papyrus Script Extender" (F4SE plugin) by LarannKiar ####





   ; To avoid saving the registration map in save games,
   ; event registrations are kept in the game memory until the next OnPlayerLoadGame event is sent.
   ; OnPlayerLoadGame, all Garden of Eden event registrations are removed so you'll need to reregister.





   ; ##### Event Registration (New) #####
   ;
   ;
   ; Events registration functions since v18.0.
   ; Prior to v18.0, events used their own Register/Unregister functions like RegisterForOnCombatStateChanged() ("Legacy event functions" ).
   ; Legacy event functions are still implemented and callable mostly for backward compatibility.
   ; Except for ActorValueChangedEvent, all events can be registered/unregistered for and filtered with the "NativeEvent" functions. So the ones in this section, like RegisterForNativeEvent().
   ;
   ;
   ; Parameter info:
   ;   asScriptName = "SomeScript"
   ;   asEventName = "OnPipBoyLightChange"
   ;   asFilter: can be (bool as String) or (int as String) or HexFormID (for refs)
   ;   aiParameterIndex: nth parameter of the event callback function to filter; index starts at 0; if the passed value is -1, then it'd iterate parameters
   ;   bDoAll: ignores asEventName and takes all implemented native events
   ;
   ;
   ; Example quest script:
   ;
   ; Scriptname TestScript extends Quest Const
   ;
   ; # event sent by vanilla code when the quest this script (i.e. TestScript) is attached to starts
   ; Event OnQuestInit()
   ;   # register for PlayerAmmoCountEvent and OnPlayerLoadGame
   ; 	RegisterForNativeEvent("TestScript", "PlayerAmmoCountEvent")
   ; 	RegisterForRemoteEvent(Game.GetPlayer(), "OnPlayerLoadGame")
   ; EndEvent
   ;
   ; # event callback function is called by Garden of Eden's native code when the player's ammo level change (e.g. after reloading, firing)
   ; Function PlayerAmmoCountEvent(int aiClipAmmo, int aiReservedAmmo) global
   ;   # open a messagebox to show the event data
   ; 	Debug.MessageBox("PlayerAmmoCountEvent | [aiClipAmmo: " + aiClipAmmo + "] [aiReservedAmmo: " + aiReservedAmmo + "]")
   ; EndEvent
   ;
   ; # event sent by vanilla code when the a save game is loaded
   ; Event Actor.OnPlayerLoadGame(Actor akSender)
   ; 	# since Garden of Eden removes event registrations shortly before the vanilla code sends OnPlayerLoadGame so that they are not stored in save games, the script needs to be reregistered to receive further PlayerAmmoCountEvent callbacks from Garden of Eden
   ; 	RegisterForNativeEvent("TestScript", "PlayerAmmoCountEvent")
   ; EndEvent
   ;
   ;
   ; For more examples, see the Event Registration Examples section.
   ;
   ;
   ; If event logging is enabled, event callbacks and event registration and filter function calls are logged in Garden of Eden's default log ( Documents\My Games\Fallout4\F4SE\Garden of Eden Papyrus Script Extender - F4SE Plugin by LarannKiar.log ).
   ;
   ;
   ; # adds an event filter
Bool Function AddNativeEventFilter(String asScriptName, String asEventName, int aiParameterIndex, String asFilter) native global
   ;
   ; # enables/disables event logging
Bool Function EnableNativeEventLogging(String asEventName, bool abEnable, bool abDoAll = false) native global
   ;
   ; # registers the specified script for all implemented native events ( use for debug only )
Bool Function RegisterForAllNativeEvents(String asScriptName) native global
   ;
   ; # registers the specified script for this event
Bool Function RegisterForNativeEvent(String asScriptName, String asEventName) native global
   ;
   ; # removes an event filter
Bool Function RemoveNativeEventFilter(String asScriptName, String asEventName, int aiParameterIndex, String asFilter) native global
   ;
   ; # removes all event filters
Bool Function RemoveAllNativeEventFilters(String asScriptName, String asEventName, int aiParameterIndex) native global
   ;
   ; # unregisters the specified script for all events
Bool Function UnregisterForAllNativeEvents(String asScriptName) native global
   ;
   ; # unregisters the specified script for this event
Bool Function UnregisterForNativeEvent(String asScriptName, String asEventName) native global





   ; ##### Implemented Native Events #####
   ; 
   ; 
   ; OnHitEvent			; currently not available in NG/AE version
   ; OnActivateGlobal
   ; PlayerAmmoCountEvent
   ; PlayerActivatePickRefEvent
   ; HUDModeEvent
   ; PlayerCrosshairModeEvent
   ; OnCombatStateChanged
   ; OnPipBoyLightChange
   ; OnColorUpdateApply
   ; OnPerkPointIncrease
   ; OnEquipUnequip
   ; MenuOpenCloseEvent
   ; TESContainerChangedEvent
   ; TESObjectLoadedEvent
   ; OnCellAttachDetachEvent
   ; OnActorValueChangedEvent
   ;
   ;
   ;
   ; # Event Callback Function Signatures #
   ; 
   ; Function TESObjectLoadedEvent(int akRefID, bool bLoaded) global
   ; 
   ; Function TESContainerChangedEvent(int akOldContainerRefID, int akNewContainerRefID, int akItemBaseFormID, int akItemRefID, int akItemUniqueID, int aiItemCount) global
   ; 
   ; Function PlayerActivatePickRefEvent(ObjectReference Ref) global
   ; 
   ; Function HUDModeEvent() global
   ; 
   ; Function PlayerCrosshairModeEvent(int aiCrosshairMode) global
   ; 
   ; Function MenuOpenCloseEvent(String asMenuName, bool abOpening) global
   ; 
   ; Function PlayerAmmoCountEvent(int aiClipAmmo, int aiReservedAmmo) global
   ;
   ; Function OnActorValueChangedEvent(ObjectReference akActorValueOwner, ActorValue akChangedAV) Global
   ;
   ; Function OnActivateGlobal(ObjectReference akActivatedRef, ObjectReference akActionRef) Global
   ;
   ; Function OnPipBoyLightChange(bool abFlashlightOn) Global
   ;
   ; Function OnColorUpdateApply() Global
   ;
   ; Function OnPerkPointIncrease(int aiPerkPointCount) Global
   ;
   ; Function OnCellAttachDetachEvent(int aiCellID, bool bPostAttach, bool bPostDetach, bool bPreAttach, bool bPreDetach) Global
   ;
   ; Function OnEquipUnequip(Actor akSender) Global
   ;
   ; Function OnCombatStateChanged(Int akSourceID, Int akTargetID, Int aiCombatState) Global
   ;
   ;
   ;
   ; # Supported filters #
   ; 
   ; TESContainerChangedEvent: akOldContainerRefID, akNewContainerRefID, akItemBaseFormID
   ;
   ; TESObjectLoadedEvent: akReference, bLoaded
   ;
   ; OnCellAttachDetachEvent: aiCellID
   ;
   ; OnEquipUnequip: akSourceActor
   ;
   ; OnCombatStateChanged: akSourceActor, akTargetActor
   ;
   ; OnActivateGlobal: akActionRef, akActivatedRef
   ;
   ; OnActorValueChangedEvent: uses own register/unregister functions, see below





   ; ##### OnActorValueChangedEvent #####
   ;
   ; # dumps all OnActorValueChangedEvent registrations to Garden of Eden's default log
Function DumpActorValueChangedEventRegistrations() native global
   ;
   ; # registers for OnActorValueChangedEvent
   ; # ( if akActorValue is None, the registered script receives an event for all ActorValue changes )
Bool Function RegisterForActorValueChangedEvent(String asScriptName, ObjectReference akReference, ActorValue akActorValue = None) native global
   ;
   ; # unregisters for OnActorValueChangedEvent
   ; # ( if akActorValue is None, unregisters completely )
   ; # ( if akActorValue is not None and the specified script is for registered for this ActorValue, unregisters only for this ActorValue )
Bool Function UnregisterForActorValueChangedEvent(String asScriptName, ObjectReference akReference, ActorValue akActorValue = None) native global
   ;
   ; # unregisters this script for all OnActorValueChangedEvent
Bool Function UnregisterForAllActorValueChangedEvents(String asScriptName) native global






   ; ##### Event Registration (Legacy) #####
   ;
   ; Legacy functions were added before v18.0.
   ; The new implementation ( see section: Event Registration (New) ) takes asEventName instead
   ; of individual register/unregister, etc. functions.
   ; These legacy functions can still be used but they're mostly here for backward compatibility.
   ; The code internally handles the calls of these functions just like ones from the new implementation.
   ; Like ( RegisterForOnPipboyLightChange("MyScript") ) is equivalent to ( RegisterForNativeEvent("MyScript", "OnPipBoyLightChange") )
   ; 
   ; # called when the Pip-Boy's light changes
   ; # note: called upon loading a game save too for some reason
Function RegisterForOnPipboyLightChange(String asScriptName) native global
   ;
Function UnregisterForOnPipboyLightChange(String asScriptName) native global
   ;
Bool Function IsRegisteredForOnPipboyLightChange(String asScriptName) native global
   ;
String[] Function GetOnPipboyLightChangeRegistrations() native global
   ;
Function OnPipBoyLightChange(bool abFlashlightOn) global

EndFunction
   ;
   ;
   ; # called when the HUD color is updated
Function RegisterForOnColorUpdateApply(String asScriptName) native global
   ;
Function UnregisterForOnColorUpdateApply(String asScriptName) native global
   ;
Bool Function IsRegisteredForOnColorUpdateApply(String asScriptName) native global
   ;
String[] Function GetOnColorUpdateApplyRegistrations() native global
   ;
Function OnColorUpdateApply() global

EndFunction
   ;
   ;
   ; # called when the Player selects a Perk in the LevelUpMenu and
   ; # when a Perk Point is added (with Game.AddPerkPoints)
Function RegisterForOnPerkPointIncrease(String asScriptName) native global
   ;
Function UnregisterForOnPerkPointIncrease(String asScriptName) native global
   ;
Bool Function IsRegisteredForOnPerkPointIncrease(String asScriptName) native global
   ;
String[] Function GetOnPerkPointIncreaseRegistrations() native global
   ;
Function OnPerkPointIncrease(int aiPerkPointCount) global

EndFunction
   ;
   ;
   ; # called when a Cell is attached/detached
Function RegisterForOnCellAttachDetachEvent(String asScriptName) native global
   ;
Function UnregisterForOnCellAttachDetachEvent(String asScriptName) native global
   ;
Bool Function IsRegisteredForOnCellAttachDetachEvent(String asScriptName) native global
   ;
String[] Function GetOnCellAttachDetachEventRegistrations() native global
   ;
Function OnCellAttachDetachEvent(int aiCellID, bool bPostAttach, bool bPostDetach, bool bPreAttach, bool bPreDetach) global

EndFunction
   ;
   ;
   ; # called when an Actor equips or unequips an item
   ; # optional akSource (sender Actor) filter
Function RegisterForOnEquipUnequip(String asScriptName, Actor akSource = None) native global
   ;
Function UnregisterForOnEquipUnequip(String asScriptName, Actor akSource = None) native global
   ;
Bool Function IsRegisteredForOnEquipUnequip(String asScriptName) native global
   ;
String[] Function GetOnEquipUnequipRegistrations() native global
   ;
Function OnEquipUnequip(Actor akSender) global

EndFunction
   ;
   ;
   ; # called when an Actor's CombatState changes
   ; # optional akActor filter (akActor can be combat akSource and akTarget too)
Function RegisterForOnCombatStateChanged(String asScriptName, Actor akActor = None) native global
   ;
Function UnregisterForOnCombatStateChanged(String asScriptName, Actor akActor = None) native global
   ;
Bool Function IsRegisteredForOnCombatStateChanged(String asScriptName) native global
   ;
String[] Function GetOnCombatStateChangedRegistrations() native global
   ;
Function OnCombatStateChanged(Int akSourceID, Int akTargetID, Int aiCombatState) global

EndFunction
   ;
   ;
   ; # called on OnHit
Function RegisterForOnHitEvent(String asScriptName) native global
   ;
Function UnregisterForOnHitEvent(String asScriptName) native global
   ;
Bool Function IsRegisteredForOnHitEvent(String asScriptName) native global
   ;
String[] Function GetOnHitEventRegistrations() native global
   ;
Function OnHitEvent(int aiAggressorID, int aiSourceID, int aiProjectileID, int aiTargetID, bool bHasHitData, int aiHitDataAmmoID, \
	int aiHitDataAttackerByHandleID, float afHitDataBaseDamage, float afHitDataBlockedDamage, float afHitDataBlockMult, float afHitDataBlockStaggerMult, int aiHitDataBodyPartType, \
	float afHitDataCalculatedBaseDamage, float afHitDataCriticalDamageMult, int aiHitDataAttackerMagicEffectID, int aiHitDataFlags, float afHitDataReducedDamage, float afHitDataSneakAttackMult, \
	int aiHitDataSourceByHandleID, int aiHitDataSourceByHandleBaseID, int aiHitDataSourceObjectInstanceID, int aiHitDataSpellItemID, int aiHitDataMaterialType, float afHitDataTotalDamage, int aiHitDataTargetByHandleID, bool bHasAttackData, \
	float afAttackDataActionPointsMult, float afAttackDataAttackAngle, float afAttackDataAttackChance, int aiAttackDataAttackSpellID, int aiAttackDataAttackTypeKeywordID, int aiAttackDataWeaponEquipSlotID, int aiAttackDataRequiredEquipSlotID, \
	String asAttackDataEvent, float afAttackDataDamageMult, int aiAttackDataFlags, float afAttackDataKnockdown, float afAttackDataRecoveryTime, int aiAttackDataStaggerOffset, float afAttackDataStrikeAngle, \
	String asMaterialName) global

	; Here for quick preview/testing
	;/
	Debug.OpenUserLog("GardenOfEdenEvents")
	Debug.TraceUser("GardenOfEdenEvents", "OnHitEvent: event received ----------------------------------------- ")
	Debug.TraceUser("GardenOfEdenEvents", "OnHitEvent: aiAggressorID: " + GardenOfEden.GetHexFormID(Game.GetForm(aiAggressorID))) 
	Debug.TraceUser("GardenOfEdenEvents", "OnHitEvent: aiSourceID: " + GardenOfEden.GetHexFormID(Game.GetForm(aiSourceID))) 
	Debug.TraceUser("GardenOfEdenEvents", "OnHitEvent: aiProjectileID: " + GardenOfEden.GetHexFormID(Game.GetForm(aiProjectileID))) 
	Debug.TraceUser("GardenOfEdenEvents", "OnHitEvent: aiTargetID: " + GardenOfEden.GetHexFormID(Game.GetForm(aiTargetID))) 
	Debug.TraceUser("GardenOfEdenEvents", "OnHitEvent: bHasHitData: " + bHasHitData) 
	Debug.TraceUser("GardenOfEdenEvents", "OnHitEvent: aiHitDataAmmoID: " + GardenOfEden.GetHexFormID(Game.GetForm(aiHitDataAmmoID))) 
	Debug.TraceUser("GardenOfEdenEvents", "OnHitEvent: aiHitDataAttackerByHandleID: " + GardenOfEden.GetHexFormID(Game.GetForm(aiHitDataAttackerByHandleID))) 
	Debug.TraceUser("GardenOfEdenEvents", "OnHitEvent: afHitDataBaseDamage: " + afHitDataBaseDamage) 
	Debug.TraceUser("GardenOfEdenEvents", "OnHitEvent: afHitDataBlockedDamage: " + afHitDataBlockedDamage) 
	Debug.TraceUser("GardenOfEdenEvents", "OnHitEvent: afHitDataBlockMult: " + afHitDataBlockMult) 
	Debug.TraceUser("GardenOfEdenEvents", "OnHitEvent: afHitDataBlockStaggerMult: " + afHitDataBlockStaggerMult) 
	Debug.TraceUser("GardenOfEdenEvents", "OnHitEvent: aiHitDataBodyPartType: " + aiHitDataBodyPartType) 
	Debug.TraceUser("GardenOfEdenEvents", "OnHitEvent: afHitDataCalculatedBaseDamage: " + afHitDataCalculatedBaseDamage) 
	Debug.TraceUser("GardenOfEdenEvents", "OnHitEvent: afHitDataCriticalDamageMult: " + afHitDataCriticalDamageMult) 
	Debug.TraceUser("GardenOfEdenEvents", "OnHitEvent: aiHitDataAttackerMagicEffectID: " + GardenOfEden.GetHexFormID(Game.GetForm(aiHitDataAttackerMagicEffectID))) 
	Debug.TraceUser("GardenOfEdenEvents", "OnHitEvent: aiHitDataFlags: " + aiHitDataFlags) 
	Debug.TraceUser("GardenOfEdenEvents", "OnHitEvent: afHitDataReducedDamage: " + afHitDataReducedDamage) 
	Debug.TraceUser("GardenOfEdenEvents", "OnHitEvent: afHitDataSneakAttackMult: " + afHitDataSneakAttackMult) 
	Debug.TraceUser("GardenOfEdenEvents", "OnHitEvent: aiHitDataSourceByHandleID: " + GardenOfEden.GetHexFormID(Game.GetForm(aiHitDataSourceByHandleID))) 
	Debug.TraceUser("GardenOfEdenEvents", "OnHitEvent: aiHitDataSourceByHandleBaseID: " + GardenOfEden.GetHexFormID(Game.GetForm(aiHitDataSourceByHandleBaseID))) 
	Debug.TraceUser("GardenOfEdenEvents", "OnHitEvent: aiHitDataSourceObjectInstanceID: " + GardenOfEden.GetHexFormID(Game.GetForm(aiHitDataSourceObjectInstanceID))) 
	Debug.TraceUser("GardenOfEdenEvents", "OnHitEvent: aiHitDataSpellItemID: " + GardenOfEden.GetHexFormID(Game.GetForm(aiHitDataSpellItemID))) 
	Debug.TraceUser("GardenOfEdenEvents", "OnHitEvent: aiHitDataMaterialType: " + aiHitDataMaterialType) 
	Debug.TraceUser("GardenOfEdenEvents", "OnHitEvent: afHitDataTotalDamage: " + afHitDataTotalDamage) 
	Debug.TraceUser("GardenOfEdenEvents", "OnHitEvent: aiHitDataTargetByHandleID: " + GardenOfEden.GetHexFormID(Game.GetForm(aiHitDataTargetByHandleID))) 
	Debug.TraceUser("GardenOfEdenEvents", "OnHitEvent: bHasAttackData: " + bHasAttackData) 
	Debug.TraceUser("GardenOfEdenEvents", "OnHitEvent: afAttackDataActionPointsMult: " + afAttackDataActionPointsMult) 
	Debug.TraceUser("GardenOfEdenEvents", "OnHitEvent: afAttackDataAttackAngle: " + afAttackDataAttackAngle) 
	Debug.TraceUser("GardenOfEdenEvents", "OnHitEvent: afAttackDataAttackChance: " + afAttackDataAttackChance) 
	Debug.TraceUser("GardenOfEdenEvents", "OnHitEvent: aiAttackDataAttackSpellID: " + GardenOfEden.GetHexFormID(Game.GetForm(aiAttackDataAttackSpellID))) 
	Debug.TraceUser("GardenOfEdenEvents", "OnHitEvent: aiAttackDataAttackTypeKeywordID: " + GardenOfEden.GetHexFormID(Game.GetForm(aiAttackDataAttackTypeKeywordID)))  
	Debug.TraceUser("GardenOfEdenEvents", "OnHitEvent: aiAttackDataWeaponEquipSlotID: " + GardenOfEden.GetHexFormID(Game.GetForm(aiAttackDataWeaponEquipSlotID))) 
	Debug.TraceUser("GardenOfEdenEvents", "OnHitEvent: aiAttackDataRequiredEquipSlotID: " + GardenOfEden.GetHexFormID(Game.GetForm(aiAttackDataRequiredEquipSlotID)))  
	Debug.TraceUser("GardenOfEdenEvents", "OnHitEvent: asAttackDataEvent: " + asAttackDataEvent) 
	Debug.TraceUser("GardenOfEdenEvents", "OnHitEvent: afAttackDataDamageMult: " + afAttackDataDamageMult) 
	Debug.TraceUser("GardenOfEdenEvents", "OnHitEvent: aiAttackDataFlags: " + aiAttackDataFlags) 
	Debug.TraceUser("GardenOfEdenEvents", "OnHitEvent: afAttackDataKnockdown: " + afAttackDataKnockdown) 
	Debug.TraceUser("GardenOfEdenEvents", "OnHitEvent: afAttackDataRecoveryTime: " + afAttackDataRecoveryTime) 
	Debug.TraceUser("GardenOfEdenEvents", "OnHitEvent: aiAttackDataStaggerOffset: " + aiAttackDataStaggerOffset) 
	Debug.TraceUser("GardenOfEdenEvents", "OnHitEvent: afAttackDataStrikeAngle: " + afAttackDataStrikeAngle) 
	Debug.TraceUser("GardenOfEdenEvents", "OnHitEvent: asMaterialName: " + asMaterialName) 
	/;

EndFunction
   ;
   ;
   ; # called when an a reference (akActionRef) activates another (akActivatedRef)
   ; # optional akActionRef filter
Function RegisterForOnActivateGlobal(String asScriptName, ObjectReference akActionRef = None) native global
   ;
Function UnregisterForOnActivateGlobal(String asScriptName, ObjectReference akActionRef = None) native global
   ;
Bool Function IsRegisteredForOnActivateGlobal(String asScriptName) native global
   ;
String[] Function GetOnActivateGlobalRegistrations() native global
   ;
Function OnActivateGlobal(ObjectReference akActivatedRef, ObjectReference akActionRef) global

EndFunction





   ; ##### Event Registration Examples #####
   ;
   ;
function testFunc1() global
	Debug.MessageBox(RegisterForNativeEvent("GardenOfEdenEvents", "TESObjectLoadedEvent"))
endfunction

function testFunc2() global
	Debug.MessageBox(UnregisterForNativeEvent("GardenOfEdenEvents", "TESObjectLoadedEvent"))
endfunction

function testFunc3(int i, String s) global
	; Codsworth's RefID
	; s = "1CA7D"
	; to receive only OnLoad/OnUnload events from Codsworth, set i = 0
	; to recieve only OnLoad events from all references, set  i = 1
	Debug.MessageBox(AddNativeEventFilter("GardenOfEdenEvents", "TESObjectLoadedEvent", i, s))
endfunction

function testFunc4(int i, String s) global
	Debug.MessageBox(RemoveNativeEventFilter("GardenOfEdenEvents", "TESObjectLoadedEvent", i, s))
endfunction

function testFunc5(int i) global
	; to remove the filter on the parameter with index 1 (i.e. the bLoaded filter), set i = 1
	; to remove all filters, set i = -1
	Debug.MessageBox(RemoveAllNativeEventFilters("GardenOfEdenEvents", "TESObjectLoadedEvent", i))
endfunction

function testFunc6() global
	; remove all Garden of Eden SE event registration on this script
	; note: vanilla events (e.g. OnLoad, OnPlayerLoadGame) will not be affected at all)
	Debug.MessageBox(UnregisterForAllNativeEvents("GardenOfEdenEvents"))
endfunction

function testFunc7(bool bEnable, bool bDoAll) global
	; bEnable: true to enable, false to disable
	; if bDoAll = true, asEventName is ignored. Just pass "empty" in this case.
	Debug.MessageBox(EnableNativeEventLogging("empty", bEnable, bDoAll))
endfunction

function testFunc8(bool bReg) global
	If bReg
		Debug.MessageBox(RegisterForNativeEvent("GardenOfEdenEvents", "OnHitEvent"))
	Else
		Debug.MessageBox(UnregisterForNativeEvent("GardenOfEdenEvents", "OnHitEvent"))
	EndIf
endfunction



; legacy functions

function testFunc9() global
	RegisterForOnHitEvent("GardenOfEdenEvents")
endfunction

function testFunc10() global
	UnregisterForOnHitEvent("GardenOfEdenEvents")
endfunction

function testFunc11() global
	Debug.MessageBox(GetOnHitEventRegistrations().Length)
endfunction

function testFunc12() global
	Debug.MessageBox(IsRegisteredForOnHitEvent("GardenOfEdenEvents"))
endfunction



;	Console:

;	CGF "GardenOfEdenEvents.RegisterForNativeEvent" "GardenOfEdenEvents" "TESObjectLoadedEvent"		; all OnLoad/OnUnload from all refs
;	CGF "GardenOfEdenEvents.AddNativeEventFilter" "GardenOfEdenEvents" "TESObjectLoadedEvent" 0 "2F1F"	; filter to PiperRef ( 0 = 0th parameter index of callback function TESObjectLoadedEvent)
;	CGF "GardenOfEdenEvents.AddNativeEventFilter" "GardenOfEdenEvents" "TESObjectLoadedEvent" 1 1		; filter to OnLoad ( first 1 = 1st param index, second 1 = true (as in bLoaded = true )





