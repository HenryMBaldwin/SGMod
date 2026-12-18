---@meta

---@class UGA_Seed_PeriodicTarget_C : UBP_PassiveGameplayAbility_C
---@field UberGraphFrame FPointerToUberGraphFrame
---@field TimerHandle FTimerHandle
---@field Aoe float
local UGA_Seed_PeriodicTarget_C = {}

function UGA_Seed_PeriodicTarget_C:K2_ActivateAbility() end
function UGA_Seed_PeriodicTarget_C:DebuffTarget() end
---@param bWasCancelled boolean
function UGA_Seed_PeriodicTarget_C:K2_OnEndAbility(bWasCancelled) end
---@param EntryPoint int32
function UGA_Seed_PeriodicTarget_C:ExecuteUbergraph_GA_Seed_PeriodicTarget(EntryPoint) end


