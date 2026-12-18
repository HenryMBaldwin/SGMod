---@meta

---@class ABP_Portal_StartGame_C : ABP_Portal_C
---@field UberGraphFrame FPointerToUberGraphFrame
---@field InteractionBox UBoxComponent
---@field Domain ENG_Domain
---@field GameMode TSubclassOf<ANG_GameMode>
---@field IsInteractable boolean
---@field AwarenessWidget UCommonActivatableWidget
---@field WaitingForHost FText
local ABP_Portal_StartGame_C = {}

---@param SourcePlayer ANG_Player_Character
---@param InteractionComponent UPrimitiveComponent
function ABP_Portal_StartGame_C:IsAvailableForInteraction(SourcePlayer, InteractionComponent) end
---@param InteractionComponent UPrimitiveComponent
---@param SourcePlayer ANG_Player_Character
---@param Duration float
---@param Text FText
---@param Description FText
---@param ItemAsset UNG_ItemAsset
---@param Level int32
function ABP_Portal_StartGame_C:GetInteractionInfo(InteractionComponent, SourcePlayer, Duration, Text, Description, ItemAsset, Level) end
---@param UserWidget UCommonActivatableWidget
function ABP_Portal_StartGame_C:AfterPush_EB04E3D34A7C8C8DEC0FE89CFBD5456F(UserWidget) end
---@param UserWidget UCommonActivatableWidget
function ABP_Portal_StartGame_C:BeforePush_EB04E3D34A7C8C8DEC0FE89CFBD5456F(UserWidget) end
function ABP_Portal_StartGame_C:BP_OnWidgetDeactivated_Event() end
---@param InteractingActor ANG_Character
---@param InteractionComponent UPrimitiveComponent
function ABP_Portal_StartGame_C:PostInteract(InteractingActor, InteractionComponent) end
function ABP_Portal_StartGame_C:ShowWaitingForHost() end
---@param EntryPoint int32
function ABP_Portal_StartGame_C:ExecuteUbergraph_BP_Portal_StartGame(EntryPoint) end


