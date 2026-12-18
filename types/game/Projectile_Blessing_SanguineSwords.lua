---@meta

---@class AProjectile_Blessing_SanguineSwords_C : AGenericProjectile_Base_C
---@field UberGraphFrame FPointerToUberGraphFrame
---@field Capsule UCapsuleComponent
---@field Attaresh_Sword_1h_01 USkeletalMeshComponent
local AProjectile_Blessing_SanguineSwords_C = {}

---@param DeltaSeconds float
function AProjectile_Blessing_SanguineSwords_C:ReceiveTick(DeltaSeconds) end
---@param Attitude ETeamAttitude::Type
---@param Hit FHitResult
---@param WasHit boolean
function AProjectile_Blessing_SanguineSwords_C:OnProjectileHit(Attitude, Hit, WasHit) end
---@param EntryPoint int32
function AProjectile_Blessing_SanguineSwords_C:ExecuteUbergraph_Projectile_Blessing_SanguineSwords(EntryPoint) end


