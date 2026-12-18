---@meta

---@class FConsoleVariablesEditorAssetSaveData
---@field CommandName FString
---@field CommandValueAsString FString
---@field CheckedState ECheckBoxState
local FConsoleVariablesEditorAssetSaveData = {}



---@class UConsoleVariablesAsset : UObject
---@field VariableCollectionDescription FString
---@field SavedCommands TArray<FConsoleVariablesEditorAssetSaveData>
local UConsoleVariablesAsset = {}

---@param InVariableCollectionDescription FString
function UConsoleVariablesAsset:SetVariableCollectionDescription(InVariableCollectionDescription) end
---@param Replacement TArray<FConsoleVariablesEditorAssetSaveData>
function UConsoleVariablesAsset:ReplaceSavedCommands(Replacement) end
---@param InCommandString FString
function UConsoleVariablesAsset:RemoveConsoleVariable(InCommandString) end
function UConsoleVariablesAsset:GetVariableCollectionDescription() end
function UConsoleVariablesAsset:GetSavedCommandsCount() end
---@param bOnlyIncludeChecked boolean
function UConsoleVariablesAsset:GetSavedCommandsAsStringArray(bOnlyIncludeChecked) end
---@param bOnlyIncludeChecked boolean
function UConsoleVariablesAsset:GetSavedCommandsAsCommaSeparatedString(bOnlyIncludeChecked) end
function UConsoleVariablesAsset:GetSavedCommands() end
---@param InCommandString FString
---@param OutValue FConsoleVariablesEditorAssetSaveData
---@param SearchCase ESearchCase::Type
function UConsoleVariablesAsset:FindSavedDataByCommandString(InCommandString, OutValue, SearchCase) end
---@param WorldContextObject UObject
---@param bOnlyIncludeChecked boolean
function UConsoleVariablesAsset:ExecuteSavedCommands(WorldContextObject, bOnlyIncludeChecked) end
---@param InAssetToCopy UConsoleVariablesAsset
function UConsoleVariablesAsset:CopyFrom(InAssetToCopy) end
---@param InData FConsoleVariablesEditorAssetSaveData
function UConsoleVariablesAsset:AddOrSetConsoleObjectSavedData(InData) end
---@param InAssetToCopy UConsoleVariablesAsset
function UConsoleVariablesAsset:AddFrom(InAssetToCopy) end


