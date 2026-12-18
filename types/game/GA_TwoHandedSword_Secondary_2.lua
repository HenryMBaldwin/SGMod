---@meta

---@class UGA_TwoHandedSword_Secondary_2_C : UBP_ActiveGameplayAbility_C
---@field UberGraphFrame FPointerToUberGraphFrame
---@field BaseDamageMultiplier double
---@field BaseFatigueDamageMultiplier double
local UGA_TwoHandedSword_Secondary_2_C = {}

---@param BaseDamageMultiplier float
---@param BaseFatigueDamageMultiplier double
---@param TargetData FGameplayAbilityTargetDataHandle
---@param DamageTags FGameplayTagContainer
---@param TargetBurstGameplayCueTags FGameplayTagContainer
function UGA_TwoHandedSword_Secondary_2_C:DealDamage(BaseDamageMultiplier, BaseFatigueDamageMultiplier, TargetData, DamageTags, TargetBurstGameplayCueTags) end
function UGA_TwoHandedSword_Secondary_2_C:GetDamage() end
function UGA_TwoHandedSword_Secondary_2_C:GetFatigue() end
---@param GameplayEventData FGameplayEventData
function UGA_TwoHandedSword_Secondary_2_C:ApplyOnHitEffects(GameplayEventData) end
---@param EventTag FGameplayTag
---@param EventData FGameplayEventData
function UGA_TwoHandedSword_Secondary_2_C:EventReceived_C35EFAE64AED32886ADD31B250C65440(EventTag, EventData) end
---@param EventTag FGameplayTag
---@param EventData FGameplayEventData
function UGA_TwoHandedSword_Secondary_2_C:OnCancelled_C35EFAE64AED32886ADD31B250C65440(EventTag, EventData) end
---@param EventTag FGameplayTag
---@param EventData FGameplayEventData
function UGA_TwoHandedSword_Secondary_2_C:OnInterrupted_C35EFAE64AED32886ADD31B250C65440(EventTag, EventData) end
---@param EventTag FGameplayTag
---@param EventData FGameplayEventData
function UGA_TwoHandedSword_Secondary_2_C:OnBlendOut_C35EFAE64AED32886ADD31B250C65440(EventTag, EventData) end
---@param EventTag FGameplayTag
---@param EventData FGameplayEventData
function UGA_TwoHandedSword_Secondary_2_C:OnCompleted_C35EFAE64AED32886ADD31B250C65440(EventTag, EventData) end
---@param EventTag FGameplayTag
---@param EventData FGameplayEventData
function UGA_TwoHandedSword_Secondary_2_C:EventReceived_12CFF0964206BDFFC99C288416390465(EventTag, EventData) end
---@param EventTag FGameplayTag
---@param EventData FGameplayEventData
function UGA_TwoHandedSword_Secondary_2_C:OnCancelled_12CFF0964206BDFFC99C288416390465(EventTag, EventData) end
---@param EventTag FGameplayTag
---@param EventData FGameplayEventData
function UGA_TwoHandedSword_Secondary_2_C:OnInterrupted_12CFF0964206BDFFC99C288416390465(EventTag, EventData) end
---@param EventTag FGameplayTag
---@param EventData FGameplayEventData
function UGA_TwoHandedSword_Secondary_2_C:OnBlendOut_12CFF0964206BDFFC99C288416390465(EventTag, EventData) end
---@param EventTag FGameplayTag
---@param EventData FGameplayEventData
function UGA_TwoHandedSword_Secondary_2_C:OnCompleted_12CFF0964206BDFFC99C288416390465(EventTag, EventData) end
function UGA_TwoHandedSword_Secondary_2_C:K2_ActivateAbility() end
---@param EntryPoint int32
function UGA_TwoHandedSword_Secondary_2_C:ExecuteUbergraph_GA_TwoHandedSword_Secondary_2(EntryPoint) end


