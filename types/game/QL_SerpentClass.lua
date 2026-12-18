---@meta

---@class UQL_SerpentClass_C : UNG_QuestLogic
---@field UberGraphFrame FPointerToUberGraphFrame
---@field FlowerTags FGameplayTagContainer
local UQL_SerpentClass_C = {}

---@param GameMode ANG_GameMode
---@param QuestAsset UNG_QuestAsset
---@param CurrentLevel FNG_LevelLoadingData
function UQL_SerpentClass_C:OnGlobalLevelCompleted(GameMode, QuestAsset, CurrentLevel) end
---@param EntryPoint int32
function UQL_SerpentClass_C:ExecuteUbergraph_QL_SerpentClass(EntryPoint) end


