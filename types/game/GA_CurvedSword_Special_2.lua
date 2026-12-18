---@meta

---@class UGA_CurvedSword_Special_2_C : UBP_ActiveGameplayAbility_C
---@field UberGraphFrame FPointerToUberGraphFrame
---@field ChargeGameplayCueTag FGameplayTag
---@field BaseDamageMultiplier double
---@field BaseFatigueDamageMultiplier double
---@field MaxChargeDuration double
---@field ChargeTime double
---@field WasReleased boolean
---@field WaitInputTask UAbilityTask_WaitInputRelease
---@field ChargeMontageTask UNG_PlayMontageAndWaitForEvent
---@field ReleaseMontageTask UNG_PlayMontageAndWaitForEvent
---@field EnergyCostTimerHandle FTimerHandle
---@field StartedChargingAt double
---@field ContinuousEnergyCost float
---@field SpinMontage UAnimMontage
---@field SpinChargeInterval double
---@field NumberOfSpins int32
---@field CurrentSpins int32
---@field LinkedEnemies TArray<AActor>
local UGA_CurvedSword_Special_2_C = {}

function UGA_CurvedSword_Special_2_C:ApplyChargeSettings() end
function UGA_CurvedSword_Special_2_C:StopLooping() end
---@param BaseDamageMultiplier float
---@param BaseFatigueDamageMultiplier double
---@param TargetData FGameplayAbilityTargetDataHandle
---@param DamageTags FGameplayTagContainer
---@param TargetBurstGameplayCueTags FGameplayTagContainer
function UGA_CurvedSword_Special_2_C:DealDamage(BaseDamageMultiplier, BaseFatigueDamageMultiplier, TargetData, DamageTags, TargetBurstGameplayCueTags) end
function UGA_CurvedSword_Special_2_C:GetDamage() end
function UGA_CurvedSword_Special_2_C:GetFatigue() end
---@param GameplayEventData FGameplayEventData
function UGA_CurvedSword_Special_2_C:ApplyOnHitEffects(GameplayEventData) end
---@param EventTag FGameplayTag
---@param EventData FGameplayEventData
function UGA_CurvedSword_Special_2_C:EventReceived_AF903BDE4F0A216450A3A5BF00904F43(EventTag, EventData) end
---@param EventTag FGameplayTag
---@param EventData FGameplayEventData
function UGA_CurvedSword_Special_2_C:OnCancelled_AF903BDE4F0A216450A3A5BF00904F43(EventTag, EventData) end
---@param EventTag FGameplayTag
---@param EventData FGameplayEventData
function UGA_CurvedSword_Special_2_C:OnInterrupted_AF903BDE4F0A216450A3A5BF00904F43(EventTag, EventData) end
---@param EventTag FGameplayTag
---@param EventData FGameplayEventData
function UGA_CurvedSword_Special_2_C:OnBlendOut_AF903BDE4F0A216450A3A5BF00904F43(EventTag, EventData) end
---@param EventTag FGameplayTag
---@param EventData FGameplayEventData
function UGA_CurvedSword_Special_2_C:OnCompleted_AF903BDE4F0A216450A3A5BF00904F43(EventTag, EventData) end
---@param EventTag FGameplayTag
---@param EventData FGameplayEventData
function UGA_CurvedSword_Special_2_C:EventReceived_BB1791FD43BA5E10CCFCE8AE2353CE71(EventTag, EventData) end
---@param EventTag FGameplayTag
---@param EventData FGameplayEventData
function UGA_CurvedSword_Special_2_C:OnCancelled_BB1791FD43BA5E10CCFCE8AE2353CE71(EventTag, EventData) end
---@param EventTag FGameplayTag
---@param EventData FGameplayEventData
function UGA_CurvedSword_Special_2_C:OnInterrupted_BB1791FD43BA5E10CCFCE8AE2353CE71(EventTag, EventData) end
---@param EventTag FGameplayTag
---@param EventData FGameplayEventData
function UGA_CurvedSword_Special_2_C:OnBlendOut_BB1791FD43BA5E10CCFCE8AE2353CE71(EventTag, EventData) end
---@param EventTag FGameplayTag
---@param EventData FGameplayEventData
function UGA_CurvedSword_Special_2_C:OnCompleted_BB1791FD43BA5E10CCFCE8AE2353CE71(EventTag, EventData) end
---@param TimeHeld float
function UGA_CurvedSword_Special_2_C:OnRelease_A9F65F4E4056819DFFAA6687768D6AD9(TimeHeld) end
---@param EventTag FGameplayTag
---@param EventData FGameplayEventData
function UGA_CurvedSword_Special_2_C:EventReceived_5CEBA9764C9206FB4264C38F1E25DB3A(EventTag, EventData) end
---@param EventTag FGameplayTag
---@param EventData FGameplayEventData
function UGA_CurvedSword_Special_2_C:OnCancelled_5CEBA9764C9206FB4264C38F1E25DB3A(EventTag, EventData) end
---@param EventTag FGameplayTag
---@param EventData FGameplayEventData
function UGA_CurvedSword_Special_2_C:OnInterrupted_5CEBA9764C9206FB4264C38F1E25DB3A(EventTag, EventData) end
---@param EventTag FGameplayTag
---@param EventData FGameplayEventData
function UGA_CurvedSword_Special_2_C:OnBlendOut_5CEBA9764C9206FB4264C38F1E25DB3A(EventTag, EventData) end
---@param EventTag FGameplayTag
---@param EventData FGameplayEventData
function UGA_CurvedSword_Special_2_C:OnCompleted_5CEBA9764C9206FB4264C38F1E25DB3A(EventTag, EventData) end
function UGA_CurvedSword_Special_2_C:K2_ActivateAbility() end
function UGA_CurvedSword_Special_2_C:RemoveChargeEffect() end
---@param bWasCancelled boolean
function UGA_CurvedSword_Special_2_C:K2_OnEndAbility(bWasCancelled) end
function UGA_CurvedSword_Special_2_C:ChargeEnergyCost() end
---@param EntryPoint int32
function UGA_CurvedSword_Special_2_C:ExecuteUbergraph_GA_CurvedSword_Special_2(EntryPoint) end


