---@meta

---@class UGA_Mace_Special_1_C : UBP_ActiveGameplayAbility_C
---@field UberGraphFrame FPointerToUberGraphFrame
---@field AbilityMontage UAnimMontage
---@field ['Base Damage Multiplier'] float
---@field ['Base Fatigue Damage Multiplier'] double
---@field MontagePlayRate float
---@field AoeRadius float
---@field PlayerCharacter ANG_Player_Character
---@field ChannelMontage UAnimMontage
---@field ChannelTask UNG_PlayMontageAndWaitForEvent
---@field InputReleaseTask UAbilityTask_WaitInputRelease
---@field HasTriggered boolean
---@field OptionalGameplayCueTag FGameplayTag
local UGA_Mace_Special_1_C = {}

function UGA_Mace_Special_1_C:StopChanneling() end
---@param EventTag FGameplayTag
---@param EventData FGameplayEventData
function UGA_Mace_Special_1_C:EventReceived_344934F740343FF2F9909291C59EF82F(EventTag, EventData) end
---@param EventTag FGameplayTag
---@param EventData FGameplayEventData
function UGA_Mace_Special_1_C:OnCancelled_344934F740343FF2F9909291C59EF82F(EventTag, EventData) end
---@param EventTag FGameplayTag
---@param EventData FGameplayEventData
function UGA_Mace_Special_1_C:OnInterrupted_344934F740343FF2F9909291C59EF82F(EventTag, EventData) end
---@param EventTag FGameplayTag
---@param EventData FGameplayEventData
function UGA_Mace_Special_1_C:OnBlendOut_344934F740343FF2F9909291C59EF82F(EventTag, EventData) end
---@param EventTag FGameplayTag
---@param EventData FGameplayEventData
function UGA_Mace_Special_1_C:OnCompleted_344934F740343FF2F9909291C59EF82F(EventTag, EventData) end
---@param EventTag FGameplayTag
---@param EventData FGameplayEventData
function UGA_Mace_Special_1_C:EventReceived_8AA6A1074E2F13FE1F98118E041C7A49(EventTag, EventData) end
---@param EventTag FGameplayTag
---@param EventData FGameplayEventData
function UGA_Mace_Special_1_C:OnCancelled_8AA6A1074E2F13FE1F98118E041C7A49(EventTag, EventData) end
---@param EventTag FGameplayTag
---@param EventData FGameplayEventData
function UGA_Mace_Special_1_C:OnInterrupted_8AA6A1074E2F13FE1F98118E041C7A49(EventTag, EventData) end
---@param EventTag FGameplayTag
---@param EventData FGameplayEventData
function UGA_Mace_Special_1_C:OnBlendOut_8AA6A1074E2F13FE1F98118E041C7A49(EventTag, EventData) end
---@param EventTag FGameplayTag
---@param EventData FGameplayEventData
function UGA_Mace_Special_1_C:OnCompleted_8AA6A1074E2F13FE1F98118E041C7A49(EventTag, EventData) end
---@param TimeHeld float
function UGA_Mace_Special_1_C:OnRelease_954B550D42B76A2A74B8438664430AE2(TimeHeld) end
function UGA_Mace_Special_1_C:K2_ActivateAbility() end
---@param bWasCancelled boolean
function UGA_Mace_Special_1_C:K2_OnEndAbility(bWasCancelled) end
---@param EntryPoint int32
function UGA_Mace_Special_1_C:ExecuteUbergraph_GA_Mace_Special_1(EntryPoint) end


