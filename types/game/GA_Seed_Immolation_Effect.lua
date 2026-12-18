---@meta

---@class UGA_Seed_Immolation_Effect_C : UBP_PassiveGameplayAbility_C
---@field UberGraphFrame FPointerToUberGraphFrame
---@field DamageInterval double
---@field TimerHandle FTimerHandle
---@field AoeRadius float
local UGA_Seed_Immolation_Effect_C = {}

function UGA_Seed_Immolation_Effect_C:GetIntScaling() end
function UGA_Seed_Immolation_Effect_C:K2_ActivateAbility() end
---@param bWasCancelled boolean
function UGA_Seed_Immolation_Effect_C:K2_OnEndAbility(bWasCancelled) end
function UGA_Seed_Immolation_Effect_C:DealDamage() end
---@param EntryPoint int32
function UGA_Seed_Immolation_Effect_C:ExecuteUbergraph_GA_Seed_Immolation_Effect(EntryPoint) end


