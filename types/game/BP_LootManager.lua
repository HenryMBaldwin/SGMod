---@meta

---@class ABP_LootManager_C : ANG_LootManager
---@field DefaultSceneRoot USceneComponent
local ABP_LootManager_C = {}

---@param CombinedProgTags FGameplayTagContainer
function ABP_LootManager_C:GetAllPlayersProgressionTags(CombinedProgTags) end
---@param Target ANG_Character
function ABP_LootManager_C:GetSpawnTransform(Target) end
---@param Actor ANG_NonPlayable_Character
function ABP_LootManager_C:TrySpawnLootFromEnemy(Actor) end


