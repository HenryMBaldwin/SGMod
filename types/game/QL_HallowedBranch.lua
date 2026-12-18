---@meta

---@class UQL_HallowedBranch_C : UNG_QuestLogic
---@field UberGraphFrame FPointerToUberGraphFrame
---@field FlowerTags FGameplayTagContainer
local UQL_HallowedBranch_C = {}

---@param GameMode ANG_GameMode
---@param QuestAsset UNG_QuestAsset
---@param CurrentLevel FNG_LevelLoadingData
function UQL_HallowedBranch_C:OnGlobalLevelCompleted(GameMode, QuestAsset, CurrentLevel) end
---@param EntryPoint int32
function UQL_HallowedBranch_C:ExecuteUbergraph_QL_HallowedBranch(EntryPoint) end


