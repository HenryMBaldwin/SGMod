---@meta

---@class UMovieGraphMP4EncoderNode : UMovieGraphVideoOutputNode
---@field bOverride_EncodingRateControl boolean
---@field bOverride_AverageBitrateInMbps boolean
---@field bOverride_MaxBitrateInMbps boolean
---@field bOverride_ConstantRateFactor boolean
---@field bOverride_EncodingProfile boolean
---@field bOverride_EncodingLevel boolean
---@field bOverride_bIncludeAudio boolean
---@field bOverride_OCIOConfiguration boolean
---@field bOverride_OCIOContext boolean
---@field bOverride_bEnableBurnIn boolean
---@field bOverride_BurnInClass boolean
---@field bOverride_bCompositeOntoFinalImage boolean
---@field bOverride_BurnInFileNameFormat boolean
---@field EncodingRateControl EMoviePipelineMP4EncodeRateControlMode
---@field AverageBitrateInMbps float
---@field MaxBitrateInMbps float
---@field ConstantRateFactor int32
---@field EncodingProfile EMoviePipelineMP4EncodeProfile
---@field EncodingLevel EMoviePipelineMP4EncodeLevel
---@field bIncludeAudio boolean
---@field OCIOConfiguration FOpenColorIODisplayConfiguration
---@field OCIOContext TMap<FString, FString>
---@field bEnableBurnIn boolean
---@field BurnInClass FSoftClassPath
---@field bCompositeOntoFinalImage boolean
---@field BurnInFileNameFormat FString
local UMovieGraphMP4EncoderNode = {}



---@class UMoviePipelineMP4EncoderOutput : UMoviePipelineVideoOutputBase
---@field EncodingRateControl EMoviePipelineMP4EncodeRateControlMode
---@field AverageBitrateInMbps float
---@field MaxBitrateInMbps float
---@field ConstantRateFactor int32
---@field EncodingProfile EMoviePipelineMP4EncodeProfile
---@field EncodingLevel EMoviePipelineMP4EncodeLevel
---@field bIncludeAudio boolean
local UMoviePipelineMP4EncoderOutput = {}



