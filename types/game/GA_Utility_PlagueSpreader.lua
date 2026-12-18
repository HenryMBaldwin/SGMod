---@meta

---@class UGA_Utility_PlagueSpreader_C : UBP_ActiveGameplayAbility_C
---@field UberGraphFrame FPointerToUberGraphFrame
---@field EnergyTick FTimerHandle
---@field EndTimer FTimerHandle
---@field WaitInput UAbilityTask_WaitInputRelease
---@field WasActivated boolean
---@field ControlRotation FRotator
---@field StartedAt double
---@field TargetableEnemies TArray<AActor>
---@field HomingRadius double
---@field CommitCounter int32
---@field Montage UAnimMontage
---@field FlipFlop boolean
---@field SpawnYaw double
---@field NumericTimerHandle FTimerHandle
---@field FirstSkull boolean
---@field WasReleased boolean
---@field MovementSlow FActiveGameplayEffectHandle
local UGA_Utility_PlagueSpreader_C = {}

---@param HitResult FHitResult
function UGA_Utility_PlagueSpreader_C:DealDamage(HitResult) end
---@param InputPin ANG_Character
function UGA_Utility_PlagueSpreader_C:GetSpawnLocation(InputPin) end
---@param Target AActor
function UGA_Utility_PlagueSpreader_C:GetTarget(Target) end
---@param Avatar ANG_Character
function UGA_Utility_PlagueSpreader_C:SetTargets(Avatar) end
function UGA_Utility_PlagueSpreader_C:Cleanup() end
---@param EventTag FGameplayTag
---@param EventData FGameplayEventData
function UGA_Utility_PlagueSpreader_C:EventReceived_BEBD2EDC423D99194C257FB4D4E5CF1A(EventTag, EventData) end
---@param EventTag FGameplayTag
---@param EventData FGameplayEventData
function UGA_Utility_PlagueSpreader_C:OnCancelled_BEBD2EDC423D99194C257FB4D4E5CF1A(EventTag, EventData) end
---@param EventTag FGameplayTag
---@param EventData FGameplayEventData
function UGA_Utility_PlagueSpreader_C:OnInterrupted_BEBD2EDC423D99194C257FB4D4E5CF1A(EventTag, EventData) end
---@param EventTag FGameplayTag
---@param EventData FGameplayEventData
function UGA_Utility_PlagueSpreader_C:OnBlendOut_BEBD2EDC423D99194C257FB4D4E5CF1A(EventTag, EventData) end
---@param EventTag FGameplayTag
---@param EventData FGameplayEventData
function UGA_Utility_PlagueSpreader_C:OnCompleted_BEBD2EDC423D99194C257FB4D4E5CF1A(EventTag, EventData) end
---@param TimeHeld float
function UGA_Utility_PlagueSpreader_C:OnRelease_C717F9BF46C0F9A1B1CF19A0F0A1850B(TimeHeld) end
function UGA_Utility_PlagueSpreader_C:K2_ActivateAbility() end
---@param bWasCancelled boolean
function UGA_Utility_PlagueSpreader_C:K2_OnEndAbility(bWasCancelled) end
---@param Numeric int32
function UGA_Utility_PlagueSpreader_C:ReplicateNumeric(Numeric) end
function UGA_Utility_PlagueSpreader_C:UpdateNumeric() end
---@param EntryPoint int32
function UGA_Utility_PlagueSpreader_C:ExecuteUbergraph_GA_Utility_PlagueSpreader(EntryPoint) end


