Scriptname INN_ApplyEffect extends ActiveMagicEffect

; Applied by the player's cloak to nearby actors that are not yet processed.
; Hands the actor to the controller once, then does nothing.

Event OnEffectStart(Actor akTarget, Actor akCaster)
    INN_Controller controller = Game.GetFormFromFile(0x000800, "ImmersiveNPCNames.esp") as INN_Controller
    If controller
        controller.Consider(akTarget)
    Else
        Debug.Trace("[INN] ERROR: controller quest not found or INN_Controller.pex missing")
    EndIf
EndEvent
