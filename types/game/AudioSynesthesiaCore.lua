---@meta

---@class FLKFSNRTAggregateStats
---@field IntegratedLoudness float
---@field GatedLoudness float
local FLKFSNRTAggregateStats = {}



---@class FLKFSNRTChannelData
---@field AggregateStats FLKFSNRTAggregateStats
---@field LoudnessArray TArray<FLKFSNRTResults>
---@field LoudnessInterval FFloatInterval
local FLKFSNRTChannelData = {}



---@class FLKFSNRTResults
---@field Channel int32
---@field Timestamp float
---@field Energy float
---@field Loudness float
---@field ShortTermLoudness float
local FLKFSNRTResults = {}



---@class FLKFSNRTWaveData
---@field bIsSortedChronologically boolean
---@field DurationInSeconds float
---@field ChannelData TMap<int32, FLKFSNRTChannelData>
local FLKFSNRTWaveData = {}



---@class FLKFSResults
---@field Channel int32
---@field Timestamp float
---@field Energy float
---@field Loudness float
---@field ShortTermLoudness float
---@field IntegratedLoudness float
---@field GatedLoudness float
---@field LoudnessRange TOptional<FFloatInterval>
local FLKFSResults = {}



