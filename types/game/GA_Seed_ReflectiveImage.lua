---@meta

---@class UGA_Seed_ReflectiveImage_C : UBP_PassiveGameplayAbility_C
---@field UberGraphFrame FPointerToUberGraphFrame
---@field Counter int32
---@field CounterThreshold int32
---@field LastKill TSubclassOf<ANG_NonPlayable_Character>
---@field DurationCurve UCurveFloat
---@field ActiveBuffHandle FActiveGameplayEffectHandle
local UGA_Seed_ReflectiveImage_C = {}

---@param Target TScriptInterface<ING_AbilitySystemInterface>
function UGA_Seed_ReflectiveImage_C:RemoveActiveBuff(Target) end
---@param Enemy ANG_NonPlayable_Character
function UGA_Seed_ReflectiveImage_C:DidNotSpawn_882C26004425D7C4860F98BE57640427(Enemy) end
---@param Enemy ANG_NonPlayable_Character
function UGA_Seed_ReflectiveImage_C:Success_882C26004425D7C4860F98BE57640427(Enemy) end
function UGA_Seed_ReflectiveImage_C:K2_OnAbilityRemoved() end
---@param EventData FGameplayEventData
function UGA_Seed_ReflectiveImage_C:K2_ActivateAbilityFromEvent(EventData) end
---@param EntryPoint int32
function UGA_Seed_ReflectiveImage_C:ExecuteUbergraph_GA_Seed_ReflectiveImage(EntryPoint) end


