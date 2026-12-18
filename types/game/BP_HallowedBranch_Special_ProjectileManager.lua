---@meta

---@class ABP_HallowedBranch_Special_ProjectileManager_C : AActor
---@field UberGraphFrame FPointerToUberGraphFrame
---@field DefaultSceneRoot USceneComponent
---@field AbilityRef UGA_HallowedBranch_Special_C
---@field TickSpeed double
---@field TickTimerHandle FTimerHandle
---@field OverlappingNGCharacters TArray<AActor>
---@field ProjectileList TArray<AProjectile_HallowedBranch_Special_C>
---@field HasDurationUpgrade boolean
local ABP_HallowedBranch_Special_ProjectileManager_C = {}

---@param Projectile AProjectile_HallowedBranch_Special_C
function ABP_HallowedBranch_Special_ProjectileManager_C:AddProjectile(Projectile) end
function ABP_HallowedBranch_Special_ProjectileManager_C:ReceiveBeginPlay() end
function ABP_HallowedBranch_Special_ProjectileManager_C:TickDmg() end
function ABP_HallowedBranch_Special_ProjectileManager_C:ReceiveDestroyed() end
---@param EntryPoint int32
function ABP_HallowedBranch_Special_ProjectileManager_C:ExecuteUbergraph_BP_HallowedBranch_Special_ProjectileManager(EntryPoint) end


