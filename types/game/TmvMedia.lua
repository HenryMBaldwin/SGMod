---@meta

---@class FTmvMediaEncoderOptions
---@field bEnableColorManagement boolean
---@field DestinationColorSpace ETextureColorSpace
---@field DestinationEncoding ETmvMediaEncoderEncoding
---@field ReferenceWhite ETmvMediaEncoderReferenceWhite
---@field YuvMatrix ETmvMediaEncoderColorMatrix
---@field YuvMatrixRange ETmvMediaEncoderColorMatrixRange
local FTmvMediaEncoderOptions = {}



---@class FTmvMediaFrameProducerTrackInfo
---@field FrameRate FFrameRate
---@field Duration FTimespan
local FTmvMediaFrameProducerTrackInfo = {}



---@class FTmvMediaTranscodeJobSettings
---@field InputSource ETmvMediaTranscodeInputSource
---@field InputPath FFilePath
---@field FrameRate FFrameRate
---@field InputMediaSource TSoftObjectPtr<UMediaSource>
---@field bEnableStartTimecodeOverride boolean
---@field StartTimecodeOverride FTimecode
---@field OutputFormat ETmvMediaTranscodeOutputFormat
---@field Muxer FTmvMediaTranscodeMuxerSettings
---@field OutputPath FDirectoryPath
---@field OutputBaseName FString
---@field ZeroPadFrameNumbers int32
---@field bMakeOutputAsset boolean
---@field OutputAssetDirectory FDirectoryPath
---@field bEnableMipMapping boolean
---@field bUseMediaPlayer boolean
---@field NumProducerThreads int32
local FTmvMediaTranscodeJobSettings = {}



---@class FTmvMediaTranscodeListItem
---@field ID FGuid
---@field Name FString
---@field Settings FTmvMediaTranscodeJobSettings
---@field EncoderOptions FInstancedStruct
local FTmvMediaTranscodeListItem = {}



---@class FTmvMediaTranscodeMuxerSettings
---@field Name FName
local FTmvMediaTranscodeMuxerSettings = {}



---@class FTmvMediaTranscodingJobStats
---@field StartTime double
---@field StopTime double
---@field ProcessedFrame int32
---@field TotalFramesToProcess int32
local FTmvMediaTranscodingJobStats = {}



---@class UTmvMediaContainerTranscodeMuxer : UTmvMediaTranscodeMuxer
local UTmvMediaContainerTranscodeMuxer = {}


---@class UTmvMediaFileSequenceFrameProducer : UTmvMediaFrameProducer
local UTmvMediaFileSequenceFrameProducer = {}


---@class UTmvMediaFileSequenceTranscodeMuxer : UTmvMediaTranscodeMuxer
local UTmvMediaFileSequenceTranscodeMuxer = {}


---@class UTmvMediaFrameConverter : UTmvMediaTranscodeStage
local UTmvMediaFrameConverter = {}


---@class UTmvMediaFrameEncoder : UTmvMediaTranscodeStage
local UTmvMediaFrameEncoder = {}


---@class UTmvMediaFrameProducer : UTmvMediaTranscodeStage
local UTmvMediaFrameProducer = {}


---@class UTmvMediaPlayerFrameProducer : UTmvMediaFrameProducer
---@field MediaPlayer UMediaPlayer
---@field MediaTexture UMediaTexture
---@field MediaSource UMediaSource
local UTmvMediaPlayerFrameProducer = {}

function UTmvMediaPlayerFrameProducer:OnMediaTrackChanged() end
function UTmvMediaPlayerFrameProducer:OnMediaSuspended() end
function UTmvMediaPlayerFrameProducer:OnMediaSeekCompleted() end
function UTmvMediaPlayerFrameProducer:OnMediaResumed() end
---@param InURL FString
function UTmvMediaPlayerFrameProducer:OnMediaOpenFailed(InURL) end
---@param InURL FString
function UTmvMediaPlayerFrameProducer:OnMediaOpened(InURL) end
function UTmvMediaPlayerFrameProducer:OnMediaEndReached() end
function UTmvMediaPlayerFrameProducer:OnMediaClosed() end
function UTmvMediaPlayerFrameProducer:OnMediaBufferingCompleted() end
function UTmvMediaPlayerFrameProducer:OnMediaBuffering() end


---@class UTmvMediaTestFrameEncoder : UTmvMediaFrameEncoder
local UTmvMediaTestFrameEncoder = {}


---@class UTmvMediaTestTranscodeMuxer : UTmvMediaTranscodeMuxer
local UTmvMediaTestTranscodeMuxer = {}


---@class UTmvMediaTmvFrameEncoder : UTmvMediaFrameEncoder
---@field ContainerMuxer UTmvMediaContainerTranscodeMuxer
local UTmvMediaTmvFrameEncoder = {}



---@class UTmvMediaTranscodeCommandlet : UCommandlet
local UTmvMediaTranscodeCommandlet = {}


---@class UTmvMediaTranscodeJob : UObject
---@field Settings FTmvMediaTranscodeJobSettings
---@field Stages TArray<UTmvMediaTranscodeStage>
---@field ID FGuid
local UTmvMediaTranscodeJob = {}



---@class UTmvMediaTranscodeList : UObject
---@field Items TArray<FTmvMediaTranscodeListItem>
local UTmvMediaTranscodeList = {}



---@class UTmvMediaTranscodeMuxer : UTmvMediaTranscodeStage
local UTmvMediaTranscodeMuxer = {}


---@class UTmvMediaTranscodeStage : UObject
local UTmvMediaTranscodeStage = {}


