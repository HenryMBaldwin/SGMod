---@meta

---@class UTraceUtilLibrary : UBlueprintFunctionLibrary
local UTraceUtilLibrary = {}

---@param Name FString
---@param bShowUI boolean
function UTraceUtilLibrary:TraceScreenshot(Name, bShowUI) end
---@param Name FString
function UTraceUtilLibrary:TraceMarkRegionStart(Name) end
---@param Name FString
function UTraceUtilLibrary:TraceMarkRegionEnd(Name) end
---@param Name FString
function UTraceUtilLibrary:TraceBookmark(Name) end
---@param ChannelName FString
---@param Enabled boolean
function UTraceUtilLibrary:ToggleChannel(ChannelName, Enabled) end
function UTraceUtilLibrary:StopTracing() end
---@param Filename FString
---@param Channels TArray<FString>
function UTraceUtilLibrary:StartTraceToFile(Filename, Channels) end
---@param Target FString
---@param Channels TArray<FString>
function UTraceUtilLibrary:StartTraceSendTo(Target, Channels) end
function UTraceUtilLibrary:ResumeTracing() end
function UTraceUtilLibrary:PauseTracing() end
function UTraceUtilLibrary:IsTracing() end
---@param ChannelName FString
function UTraceUtilLibrary:IsChannelEnabled(ChannelName) end
function UTraceUtilLibrary:GetEnabledChannels() end
function UTraceUtilLibrary:GetAllChannels() end


