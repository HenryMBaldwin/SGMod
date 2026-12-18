---@meta

---@class UGA_Twinswords_Special_3_C : UBP_ActiveGameplayAbility_C
---@field UberGraphFrame FPointerToUberGraphFrame
---@field BaseDamageMultiplier double
---@field BaseFatigueDamageMultiplier double
---@field TargetLocation FVector
---@field TeleportDuration float
---@field Radius float
---@field ParticleSystem UNiagaraComponent
---@field RentedCollider ANG_PooledFieldSystemActor
---@field Direction FVector
---@field DisappearDelayTask UAbilityTask_WaitDelay
---@field Montage UAnimMontage
---@field Dissolve float
---@field DissolveTimerHandle FTimerHandle
---@field DissolveInTimerHandle FTimerHandle
local UGA_Twinswords_Special_3_C = {}

function UGA_Twinswords_Special_3_C:GetCooldown() end
---@param ActorInfo FGameplayAbilityActorInfo
---@param Handle FGameplayAbilitySpecHandle
---@param RelevantTags FGameplayTagContainer
function UGA_Twinswords_Special_3_C:K2_CanActivateAbility(ActorInfo, Handle, RelevantTags) end
function UGA_Twinswords_Special_3_C:ResetPhysicsAndVisuals() end
---@param EventTag FGameplayTag
---@param EventData FGameplayEventData
function UGA_Twinswords_Special_3_C:EventReceived_56BC91FA4D09AD0D01B284AC25DAA2A1(EventTag, EventData) end
---@param EventTag FGameplayTag
---@param EventData FGameplayEventData
function UGA_Twinswords_Special_3_C:OnCancelled_56BC91FA4D09AD0D01B284AC25DAA2A1(EventTag, EventData) end
---@param EventTag FGameplayTag
---@param EventData FGameplayEventData
function UGA_Twinswords_Special_3_C:OnInterrupted_56BC91FA4D09AD0D01B284AC25DAA2A1(EventTag, EventData) end
---@param EventTag FGameplayTag
---@param EventData FGameplayEventData
function UGA_Twinswords_Special_3_C:OnBlendOut_56BC91FA4D09AD0D01B284AC25DAA2A1(EventTag, EventData) end
---@param EventTag FGameplayTag
---@param EventData FGameplayEventData
function UGA_Twinswords_Special_3_C:OnCompleted_56BC91FA4D09AD0D01B284AC25DAA2A1(EventTag, EventData) end
function UGA_Twinswords_Special_3_C:OnFinish_D332DA7C4FBFAEEBAF031DA142C70F68() end
---@param bWasCancelled boolean
function UGA_Twinswords_Special_3_C:K2_OnEndAbility(bWasCancelled) end
function UGA_Twinswords_Special_3_C:K2_ActivateAbility() end
---@param EntryPoint int32
function UGA_Twinswords_Special_3_C:ExecuteUbergraph_GA_Twinswords_Special_3(EntryPoint) end


