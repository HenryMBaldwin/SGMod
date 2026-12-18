---@meta

---@class UGA_FireFister_Primary_C : UGA_Primary_Base_C
---@field FinisherMontage UAnimMontage
---@field FinisherBaseDmgMultiplier double
---@field FinisherBaseFatigueDmgMultiplier double
---@field UniqueFinisherProjectile boolean
---@field FinisherProjectileClass TSubclassOf<AGenericProjectile_Base_C>
local UGA_FireFister_Primary_C = {}

function UGA_FireFister_Primary_C:SpawnProjectile() end
---@param ComboLength int32
function UGA_FireFister_Primary_C:SetupCombo(ComboLength) end


