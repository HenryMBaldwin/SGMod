---@meta

---@class UGA_CurvedSword_Secondary_2_C : UBP_ActiveGameplayAbility_C
---@field UberGraphFrame FPointerToUberGraphFrame
---@field ChargeGameplayCueTag FGameplayTag
---@field BaseDamageMultiplier double
---@field ChargeDamageMultiplier double
---@field BaseFatigueDamageMultiplier double
---@field FatigueDamageMultiplier double
---@field MaxChargeDuration double
---@field ChargeTime double
---@field WasReleased boolean
---@field WaitInputTask UAbilityTask_WaitInputRelease
---@field ChargeMontageTask UNG_PlayMontageAndWaitForEvent
---@field ReleaseMontageTask UNG_PlayMontageAndWaitForEvent
---@field EnergyCostTimerHandle FTimerHandle
---@field StartedChargingAt double
---@field ContinuousEnergyCost float
---@field ChargeDuration_Base double
---@field ChargeDuration_Upgrade double
---@field ChargeDamageMultiplier_Base double
---@field ChargeDamageMultiplier_Upgrade double
---@field FatigueDamageMultiplier_Base double
---@field FatigueDamageMultiplier_Upgrade double
---@field ChargeArmor_Handle FActiveGameplayEffectHandle
---@field HitEnemies TArray<AActor>
---@field AttackMontage UAnimMontage
local UGA_CurvedSword_Secondary_2_C = {}

---@param HitEnemies TArray<AActor>
function UGA_CurvedSword_Secondary_2_C:GetHitEnemies(HitEnemies) end
---@param Enemy AActor
function UGA_CurvedSword_Secondary_2_C:AddEnemyToHitList(Enemy) end
function UGA_CurvedSword_Secondary_2_C:RemoveUpgradeArmorHandle() end
function UGA_CurvedSword_Secondary_2_C:SetChargeSettings() end
---@param BaseDamageMultiplier float
---@param BaseFatigueDamageMultiplier double
---@param TargetData FGameplayAbilityTargetDataHandle
---@param DamageTags FGameplayTagContainer
---@param TargetBurstGameplayCueTags FGameplayTagContainer
function UGA_CurvedSword_Secondary_2_C:DealDamage(BaseDamageMultiplier, BaseFatigueDamageMultiplier, TargetData, DamageTags, TargetBurstGameplayCueTags) end
function UGA_CurvedSword_Secondary_2_C:GetDamage() end
function UGA_CurvedSword_Secondary_2_C:GetFatigue() end
---@param GameplayEventData FGameplayEventData
function UGA_CurvedSword_Secondary_2_C:ApplyOnHitEffects(GameplayEventData) end
---@param EventTag FGameplayTag
---@param EventData FGameplayEventData
function UGA_CurvedSword_Secondary_2_C:EventReceived_254B97E7478C6A1FDB48E7BA08402F75(EventTag, EventData) end
---@param EventTag FGameplayTag
---@param EventData FGameplayEventData
function UGA_CurvedSword_Secondary_2_C:OnCancelled_254B97E7478C6A1FDB48E7BA08402F75(EventTag, EventData) end
---@param EventTag FGameplayTag
---@param EventData FGameplayEventData
function UGA_CurvedSword_Secondary_2_C:OnInterrupted_254B97E7478C6A1FDB48E7BA08402F75(EventTag, EventData) end
---@param EventTag FGameplayTag
---@param EventData FGameplayEventData
function UGA_CurvedSword_Secondary_2_C:OnBlendOut_254B97E7478C6A1FDB48E7BA08402F75(EventTag, EventData) end
---@param EventTag FGameplayTag
---@param EventData FGameplayEventData
function UGA_CurvedSword_Secondary_2_C:OnCompleted_254B97E7478C6A1FDB48E7BA08402F75(EventTag, EventData) end
---@param EventTag FGameplayTag
---@param EventData FGameplayEventData
function UGA_CurvedSword_Secondary_2_C:EventReceived_6C0AF12345EE3B4B7DD6FAB8972A6771(EventTag, EventData) end
---@param EventTag FGameplayTag
---@param EventData FGameplayEventData
function UGA_CurvedSword_Secondary_2_C:OnCancelled_6C0AF12345EE3B4B7DD6FAB8972A6771(EventTag, EventData) end
---@param EventTag FGameplayTag
---@param EventData FGameplayEventData
function UGA_CurvedSword_Secondary_2_C:OnInterrupted_6C0AF12345EE3B4B7DD6FAB8972A6771(EventTag, EventData) end
---@param EventTag FGameplayTag
---@param EventData FGameplayEventData
function UGA_CurvedSword_Secondary_2_C:OnBlendOut_6C0AF12345EE3B4B7DD6FAB8972A6771(EventTag, EventData) end
---@param EventTag FGameplayTag
---@param EventData FGameplayEventData
function UGA_CurvedSword_Secondary_2_C:OnCompleted_6C0AF12345EE3B4B7DD6FAB8972A6771(EventTag, EventData) end
---@param TimeHeld float
function UGA_CurvedSword_Secondary_2_C:OnRelease_54EE388745164A2ADB96619E61FA726A(TimeHeld) end
---@param EventTag FGameplayTag
---@param EventData FGameplayEventData
function UGA_CurvedSword_Secondary_2_C:EventReceived_EC9C01EB4617F56541260094BEAE30DE(EventTag, EventData) end
---@param EventTag FGameplayTag
---@param EventData FGameplayEventData
function UGA_CurvedSword_Secondary_2_C:OnCancelled_EC9C01EB4617F56541260094BEAE30DE(EventTag, EventData) end
---@param EventTag FGameplayTag
---@param EventData FGameplayEventData
function UGA_CurvedSword_Secondary_2_C:OnInterrupted_EC9C01EB4617F56541260094BEAE30DE(EventTag, EventData) end
---@param EventTag FGameplayTag
---@param EventData FGameplayEventData
function UGA_CurvedSword_Secondary_2_C:OnBlendOut_EC9C01EB4617F56541260094BEAE30DE(EventTag, EventData) end
---@param EventTag FGameplayTag
---@param EventData FGameplayEventData
function UGA_CurvedSword_Secondary_2_C:OnCompleted_EC9C01EB4617F56541260094BEAE30DE(EventTag, EventData) end
function UGA_CurvedSword_Secondary_2_C:K2_ActivateAbility() end
function UGA_CurvedSword_Secondary_2_C:RemoveChargeEffect() end
---@param bWasCancelled boolean
function UGA_CurvedSword_Secondary_2_C:K2_OnEndAbility(bWasCancelled) end
function UGA_CurvedSword_Secondary_2_C:ChargeEnergyCost() end
---@param EntryPoint int32
function UGA_CurvedSword_Secondary_2_C:ExecuteUbergraph_GA_CurvedSword_Secondary_2(EntryPoint) end


