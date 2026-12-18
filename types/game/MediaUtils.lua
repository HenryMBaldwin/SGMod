---@meta

---@class FMediaPlayerInitialTrackLanguageSelection
---@field Video FString
---@field Audio FString
---@field Subtitle FString
---@field Caption FString
local FMediaPlayerInitialTrackLanguageSelection = {}



---@class FMediaPlayerOptions
---@field Tracks FMediaPlayerTrackOptions
---@field TracksByLanguage FMediaPlayerInitialTrackLanguageSelection
---@field TrackSelection EMediaPlayerOptionTrackSelectMode
---@field SeekTime FTimespan
---@field SeekTimeType EMediaPlayerOptionSeekTimeType
---@field PlayOnOpen EMediaPlayerOptionBooleanOverride
---@field Loop EMediaPlayerOptionBooleanOverride
local FMediaPlayerOptions = {}



---@class FMediaPlayerTrackOptions
---@field Audio int32
---@field Caption int32
---@field MetaData int32
---@field Script int32
---@field Subtitle int32
---@field Text int32
---@field Video int32
local FMediaPlayerTrackOptions = {}



