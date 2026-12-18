---@meta

---@class UGlobalConfigurationDataBlueprintLibrary : UBlueprintFunctionLibrary
local UGlobalConfigurationDataBlueprintLibrary = {}

---@param EntryName FString
---@param DefaultValue FText
function UGlobalConfigurationDataBlueprintLibrary:GetConfigDataTextWithDefault(EntryName, DefaultValue) end
---@param EntryName FString
---@param ValueOut FText
function UGlobalConfigurationDataBlueprintLibrary:GetConfigDataText(EntryName, ValueOut) end
---@param EntryName FString
---@param StructType UScriptStruct
---@param ValueOut FInstancedStruct
function UGlobalConfigurationDataBlueprintLibrary:GetConfigDataStruct(EntryName, StructType, ValueOut) end
---@param EntryName FString
---@param DefaultValue FString
function UGlobalConfigurationDataBlueprintLibrary:GetConfigDataStringWithDefault(EntryName, DefaultValue) end
---@param EntryName FString
---@param ValueOut FString
function UGlobalConfigurationDataBlueprintLibrary:GetConfigDataString(EntryName, ValueOut) end
---@param EntryName FString
---@param ValueInOut UObject
function UGlobalConfigurationDataBlueprintLibrary:GetConfigDataObject(EntryName, ValueInOut) end
---@param EntryName FString
---@param DefaultValue int32
function UGlobalConfigurationDataBlueprintLibrary:GetConfigDataIntWithDefault(EntryName, DefaultValue) end
---@param EntryName FString
---@param ValueOut int32
function UGlobalConfigurationDataBlueprintLibrary:GetConfigDataInt(EntryName, ValueOut) end
---@param EntryName FString
---@param DefaultValue float
function UGlobalConfigurationDataBlueprintLibrary:GetConfigDataFloatWithDefault(EntryName, DefaultValue) end
---@param EntryName FString
---@param ValueOut float
function UGlobalConfigurationDataBlueprintLibrary:GetConfigDataFloat(EntryName, ValueOut) end
---@param EntryName FString
---@param bDefaultValue boolean
function UGlobalConfigurationDataBlueprintLibrary:GetConfigDataBoolWithDefault(EntryName, bDefaultValue) end
---@param EntryName FString
---@param bValueOut boolean
function UGlobalConfigurationDataBlueprintLibrary:GetConfigDataBool(EntryName, bValueOut) end


