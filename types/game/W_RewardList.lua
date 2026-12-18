---@meta

---@class UW_RewardList_C : UCommonUserWidget
---@field UberGraphFrame FPointerToUberGraphFrame
---@field ListView UCommonListView
---@field QueuedRewards TArray<UNG_RewardWrapper>
---@field MaxItems int32
local UW_RewardList_C = {}

---@param Reward UNG_RewardWrapper
function UW_RewardList_C:AddReward(Reward) end
---@param Widget UUserWidget
function UW_RewardList_C:BndEvt__W_RewardList_ListView_K2Node_ComponentBoundEvent_0_OnListEntryReleasedDynamic__DelegateSignature(Widget) end
---@param EntryPoint int32
function UW_RewardList_C:ExecuteUbergraph_W_RewardList(EntryPoint) end


