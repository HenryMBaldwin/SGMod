---@meta

---@class UGA_Player_LevelUp_Client_C : UBP_PassiveGameplayAbility_C
---@field UberGraphFrame FPointerToUberGraphFrame
---@field StatToItem TMap<FGameplayTag, UNG_ItemAsset>
local UGA_Player_LevelUp_Client_C = {}

---@param EventData FGameplayEventData
function UGA_Player_LevelUp_Client_C:K2_ActivateAbilityFromEvent(EventData) end
---@param EntryPoint int32
function UGA_Player_LevelUp_Client_C:ExecuteUbergraph_GA_Player_LevelUp_Client(EntryPoint) end


