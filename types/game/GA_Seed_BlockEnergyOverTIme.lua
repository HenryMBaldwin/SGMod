---@meta

---@class UGA_Seed_BlockEnergyOverTIme_C : UBP_PassiveGameplayAbility_C
---@field UberGraphFrame FPointerToUberGraphFrame
---@field DurationCurve UCurveFloat
---@field DelayTask UGameplayTask_WaitDelay
---@field Duration float
---@field EnergyPerTick float
local UGA_Seed_BlockEnergyOverTIme_C = {}

---@param IsParry boolean
---@param EnergyPerTick double
function UGA_Seed_BlockEnergyOverTIme_C:SetEnergyPerTick(IsParry, EnergyPerTick) end
---@param bWasCancelled boolean
function UGA_Seed_BlockEnergyOverTIme_C:K2_OnEndAbility(bWasCancelled) end
---@param EventData FGameplayEventData
function UGA_Seed_BlockEnergyOverTIme_C:K2_ActivateAbilityFromEvent(EventData) end
---@param EntryPoint int32
function UGA_Seed_BlockEnergyOverTIme_C:ExecuteUbergraph_GA_Seed_BlockEnergyOverTIme(EntryPoint) end


