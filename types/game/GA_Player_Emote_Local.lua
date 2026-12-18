---@meta

---@class UGA_Player_Emote_Local_C : UBP_ActiveGameplayAbility_C
---@field UberGraphFrame FPointerToUberGraphFrame
---@field EmoteAction UNG_AsyncAction_PushContentToLayerForPlayer
---@field ['User Widget'] UCommonActivatableWidget
local UGA_Player_Emote_Local_C = {}

---@param UserWidget UCommonActivatableWidget
function UGA_Player_Emote_Local_C:AfterPush_EE07C1A04FF4C79FD01C0296BA957870(UserWidget) end
---@param UserWidget UCommonActivatableWidget
function UGA_Player_Emote_Local_C:BeforePush_EE07C1A04FF4C79FD01C0296BA957870(UserWidget) end
function UGA_Player_Emote_Local_C:K2_ActivateAbility() end
---@param bWasCancelled boolean
function UGA_Player_Emote_Local_C:K2_OnEndAbility(bWasCancelled) end
function UGA_Player_Emote_Local_C:BP_OnWidgetDeactivated_Event() end
---@param EntryPoint int32
function UGA_Player_Emote_Local_C:ExecuteUbergraph_GA_Player_Emote_Local(EntryPoint) end


