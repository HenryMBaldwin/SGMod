---@meta

---@class UGA_Blessing_SummonEye_C : UBP_PassiveGameplayAbility_C
---@field UberGraphFrame FPointerToUberGraphFrame
---@field EnemyRef ANG_NonPlayable_Character
local UGA_Blessing_SummonEye_C = {}

---@param Enemy ANG_NonPlayable_Character
function UGA_Blessing_SummonEye_C:DidNotSpawn_5C3880C04D0B7F0B8723BDA1E937AE17(Enemy) end
---@param Enemy ANG_NonPlayable_Character
function UGA_Blessing_SummonEye_C:Success_5C3880C04D0B7F0B8723BDA1E937AE17(Enemy) end
---@param EventData FGameplayEventData
function UGA_Blessing_SummonEye_C:K2_ActivateAbilityFromEvent(EventData) end
---@param EntryPoint int32
function UGA_Blessing_SummonEye_C:ExecuteUbergraph_GA_Blessing_SummonEye(EntryPoint) end


