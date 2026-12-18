---@meta

---@class UW_StaticEnemySpawn_C : UNG_EditorStaticEnemySpawnWidget
---@field UberGraphFrame FPointerToUberGraphFrame
---@field PlayerText UTextBlock
local UW_StaticEnemySpawn_C = {}

---@param NewPlayerActivationCount int32
function UW_StaticEnemySpawn_C:SetPlayerActivationCount(NewPlayerActivationCount) end
---@param EntryPoint int32
function UW_StaticEnemySpawn_C:ExecuteUbergraph_W_StaticEnemySpawn(EntryPoint) end


