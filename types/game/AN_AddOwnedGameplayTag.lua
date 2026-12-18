---@meta

---@class UAN_AddOwnedGameplayTag_C : UAnimNotifyState
---@field GameplayTags FGameplayTagContainer
local UAN_AddOwnedGameplayTag_C = {}

---@param MeshComp USkeletalMeshComponent
---@param Animation UAnimSequenceBase
---@param EventReference FAnimNotifyEventReference
function UAN_AddOwnedGameplayTag_C:Received_NotifyEnd(MeshComp, Animation, EventReference) end
---@param MeshComp USkeletalMeshComponent
---@param Animation UAnimSequenceBase
---@param TotalDuration float
---@param EventReference FAnimNotifyEventReference
function UAN_AddOwnedGameplayTag_C:Received_NotifyBegin(MeshComp, Animation, TotalDuration, EventReference) end


