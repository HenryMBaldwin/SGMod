---@meta

---@class UQL_LordMalvo_C : UNG_QuestLogic
---@field UberGraphFrame FPointerToUberGraphFrame
---@field ChanceToFindBeforeStartingQuest double
---@field ChanceToFindWithCompletedPart double
local UQL_LordMalvo_C = {}

---@param Part FGameplayTag
function UQL_LordMalvo_C:EligibleForPartCompletion(Part) end
---@param GameMode ANG_GameMode
---@param QuestAsset UNG_QuestAsset
---@param CurrentLevel FNG_LevelLoadingData
---@param PlayerState ANG_PlayerState
---@param Part FGameplayTag
function UQL_LordMalvo_C:OnPerPlayerLevelCompletedForActivePart(GameMode, QuestAsset, CurrentLevel, PlayerState, Part) end
---@param GameMode ANG_GameMode
---@param QuestAsset UNG_QuestAsset
---@param CurrentLevel FNG_LevelLoadingData
function UQL_LordMalvo_C:OnGlobalLevelCompleted(GameMode, QuestAsset, CurrentLevel) end
---@param GameMode ANG_GameMode
function UQL_LordMalvo_C:TryQueueMalvoSpecialLevel(GameMode) end
---@param EntryPoint int32
function UQL_LordMalvo_C:ExecuteUbergraph_QL_LordMalvo(EntryPoint) end


