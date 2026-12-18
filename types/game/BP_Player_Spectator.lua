---@meta

---@class ABP_Player_Spectator_C : ANG_Spectator
---@field UberGraphFrame FPointerToUberGraphFrame
---@field CineCamera UCineCameraComponent
---@field Autopilot boolean
---@field AutopilotVelocity FVector
---@field bIsUsingFocal boolean
---@field ActiveSettings ESpectatorSettings::Type
---@field Multiplier double
---@field bUseFilmGrain boolean
---@field SpectatorHud UW_SpectatorSettings_C
local ABP_Player_Spectator_C = {}

---@param HUD UW_SpectatorSettings_C
function ABP_Player_Spectator_C:UpdateHudValues(HUD) end
---@param ActionValue FInputActionValue
---@param ElapsedTime float
---@param TriggeredTime float
---@param SourceAction UInputAction
function ABP_Player_Spectator_C:InpActEvt_IA_Spectator_ChangeFocalLength_K2Node_EnhancedInputActionEvent_25(ActionValue, ElapsedTime, TriggeredTime, SourceAction) end
---@param ActionValue FInputActionValue
---@param ElapsedTime float
---@param TriggeredTime float
---@param SourceAction UInputAction
function ABP_Player_Spectator_C:InpActEvt_IA_Spectator_ChangeFocalLength_K2Node_EnhancedInputActionEvent_24(ActionValue, ElapsedTime, TriggeredTime, SourceAction) end
---@param ActionValue FInputActionValue
---@param ElapsedTime float
---@param TriggeredTime float
---@param SourceAction UInputAction
function ABP_Player_Spectator_C:InpActEvt_IA_Spectator_ChangeFocalLength_K2Node_EnhancedInputActionEvent_23(ActionValue, ElapsedTime, TriggeredTime, SourceAction) end
---@param ActionValue FInputActionValue
---@param ElapsedTime float
---@param TriggeredTime float
---@param SourceAction UInputAction
function ABP_Player_Spectator_C:InpActEvt_IA_Spectator_ChangeAperture_K2Node_EnhancedInputActionEvent_22(ActionValue, ElapsedTime, TriggeredTime, SourceAction) end
---@param ActionValue FInputActionValue
---@param ElapsedTime float
---@param TriggeredTime float
---@param SourceAction UInputAction
function ABP_Player_Spectator_C:InpActEvt_IA_Spectator_ChangeAperture_K2Node_EnhancedInputActionEvent_21(ActionValue, ElapsedTime, TriggeredTime, SourceAction) end
---@param ActionValue FInputActionValue
---@param ElapsedTime float
---@param TriggeredTime float
---@param SourceAction UInputAction
function ABP_Player_Spectator_C:InpActEvt_IA_Spectator_ChangeAperture_K2Node_EnhancedInputActionEvent_20(ActionValue, ElapsedTime, TriggeredTime, SourceAction) end
---@param ActionValue FInputActionValue
---@param ElapsedTime float
---@param TriggeredTime float
---@param SourceAction UInputAction
function ABP_Player_Spectator_C:InpActEvt_IA_Spectator_ManualFocus_K2Node_EnhancedInputActionEvent_19(ActionValue, ElapsedTime, TriggeredTime, SourceAction) end
---@param ActionValue FInputActionValue
---@param ElapsedTime float
---@param TriggeredTime float
---@param SourceAction UInputAction
function ABP_Player_Spectator_C:InpActEvt_IA_Spectator_ManualFocus_K2Node_EnhancedInputActionEvent_18(ActionValue, ElapsedTime, TriggeredTime, SourceAction) end
---@param ActionValue FInputActionValue
---@param ElapsedTime float
---@param TriggeredTime float
---@param SourceAction UInputAction
function ABP_Player_Spectator_C:InpActEvt_IA_Spectator_ManualFocus_K2Node_EnhancedInputActionEvent_17(ActionValue, ElapsedTime, TriggeredTime, SourceAction) end
---@param ActionValue FInputActionValue
---@param ElapsedTime float
---@param TriggeredTime float
---@param SourceAction UInputAction
function ABP_Player_Spectator_C:InpActEvt_IA_Spectator_ScreenShot_K2Node_EnhancedInputActionEvent_16(ActionValue, ElapsedTime, TriggeredTime, SourceAction) end
---@param ActionValue FInputActionValue
---@param ElapsedTime float
---@param TriggeredTime float
---@param SourceAction UInputAction
function ABP_Player_Spectator_C:InpActEvt_IA_Spectator_ScreenShot_K2Node_EnhancedInputActionEvent_15(ActionValue, ElapsedTime, TriggeredTime, SourceAction) end
---@param ActionValue FInputActionValue
---@param ElapsedTime float
---@param TriggeredTime float
---@param SourceAction UInputAction
function ABP_Player_Spectator_C:InpActEvt_IA_Spectator_FilmGrain_K2Node_EnhancedInputActionEvent_14(ActionValue, ElapsedTime, TriggeredTime, SourceAction) end
---@param ActionValue FInputActionValue
---@param ElapsedTime float
---@param TriggeredTime float
---@param SourceAction UInputAction
function ABP_Player_Spectator_C:InpActEvt_IA_Spectator_FilmGrain_K2Node_EnhancedInputActionEvent_13(ActionValue, ElapsedTime, TriggeredTime, SourceAction) end
---@param ActionValue FInputActionValue
---@param ElapsedTime float
---@param TriggeredTime float
---@param SourceAction UInputAction
function ABP_Player_Spectator_C:InpActEvt_IA_Spectator_FilmGrain_K2Node_EnhancedInputActionEvent_12(ActionValue, ElapsedTime, TriggeredTime, SourceAction) end
---@param ActionValue FInputActionValue
---@param ElapsedTime float
---@param TriggeredTime float
---@param SourceAction UInputAction
function ABP_Player_Spectator_C:InpActEvt_IA_Spectator_MotionBlur_K2Node_EnhancedInputActionEvent_11(ActionValue, ElapsedTime, TriggeredTime, SourceAction) end
---@param ActionValue FInputActionValue
---@param ElapsedTime float
---@param TriggeredTime float
---@param SourceAction UInputAction
function ABP_Player_Spectator_C:InpActEvt_IA_Spectator_MotionBlur_K2Node_EnhancedInputActionEvent_10(ActionValue, ElapsedTime, TriggeredTime, SourceAction) end
---@param ActionValue FInputActionValue
---@param ElapsedTime float
---@param TriggeredTime float
---@param SourceAction UInputAction
function ABP_Player_Spectator_C:InpActEvt_IA_Spectator_MotionBlur_K2Node_EnhancedInputActionEvent_9(ActionValue, ElapsedTime, TriggeredTime, SourceAction) end
---@param ActionValue FInputActionValue
---@param ElapsedTime float
---@param TriggeredTime float
---@param SourceAction UInputAction
function ABP_Player_Spectator_C:InpActEvt_IA_Spectator_Autopilot_K2Node_EnhancedInputActionEvent_8(ActionValue, ElapsedTime, TriggeredTime, SourceAction) end
---@param ActionValue FInputActionValue
---@param ElapsedTime float
---@param TriggeredTime float
---@param SourceAction UInputAction
function ABP_Player_Spectator_C:InpActEvt_IA_Spectator_ToggleFilmGrain_K2Node_EnhancedInputActionEvent_7(ActionValue, ElapsedTime, TriggeredTime, SourceAction) end
---@param ActionValue FInputActionValue
---@param ElapsedTime float
---@param TriggeredTime float
---@param SourceAction UInputAction
function ABP_Player_Spectator_C:InpActEvt_IA_Spectator_DepthOfField_K2Node_EnhancedInputActionEvent_6(ActionValue, ElapsedTime, TriggeredTime, SourceAction) end
---@param ActionValue FInputActionValue
---@param ElapsedTime float
---@param TriggeredTime float
---@param SourceAction UInputAction
function ABP_Player_Spectator_C:InpActEvt_IA_Spectator_DepthOfField_K2Node_EnhancedInputActionEvent_5(ActionValue, ElapsedTime, TriggeredTime, SourceAction) end
---@param ActionValue FInputActionValue
---@param ElapsedTime float
---@param TriggeredTime float
---@param SourceAction UInputAction
function ABP_Player_Spectator_C:InpActEvt_IA_Spectator_DepthOfField_K2Node_EnhancedInputActionEvent_4(ActionValue, ElapsedTime, TriggeredTime, SourceAction) end
---@param ActionValue FInputActionValue
---@param ElapsedTime float
---@param TriggeredTime float
---@param SourceAction UInputAction
function ABP_Player_Spectator_C:InpActEvt_IA_Spectator_DepthOfFieldRadius_K2Node_EnhancedInputActionEvent_3(ActionValue, ElapsedTime, TriggeredTime, SourceAction) end
---@param ActionValue FInputActionValue
---@param ElapsedTime float
---@param TriggeredTime float
---@param SourceAction UInputAction
function ABP_Player_Spectator_C:InpActEvt_IA_Spectator_DepthOfFieldRadius_K2Node_EnhancedInputActionEvent_2(ActionValue, ElapsedTime, TriggeredTime, SourceAction) end
---@param ActionValue FInputActionValue
---@param ElapsedTime float
---@param TriggeredTime float
---@param SourceAction UInputAction
function ABP_Player_Spectator_C:InpActEvt_IA_Spectator_DepthOfFieldRadius_K2Node_EnhancedInputActionEvent_1(ActionValue, ElapsedTime, TriggeredTime, SourceAction) end
---@param ActionValue FInputActionValue
---@param ElapsedTime float
---@param TriggeredTime float
---@param SourceAction UInputAction
function ABP_Player_Spectator_C:InpActEvt_IA_Spectator_ChangeSpeed_K2Node_EnhancedInputActionEvent_0(ActionValue, ElapsedTime, TriggeredTime, SourceAction) end
---@param Key FKey
---@param ActionValue FInputActionValue
function ABP_Player_Spectator_C:InpActEvt_L_K2Node_InputDebugKeyEvent_0(Key, ActionValue) end
---@param DeltaSeconds float
function ABP_Player_Spectator_C:ReceiveTick(DeltaSeconds) end
---@param InIsHidden boolean
function ABP_Player_Spectator_C:SetHideHUD(InIsHidden) end
---@param InIsHidden boolean
function ABP_Player_Spectator_C:OnHideHud(InIsHidden) end
---@param EntryPoint int32
function ABP_Player_Spectator_C:ExecuteUbergraph_BP_Player_Spectator(EntryPoint) end


