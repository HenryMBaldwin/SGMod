---@meta

---@class UGA_BlightCaster_Special_C : UBP_ActiveGameplayAbility_C
---@field UberGraphFrame FPointerToUberGraphFrame
---@field BaseDamageMultiplier double
---@field FatigueDamageMultiplier double
---@field SecondaryEndMontage UAnimMontage
---@field DashMontage UAnimMontage
---@field WasReleased boolean
---@field WaitReleaseTask UAbilityTask_WaitInputRelease
---@field WaitEventTask UAbilityTask_WaitGameplayEvent
---@field BatteringRamActive boolean
---@field ProjRef AProj_Blightcaster_Special_C
---@field WaitPressTask UAbilityTask_WaitInputPress
---@field Triggered boolean
local UGA_BlightCaster_Special_C = {}

---@param Avatar ANG_Character
---@param AimRotation FRotator
function UGA_BlightCaster_Special_C:GetAimRotation(Avatar, AimRotation) end
---@param GameplayEventData FGameplayEventData
---@param Avatar AActor
---@param Success boolean
function UGA_BlightCaster_Special_C:WasHitBlocked(GameplayEventData, Avatar, Success) end
---@param TimeHeld float
function UGA_BlightCaster_Special_C:OnRelease_54B5345F462F75DA80762BA28521576E(TimeHeld) end
---@param EventTag FGameplayTag
---@param EventData FGameplayEventData
function UGA_BlightCaster_Special_C:EventReceived_514876D04D76E211497F2795C34D0AD8(EventTag, EventData) end
---@param EventTag FGameplayTag
---@param EventData FGameplayEventData
function UGA_BlightCaster_Special_C:OnCancelled_514876D04D76E211497F2795C34D0AD8(EventTag, EventData) end
---@param EventTag FGameplayTag
---@param EventData FGameplayEventData
function UGA_BlightCaster_Special_C:OnInterrupted_514876D04D76E211497F2795C34D0AD8(EventTag, EventData) end
---@param EventTag FGameplayTag
---@param EventData FGameplayEventData
function UGA_BlightCaster_Special_C:OnBlendOut_514876D04D76E211497F2795C34D0AD8(EventTag, EventData) end
---@param EventTag FGameplayTag
---@param EventData FGameplayEventData
function UGA_BlightCaster_Special_C:OnCompleted_514876D04D76E211497F2795C34D0AD8(EventTag, EventData) end
---@param TimeWaited float
function UGA_BlightCaster_Special_C:OnPress_21B9A36A4593670FEDA0C5A72DF4C8D9(TimeWaited) end
function UGA_BlightCaster_Special_C:K2_ActivateAbility() end
---@param bWasCancelled boolean
function UGA_BlightCaster_Special_C:K2_OnEndAbility(bWasCancelled) end
---@param AbilityHit FNG_AbilityHit
function UGA_BlightCaster_Special_C:OnAbilityHit(AbilityHit) end
---@param EntryPoint int32
function UGA_BlightCaster_Special_C:ExecuteUbergraph_GA_BlightCaster_Special(EntryPoint) end


