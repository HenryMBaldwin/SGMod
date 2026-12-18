---@meta

---@class UQL_Galesworn_C : UNG_QuestLogic
---@field UberGraphFrame FPointerToUberGraphFrame
---@field EmblemTags FGameplayTagContainer
local UQL_Galesworn_C = {}

---@param GameMode ANG_GameMode
---@param QuestAsset UNG_QuestAsset
---@param CurrentLevel FNG_LevelLoadingData
function UQL_Galesworn_C:OnGlobalLevelCompleted(GameMode, QuestAsset, CurrentLevel) end
---@param EntryPoint int32
function UQL_Galesworn_C:ExecuteUbergraph_QL_Galesworn(EntryPoint) end


