---@meta

---@class UAN_WeaponActive_C : UNG_AnimWeaponActiveState
---@field WeaponActorIndexesToActivate TArray<int32>
local UAN_WeaponActive_C = {}

---@param MeshComp USkeletalMeshComponent
---@param Animation UAnimSequenceBase
---@param EventReference FAnimNotifyEventReference
function UAN_WeaponActive_C:Received_NotifyEnd(MeshComp, Animation, EventReference) end
---@param MeshComp USkeletalMeshComponent
---@param Animation UAnimSequenceBase
---@param TotalDuration float
---@param EventReference FAnimNotifyEventReference
function UAN_WeaponActive_C:Received_NotifyBegin(MeshComp, Animation, TotalDuration, EventReference) end


