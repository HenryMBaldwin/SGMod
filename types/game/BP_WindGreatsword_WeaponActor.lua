---@meta

---@class ABP_WindGreatsword_WeaponActor_C : ABP_TreeWeaponActorBase_C
---@field UberGraphFrame FPointerToUberGraphFrame
---@field NS_WindGreatsword_Secondary_Projectile UNiagaraComponent
local ABP_WindGreatsword_WeaponActor_C = {}

function ABP_WindGreatsword_WeaponActor_C:ReceiveBeginPlay() end
---@param EntryPoint int32
function ABP_WindGreatsword_WeaponActor_C:ExecuteUbergraph_BP_WindGreatsword_WeaponActor(EntryPoint) end


