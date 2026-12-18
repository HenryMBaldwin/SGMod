---@meta

---@class ABP_StaticEnemySpawn_C : ANG_StaticEnemySpawn
---@field UberGraphFrame FPointerToUberGraphFrame
---@field EnemySpawnDistance double
---@field EnemyPossessDistance double
---@field AlwaysRelevant boolean
---@field TeamID ENG_TeamId
---@field SplineActor ANG_Spline_Actor
---@field PlayerCountActivationMax int32
---@field StateTreeOverride UStateTree
---@field BloodValueOverride double
---@field ExcludeFromBloodScaling boolean
---@field EnemyBloodValueScalar double
---@field EnemyRef ANG_NonPlayable_Character
---@field IsReady boolean
---@field HasSpawned boolean
---@field UseSpawnBucket boolean
---@field SpawnBucket TArray<FName>
---@field EnemyToSpawn TSoftClassPtr<ANG_NonPlayable_Character>
---@field CumulativeWeights boolean
---@field FinalSpawnBucket TMap<TSoftClassPtr<ANG_NonPlayable_Character>, float>
---@field FinalBucketWeight float
---@field SoftEnemyRef_EditorReachable TSoftClassPtr<ANG_NonPlayable_Character>
---@field BloodValueBeforeScaling double
local ABP_StaticEnemySpawn_C = {}

---@param EnemyToReplace TSoftClassPtr<ANG_NonPlayable_Character>
---@param ReplacementEnemy TSoftClassPtr<ANG_NonPlayable_Character>
function ABP_StaticEnemySpawn_C:ReplaceEnemy(EnemyToReplace, ReplacementEnemy) end
---@param FulfillsConditions boolean
function ABP_StaticEnemySpawn_C:FulfillsAllSpawnConditions(FulfillsConditions) end
function ABP_StaticEnemySpawn_C:WillSpawn() end
---@param Enemy ANG_NonPlayable_Character
function ABP_StaticEnemySpawn_C:DidNotSpawn_868BB39D44A96037A17DED8F76F40E9B(Enemy) end
---@param Enemy ANG_NonPlayable_Character
function ABP_StaticEnemySpawn_C:Success_868BB39D44A96037A17DED8F76F40E9B(Enemy) end
---@param DeltaSeconds float
function ABP_StaticEnemySpawn_C:ReceiveTick(DeltaSeconds) end
function ABP_StaticEnemySpawn_C:InitSpawn() end
---@param EntryPoint int32
function ABP_StaticEnemySpawn_C:ExecuteUbergraph_BP_StaticEnemySpawn(EntryPoint) end


