---@meta

---@class ABP_Enemy_Manager_C : ANG_EnemyManager
---@field UberGraphFrame FPointerToUberGraphFrame
---@field DefaultSceneRoot USceneComponent
---@field LevelEnemySpawners TArray<ABP_EnemySpawner_C>
---@field LevelStaticEnemySpawns TArray<ABP_StaticEnemySpawn_C>
---@field LevelEnemies TMap<TSoftClassPtr<ANG_NonPlayable_Character>, int32>
---@field TotalLevelBlood double
---@field LevelTargetBlood double
local ABP_Enemy_Manager_C = {}

function ABP_Enemy_Manager_C:SetEnemyBloodScalars() end
---@param TotalStaticBlood float
function ABP_Enemy_Manager_C:InitStaticSpawns(TotalStaticBlood) end
---@param TotalSpawnerBlood double
function ABP_Enemy_Manager_C:InitSpawners(TotalSpawnerBlood) end
---@param Spawner ABP_EnemySpawner_C
function ABP_Enemy_Manager_C:SetEnemySpawnerParams(Spawner) end
function ABP_Enemy_Manager_C:OnSpawnerParametersChanged() end
---@param DeltaSeconds float
function ABP_Enemy_Manager_C:ReceiveTick(DeltaSeconds) end
---@param CurrentLevel FNG_LevelLoadingData
---@param NextLevel FNG_LevelLoadingData
function ABP_Enemy_Manager_C:K2_HandleLevelPreLoad(CurrentLevel, NextLevel) end
function ABP_Enemy_Manager_C:InitSpawns() end
---@param EntryPoint int32
function ABP_Enemy_Manager_C:ExecuteUbergraph_BP_Enemy_Manager(EntryPoint) end


