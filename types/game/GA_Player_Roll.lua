---@meta

---@class UGA_Player_Roll_C : UBP_ActiveGameplayAbility_C
---@field UberGraphFrame FPointerToUberGraphFrame
---@field ActorVelocity FVector
---@field DodgeDirection FVector
---@field MontageToPlay UAnimMontage
---@field DodgeStrength float
---@field DodgeDuration float
---@field Rotation FRotator
---@field RootMotionTask UNG_AbilityTask_ApplyForceAndRotationRootMotion
---@field RentedCollider ANG_PooledFieldSystemActor
---@field ColliderRadius float
---@field FatRolling boolean
local UGA_Player_Roll_C = {}

---@param AvatarActor AActor
function UGA_Player_Roll_C:GetBaseEnergyCost(AvatarActor) end
---@param Player ANG_Player_Character
---@param Rotation FRotator
function UGA_Player_Roll_C:GetRollRotation(Player, Rotation) end
function UGA_Player_Roll_C:OnCancelled_0C1CE8E14DF2BC92D867929BB6471BA5() end
function UGA_Player_Roll_C:OnInterrupted_0C1CE8E14DF2BC92D867929BB6471BA5() end
function UGA_Player_Roll_C:OnBlendOut_0C1CE8E14DF2BC92D867929BB6471BA5() end
function UGA_Player_Roll_C:OnBlendedIn_0C1CE8E14DF2BC92D867929BB6471BA5() end
function UGA_Player_Roll_C:OnCompleted_0C1CE8E14DF2BC92D867929BB6471BA5() end
function UGA_Player_Roll_C:OnFinish_09A8AC1448206651A491B0893A88C93B() end
function UGA_Player_Roll_C:K2_ActivateAbility() end
---@param Rotation FRotator
function UGA_Player_Roll_C:ServerDoRoll(Rotation) end
---@param bWasCancelled boolean
function UGA_Player_Roll_C:K2_OnEndAbility(bWasCancelled) end
---@param EntryPoint int32
function UGA_Player_Roll_C:ExecuteUbergraph_GA_Player_Roll(EntryPoint) end


