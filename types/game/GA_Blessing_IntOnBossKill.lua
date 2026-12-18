---@meta

---@class UGA_Blessing_IntOnBossKill_C : UBP_PassiveGameplayAbility_C
---@field UberGraphFrame FPointerToUberGraphFrame
---@field KilledBosses TArray<TSubclassOf<AActor>>
local UGA_Blessing_IntOnBossKill_C = {}

---@param EventData FGameplayEventData
function UGA_Blessing_IntOnBossKill_C:K2_ActivateAbilityFromEvent(EventData) end
---@param EntryPoint int32
function UGA_Blessing_IntOnBossKill_C:ExecuteUbergraph_GA_Blessing_IntOnBossKill(EntryPoint) end


