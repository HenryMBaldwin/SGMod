---@meta

---@class UGA_BlightCaster_Primary_C : UGA_Primary_Base_C
---@field UberGraphFrame FPointerToUberGraphFrame
---@field FinisherMontage UAnimMontage
---@field FinisherBaseDmgMultiplier double
---@field FinisherBaseFatigueDmgMultiplier double
---@field ProjectileCounter int32
---@field UniqueFinisherProjectile boolean
---@field FinisherProjectileClass TSubclassOf<AActor>
---@field SpawnBoneName_Finisher FName
local UGA_BlightCaster_Primary_C = {}

function UGA_BlightCaster_Primary_C:SpawnProjectile() end
---@param ComboLength int32
function UGA_BlightCaster_Primary_C:SetupCombo(ComboLength) end
---@param AbilityHit FNG_AbilityHit
function UGA_BlightCaster_Primary_C:OnAbilityHit(AbilityHit) end
function UGA_BlightCaster_Primary_C:K2_ActivateAbility() end
---@param EntryPoint int32
function UGA_BlightCaster_Primary_C:ExecuteUbergraph_GA_BlightCaster_Primary(EntryPoint) end


