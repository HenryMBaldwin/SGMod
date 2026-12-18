---@meta

---@class UGA_Seed_DroneCompanion_C : UBP_PassiveGameplayAbility_C
---@field UberGraphFrame FPointerToUberGraphFrame
---@field TargetList TArray<AActor>
---@field AoeRadius double
---@field FaithScaling float
---@field SpawnedActor ABP_Seed_DroneCompanion_C
---@field FaithScalingPerDebuff float
local UGA_Seed_DroneCompanion_C = {}

---@param HasDebuff boolean
function UGA_Seed_DroneCompanion_C:GetFaithScaling(HasDebuff) end
---@param Target AActor
function UGA_Seed_DroneCompanion_C:GetNextTargetLocation(Target) end
---@param HitEnemy AActor
function UGA_Seed_DroneCompanion_C:HitTarget(HitEnemy) end
function UGA_Seed_DroneCompanion_C:FindTargets() end
---@param EnemyTarget AActor
function UGA_Seed_DroneCompanion_C:DealDamage(EnemyTarget) end
function UGA_Seed_DroneCompanion_C:K2_ActivateAbility() end
---@param bWasCancelled boolean
function UGA_Seed_DroneCompanion_C:K2_OnEndAbility(bWasCancelled) end
---@param EntryPoint int32
function UGA_Seed_DroneCompanion_C:ExecuteUbergraph_GA_Seed_DroneCompanion(EntryPoint) end


