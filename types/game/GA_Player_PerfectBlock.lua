---@meta

---@class UGA_Player_PerfectBlock_C : UBP_ActiveGameplayAbility_C
---@field UberGraphFrame FPointerToUberGraphFrame
---@field WaitInputReleaseTask UAbilityTask_WaitInputRelease
---@field BlockEffectHandle FActiveGameplayEffectHandle
---@field WaitGameplayEvent UAbilityTask_WaitGameplayEvent
---@field OnHitMontage UAnimMontage
---@field WaitDamageCalc UAbilityTask_WaitGameplayEvent
---@field TimeSinceBlockActivated double
---@field ParryWindowLength double
---@field PerfectBlockMontage UAnimMontage
---@field Parrying boolean
---@field TargetFatigueArmor float
---@field EliteAndBossTags FGameplayTagContainer
local UGA_Player_PerfectBlock_C = {}

---@param GameplayEventData FGameplayEventData
---@param Avatar ANG_Character
---@param Success boolean
function UGA_Player_PerfectBlock_C:WasHitBlocked(GameplayEventData, Avatar, Success) end
---@param Payload FGameplayEventData
function UGA_Player_PerfectBlock_C:EventReceived_758EF3CF4253D4437EACD5999482E98B(Payload) end
function UGA_Player_PerfectBlock_C:OnCancelled_21752E004FFDB642B9628B83E0FDFBDA() end
function UGA_Player_PerfectBlock_C:OnInterrupted_21752E004FFDB642B9628B83E0FDFBDA() end
function UGA_Player_PerfectBlock_C:OnBlendOut_21752E004FFDB642B9628B83E0FDFBDA() end
function UGA_Player_PerfectBlock_C:OnBlendedIn_21752E004FFDB642B9628B83E0FDFBDA() end
function UGA_Player_PerfectBlock_C:OnCompleted_21752E004FFDB642B9628B83E0FDFBDA() end
---@param Payload FNG_ReplicatedGameplayEventData
function UGA_Player_PerfectBlock_C:EventReceived_54832E0741EF2A46713669856D71182D(Payload) end
---@param TimeHeld float
function UGA_Player_PerfectBlock_C:OnRelease_4D6325154F05481EE684C6962DFD20D7(TimeHeld) end
function UGA_Player_PerfectBlock_C:OnCancelled_2394F5E945599E98E3A2428EFD69D1FE() end
function UGA_Player_PerfectBlock_C:OnInterrupted_2394F5E945599E98E3A2428EFD69D1FE() end
function UGA_Player_PerfectBlock_C:OnBlendOut_2394F5E945599E98E3A2428EFD69D1FE() end
function UGA_Player_PerfectBlock_C:OnBlendedIn_2394F5E945599E98E3A2428EFD69D1FE() end
function UGA_Player_PerfectBlock_C:OnCompleted_2394F5E945599E98E3A2428EFD69D1FE() end
function UGA_Player_PerfectBlock_C:OnCancelled_15BAD7424A097AF554123A9A8AC27A08() end
function UGA_Player_PerfectBlock_C:OnInterrupted_15BAD7424A097AF554123A9A8AC27A08() end
function UGA_Player_PerfectBlock_C:OnBlendOut_15BAD7424A097AF554123A9A8AC27A08() end
function UGA_Player_PerfectBlock_C:OnBlendedIn_15BAD7424A097AF554123A9A8AC27A08() end
function UGA_Player_PerfectBlock_C:OnCompleted_15BAD7424A097AF554123A9A8AC27A08() end
---@param Payload FNG_ReplicatedGameplayEventData
function UGA_Player_PerfectBlock_C:EventReceived_6C86BBDE4006DBE2B21901976337A1A9(Payload) end
---@param bWasCancelled boolean
function UGA_Player_PerfectBlock_C:K2_OnEndAbility(bWasCancelled) end
function UGA_Player_PerfectBlock_C:PlayOnBlockMontage() end
function UGA_Player_PerfectBlock_C:PlayOnParryMontage() end
function UGA_Player_PerfectBlock_C:K2_ActivateAbility() end
---@param EntryPoint int32
function UGA_Player_PerfectBlock_C:ExecuteUbergraph_GA_Player_PerfectBlock(EntryPoint) end


