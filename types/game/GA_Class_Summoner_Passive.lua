---@meta

---@class UGA_Class_Summoner_Passive_C : UBP_PassiveGameplayAbility_C
---@field UberGraphFrame FPointerToUberGraphFrame
---@field EnemyArray TArray<ANG_NonPlayable_Character>
---@field TimerHandle FTimerHandle
---@field SpawnActions TArray<UNG_SpawnEnemySafeAsyncAction>
local UGA_Class_Summoner_Passive_C = {}

function UGA_Class_Summoner_Passive_C:CleanupOldSpawns() end
function UGA_Class_Summoner_Passive_C:CleanupEnemies() end
---@param Enemy ANG_NonPlayable_Character
function UGA_Class_Summoner_Passive_C:DidNotSpawn_0B28508948D784CC8A3A12A473F962B2(Enemy) end
---@param Enemy ANG_NonPlayable_Character
function UGA_Class_Summoner_Passive_C:Success_0B28508948D784CC8A3A12A473F962B2(Enemy) end
function UGA_Class_Summoner_Passive_C:K2_ActivateAbility() end
---@param bWasCancelled boolean
function UGA_Class_Summoner_Passive_C:K2_OnEndAbility(bWasCancelled) end
function UGA_Class_Summoner_Passive_C:SummonPygmy() end
function UGA_Class_Summoner_Passive_C:K2_OnAbilityRemoved() end
---@param EntryPoint int32
function UGA_Class_Summoner_Passive_C:ExecuteUbergraph_GA_Class_Summoner_Passive(EntryPoint) end


