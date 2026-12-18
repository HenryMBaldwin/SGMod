---@meta

---@class UGA_Seed_LightningAura_C : UBP_PassiveGameplayAbility_C
---@field UberGraphFrame FPointerToUberGraphFrame
---@field Interval double
---@field Radius float
---@field TimerHandle FTimerHandle
---@field Target AActor
---@field Stacks int32
---@field BaseDmg int32
---@field LastTarget AActor
---@field TargetHitData FHitResult
---@field Range double
---@field TargetLocation FVector
---@field UntargetedRangeFactor double
local UGA_Seed_LightningAura_C = {}

---@param Target UObject
---@param IsAlive boolean
function UGA_Seed_LightningAura_C:IsAlive(Target, IsAlive) end
function UGA_Seed_LightningAura_C:K2_ActivateAbility() end
---@param bWasCancelled boolean
function UGA_Seed_LightningAura_C:K2_OnEndAbility(bWasCancelled) end
function UGA_Seed_LightningAura_C:Gaze() end
---@param EntryPoint int32
function UGA_Seed_LightningAura_C:ExecuteUbergraph_GA_Seed_LightningAura(EntryPoint) end


