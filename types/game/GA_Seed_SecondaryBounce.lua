---@meta

---@class UGA_Seed_SecondaryBounce_C : UBP_PassiveGameplayAbility_C
---@field UberGraphFrame FPointerToUberGraphFrame
---@field InitialRadius float
---@field BounceRadius float
---@field JumpSource AActor
---@field JumpsCurrent int32
---@field JumpMax int32
---@field TargetHitData FHitResult
---@field StartVFXOffset FVector
---@field AvailableTargets TArray<FHitResult>
local UGA_Seed_SecondaryBounce_C = {}

---@param TargetHitResult FHitResult
---@param Source AActor
---@param CanHit_ boolean
function UGA_Seed_SecondaryBounce_C:CheckLineOfSight(TargetHitResult, Source, CanHit_) end
function UGA_Seed_SecondaryBounce_C:OnFinish_547FEAEB4106DF4559DD8E9CEC229DF7() end
function UGA_Seed_SecondaryBounce_C:OnFinish_B94EBF744E2033B401B05CB696C513DC() end
---@param bWasCancelled boolean
function UGA_Seed_SecondaryBounce_C:K2_OnEndAbility(bWasCancelled) end
---@param SourceTarget AActor
---@param StartPos FVector
---@param BounceRadius double
function UGA_Seed_SecondaryBounce_C:Lightning(SourceTarget, StartPos, BounceRadius) end
---@param StartPos FVector
---@param EndPos FVector
---@param Instigator AActor
---@param EffectCauser AActor
function UGA_Seed_SecondaryBounce_C:LightningBlastVFX(StartPos, EndPos, Instigator, EffectCauser) end
function UGA_Seed_SecondaryBounce_C:K2_ActivateAbility() end
---@param EntryPoint int32
function UGA_Seed_SecondaryBounce_C:ExecuteUbergraph_GA_Seed_SecondaryBounce(EntryPoint) end


