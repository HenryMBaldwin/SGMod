---@meta

---@class UAutomationUtilsBlueprintLibrary : UBlueprintFunctionLibrary
local UAutomationUtilsBlueprintLibrary = {}

---@param ScreenshotName FString
---@param MaxGlobalError float
---@param MaxLocalError float
---@param MapNameOverride FString
function UAutomationUtilsBlueprintLibrary:TakeGameplayAutomationScreenshot(ScreenshotName, MaxGlobalError, MaxLocalError, MapNameOverride) end
---@param RootPath FString
function UAutomationUtilsBlueprintLibrary:RemoveAutomationMountPoint(RootPath) end
function UAutomationUtilsBlueprintLibrary:FinishAllAssetCompilation() end
---@param RootPath FString
function UAutomationUtilsBlueprintLibrary:AddAutomationMountPoint(RootPath) end


