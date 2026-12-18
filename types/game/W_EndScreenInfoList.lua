---@meta

---@class UW_EndScreenInfoList_C : UUserWidget
---@field UberGraphFrame FPointerToUberGraphFrame
---@field RichTextBlock_150 URichTextBlock
---@field RichTextBlock URichTextBlock
---@field HealingList UListView
---@field GeneralList UListView
---@field DamageList UListView
---@field RunStats FNG_RunStats
---@field RunInfo FNG_RunInfo
local UW_EndScreenInfoList_C = {}

---@param RunInfo FNG_RunInfo
function UW_EndScreenInfoList_C:GetRunDuration(RunInfo) end
---@param RunStats FNG_RunStats
---@param RunInfo FNG_RunInfo
function UW_EndScreenInfoList_C:Init(RunStats, RunInfo) end
---@param StatName FText
---@param StatValue FText
---@param Target UListView
function UW_EndScreenInfoList_C:AddStat(StatName, StatValue, Target) end
---@param EntryPoint int32
function UW_EndScreenInfoList_C:ExecuteUbergraph_W_EndScreenInfoList(EntryPoint) end


