---@meta

---@class UANS_ActivateWeaponVFX_C : UAnimNotifyState
---@field SocketName FName
---@field Effect UNiagaraSystem
---@field WeaponActorIndexesToActivate TArray<int32>
local UANS_ActivateWeaponVFX_C = {}

---@param MeshComp USkeletalMeshComponent
---@param Animation UAnimSequenceBase
---@param EventReference FAnimNotifyEventReference
function UANS_ActivateWeaponVFX_C:Received_NotifyEnd(MeshComp, Animation, EventReference) end
---@param MeshComp USkeletalMeshComponent
---@param Animation UAnimSequenceBase
---@param TotalDuration float
---@param EventReference FAnimNotifyEventReference
function UANS_ActivateWeaponVFX_C:Received_NotifyBegin(MeshComp, Animation, TotalDuration, EventReference) end


