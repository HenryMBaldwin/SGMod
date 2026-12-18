---@meta

---@class FLogCategoryStateChangeCommandMessage
---@field NewState FLogCategoryVerbosity
local FLogCategoryStateChangeCommandMessage = {}



---@class FLogCategoryStateChangeResponseMessage
---@field InstanceID FGuid
---@field NewState FLogCategoryVerbosity
local FLogCategoryStateChangeResponseMessage = {}



---@class FLogCategoryStatusQueryMessage
---@field Categories TArray<FLogCategoryVerbosity>
local FLogCategoryStatusQueryMessage = {}



---@class FLogCategoryStatusQueryResponseMessage
---@field InstanceID FGuid
---@field bUsingVerbosityFilterWhenRecording boolean
---@field Categories TArray<FLogCategoryVerbosity>
local FLogCategoryStatusQueryResponseMessage = {}



---@class FLogCategoryVerbosity
---@field CategoryName FName
---@field Verbosity uint8
local FLogCategoryVerbosity = {}



---@class FVLogExtensionSessionData
local FVLogExtensionSessionData = {}


---@class FVerbosityFilteringStateChangeCommandMessage
---@field bEnableFiltering boolean
local FVerbosityFilteringStateChangeCommandMessage = {}



---@class FVerbosityFilteringStateChangeResponseMessage
---@field InstanceID FGuid
---@field bFilteringEnabled boolean
local FVerbosityFilteringStateChangeResponseMessage = {}



