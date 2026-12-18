---@meta

---@class ABP_Empty_Sound_Projectile_C : AActor
---@field UberGraphFrame FPointerToUberGraphFrame
---@field ProjectileMovement UProjectileMovementComponent
---@field DefaultSceneRoot USceneComponent
---@field IsBurst boolean
---@field ['Gameplay Cue Tag'] FGameplayTag
---@field LifeSpan float
---@field Velocity FVector
local ABP_Empty_Sound_Projectile_C = {}

function ABP_Empty_Sound_Projectile_C:ReceiveBeginPlay() end
---@param EndPlayReason EEndPlayReason::Type
function ABP_Empty_Sound_Projectile_C:ReceiveEndPlay(EndPlayReason) end
---@param EntryPoint int32
function ABP_Empty_Sound_Projectile_C:ExecuteUbergraph_BP_Empty_Sound_Projectile(EntryPoint) end


