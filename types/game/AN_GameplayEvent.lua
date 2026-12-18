---@meta

---@class UAN_GameplayEvent_C : UNG_AnimGameplayEvent
---@field EventTag FGameplayTag
---@field SourceTransform FTransform
---@field TargetTransform FTransform
---@field EventMagnitude float
local UAN_GameplayEvent_C = {}

---@param MeshComp USkeletalMeshComponent
---@param Animation UAnimSequenceBase
---@param EventReference FAnimNotifyEventReference
function UAN_GameplayEvent_C:Received_Notify(MeshComp, Animation, EventReference) end


