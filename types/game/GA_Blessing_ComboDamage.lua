---@meta

---@class UGA_Blessing_ComboDamage_C : UBP_PassiveGameplayAbility_C
---@field UberGraphFrame FPointerToUberGraphFrame
---@field WaitForGameplayEventTask UNG_WaitForGameplayEvent
---@field GameplayEffect TSubclassOf<UGameplayEffect>
---@field DamageCurve UCurveFloat
---@field ActiveEffectHandle FActiveGameplayEffectHandle
local UGA_Blessing_ComboDamage_C = {}

---@param EventTag FGameplayTag
---@param EventData FGameplayEventData
function UGA_Blessing_ComboDamage_C:EventReceived_69D8084544D77D92857C50BA2A0CB056(EventTag, EventData) end
function UGA_Blessing_ComboDamage_C:K2_ActivateAbility() end
---@param bWasCancelled boolean
function UGA_Blessing_ComboDamage_C:K2_OnEndAbility(bWasCancelled) end
function UGA_Blessing_ComboDamage_C:K2_OnAbilityRemoved() end
---@param EntryPoint int32
function UGA_Blessing_ComboDamage_C:ExecuteUbergraph_GA_Blessing_ComboDamage(EntryPoint) end


