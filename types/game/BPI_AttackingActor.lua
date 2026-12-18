---@meta

---@class IBPI_AttackingActor_C : IInterface
local IBPI_AttackingActor_C = {}

---@param WeaponActorIndexesToActivate TArray<int32>
function IBPI_AttackingActor_C:EndAttack(WeaponActorIndexesToActivate) end
---@param WeaponActorIndexesToActivate TArray<int32>
---@param IsCrit boolean
---@param Duration double
function IBPI_AttackingActor_C:BeginAttack(WeaponActorIndexesToActivate, IsCrit, Duration) end


