---@meta

---@class ABP_Tutorial_Widget_Trigger_C : AActor
---@field UberGraphFrame FPointerToUberGraphFrame
---@field Box UBoxComponent
---@field ShouldPause boolean
---@field Widgets TMap<TSoftClassPtr<UCommonActivatableWidget>, FGameplayTag>
---@field Widget UCommonActivatableWidget
local ABP_Tutorial_Widget_Trigger_C = {}

---@param UserWidget UCommonActivatableWidget
function ABP_Tutorial_Widget_Trigger_C:AfterPush_0BEBB7B74B4D337FD536A79572A9FCFC(UserWidget) end
---@param UserWidget UCommonActivatableWidget
function ABP_Tutorial_Widget_Trigger_C:BeforePush_0BEBB7B74B4D337FD536A79572A9FCFC(UserWidget) end
---@param OtherActor AActor
function ABP_Tutorial_Widget_Trigger_C:ReceiveActorBeginOverlap(OtherActor) end
function ABP_Tutorial_Widget_Trigger_C:UnPause() end
function ABP_Tutorial_Widget_Trigger_C:ExternalTrigger() end
---@param DeltaSeconds float
function ABP_Tutorial_Widget_Trigger_C:ReceiveTick(DeltaSeconds) end
---@param EntryPoint int32
function ABP_Tutorial_Widget_Trigger_C:ExecuteUbergraph_BP_Tutorial_Widget_Trigger(EntryPoint) end


