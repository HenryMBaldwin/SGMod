---@meta

---@class ABP_Run_GameMode_C : ANG_Run_GameMode
---@field UberGraphFrame FPointerToUberGraphFrame
---@field DefaultSceneRoot USceneComponent
---@field AvailableActorsForInsightBuff TArray<AActor>
---@field SelectedActorsForInsightBuff TArray<AActor>
---@field NumberOfInsights int32
---@field Selected int32
---@field ChallengeRoomIndexes TArray<int32>
---@field BannedRulesets TArray<TSoftClassPtr<AActor>>
local ABP_Run_GameMode_C = {}

---@param ItemToFind TSoftClassPtr<AActor>
---@param IsBanned boolean
function ABP_Run_GameMode_C:IsRulesetBanned(ItemToFind, IsBanned) end
---@param RulesetSoftRef TSoftClassPtr<AActor>
function ABP_Run_GameMode_C:AddRulesetBan(RulesetSoftRef) end
function ABP_Run_GameMode_C:ReceiveBeginPlay() end
---@param EndPlayReason EEndPlayReason::Type
function ABP_Run_GameMode_C:ReceiveEndPlay(EndPlayReason) end
---@param CurrentLevel FNG_LevelLoadingData
function ABP_Run_GameMode_C:OnLevelStarted_Event(CurrentLevel) end
---@param Spawner UNG_EnemySpawnerComponent
---@param Enemy ANG_NonPlayable_Character
function ABP_Run_GameMode_C:OnEnemySpawned(Spawner, Enemy) end
---@param NPC ANG_NonPlayable_Character
function ABP_Run_GameMode_C:ApplyEffect(NPC) end
---@param NPC ANG_NonPlayable_Character
---@param Target AActor
function ABP_Run_GameMode_C:OnNPCAggroed(NPC, Target) end
---@param NPC ANG_NonPlayable_Character
function ABP_Run_GameMode_C:WaitForAggro(NPC) end
---@param Actor AActor
function ABP_Run_GameMode_C:RemoveSelectedActor(Actor) end
---@param NPC ANG_NonPlayable_Character
---@param Target AActor
function ABP_Run_GameMode_C:OnNPCAggroed_Event(NPC, Target) end
---@param CurrentLevel FNG_LevelLoadingData
---@param NextLevel FNG_LevelLoadingData
function ABP_Run_GameMode_C:OnLevelPreLoad_Event(CurrentLevel, NextLevel) end
function ABP_Run_GameMode_C:ClearLists() end
---@param EntryPoint int32
function ABP_Run_GameMode_C:ExecuteUbergraph_BP_Run_GameMode(EntryPoint) end


