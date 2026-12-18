---@meta

---@class FMediaCaptureDevice
---@field DisplayName FText
---@field URL FString
local FMediaCaptureDevice = {}



---@class FMediaMetadataItemBPT
---@field LanguageCode FString
---@field MimeType FString
---@field StringData FString
---@field BinaryData TArray<uint8>
local FMediaMetadataItemBPT = {}



---@class FMediaMetadataItemsBPT
---@field Items TArray<FMediaMetadataItemBPT>
local FMediaMetadataItemsBPT = {}



---@class FMediaSoundComponentSpectralData
---@field FrequencyHz float
---@field Magnitude float
local FMediaSoundComponentSpectralData = {}



---@class FMediaSourceCacheSettings
---@field bOverride boolean
---@field TimeToLookAhead float
local FMediaSourceCacheSettings = {}



---@class FMediaSourceColorSettings
---@field EncodingOverride EMediaSourceEncoding
---@field ColorSpaceOverride ETextureColorSpace
---@field RedChromaticityCoordinate FVector2D
---@field GreenChromaticityCoordinate FVector2D
---@field BlueChromaticityCoordinate FVector2D
---@field WhiteChromaticityCoordinate FVector2D
---@field ChromaticAdaptationMethod ETextureChromaticAdaptationMethod
---@field ReferenceWhiteOverride EMediaReferenceWhite
local FMediaSourceColorSettings = {}



---@class IMediaPlayerProxyInterface : IInterface
local IMediaPlayerProxyInterface = {}


---@class IMediaSourceRendererInterface : IInterface
local IMediaSourceRendererInterface = {}


---@class UBaseMediaSource : UMediaSource
---@field PlayerName FName
local UBaseMediaSource = {}



---@class UFileMediaSource : UBaseMediaSource
---@field FilePath FString
---@field PrecacheFile boolean
local UFileMediaSource = {}

---@param Path FString
function UFileMediaSource:SetFilePath(Path) end


---@class UMediaBlueprintFunctionLibrary : UBlueprintFunctionLibrary
local UMediaBlueprintFunctionLibrary = {}

---@param OutDevices TArray<FMediaCaptureDevice>
---@param Filter int32
function UMediaBlueprintFunctionLibrary:EnumerateWebcamCaptureDevices(OutDevices, Filter) end
---@param OutDevices TArray<FMediaCaptureDevice>
---@param Filter int32
function UMediaBlueprintFunctionLibrary:EnumerateVideoCaptureDevices(OutDevices, Filter) end
---@param OutDevices TArray<FMediaCaptureDevice>
---@param Filter int32
function UMediaBlueprintFunctionLibrary:EnumerateAudioCaptureDevices(OutDevices, Filter) end


---@class UMediaComponent : UActorComponent
---@field MediaTexture UMediaTexture
---@field MediaPlayer UMediaPlayer
local UMediaComponent = {}

function UMediaComponent:GetMediaTexture() end
function UMediaComponent:GetMediaPlayer() end


---@class UMediaPlayer : UObject
---@field OnEndReached FMediaPlayerOnEndReached
---@field OnMediaClosed FMediaPlayerOnMediaClosed
---@field OnMediaOpened FMediaPlayerOnMediaOpened
---@field OnMediaOpenFailed FMediaPlayerOnMediaOpenFailed
---@field OnPlaybackResumed FMediaPlayerOnPlaybackResumed
---@field OnPlaybackSuspended FMediaPlayerOnPlaybackSuspended
---@field OnSeekCompleted FMediaPlayerOnSeekCompleted
---@field OnTracksChanged FMediaPlayerOnTracksChanged
---@field OnMetadataChanged FMediaPlayerOnMetadataChanged
---@field OnBufferingStart FMediaPlayerOnBufferingStart
---@field OnBufferingCompleted FMediaPlayerOnBufferingCompleted
---@field CacheAhead FTimespan
---@field CacheBehind FTimespan
---@field CacheBehindGame FTimespan
---@field NativeAudioOut boolean
---@field PlayOnOpen boolean
---@field Shuffle boolean
---@field Loop boolean
---@field Playlist UMediaPlaylist
---@field PlaylistIndex int32
---@field TimeDelay FTimespan
---@field HorizontalFieldOfView float
---@field VerticalFieldOfView float
---@field ViewRotation FRotator
---@field PlayerGuid FGuid
local UMediaPlayer = {}

function UMediaPlayer:SupportsSeeking() end
function UMediaPlayer:SupportsScrubbing() end
---@param Rate float
---@param Unthinned boolean
function UMediaPlayer:SupportsRate(Rate, Unthinned) end
function UMediaPlayer:SupportsPlaybackTimeRange() end
---@param Rotation FRotator
---@param Absolute boolean
function UMediaPlayer:SetViewRotation(Rotation, Absolute) end
---@param Horizontal float
---@param Vertical float
---@param Absolute boolean
function UMediaPlayer:SetViewField(Horizontal, Vertical, Absolute) end
---@param TrackIndex int32
---@param FormatIndex int32
---@param FrameRate float
function UMediaPlayer:SetVideoTrackFrameRate(TrackIndex, FormatIndex, FrameRate) end
---@param TrackType EMediaPlayerTrack
---@param TrackIndex int32
---@param FormatIndex int32
function UMediaPlayer:SetTrackFormat(TrackType, TrackIndex, FormatIndex) end
---@param TimeDelay FTimespan
function UMediaPlayer:SetTimeDelay(TimeDelay) end
---@param Rate float
function UMediaPlayer:SetRate(Rate) end
---@param InTimeRange FFloatInterval
function UMediaPlayer:SetPlaybackTimeRange(InTimeRange) end
---@param Volume float
function UMediaPlayer:SetNativeVolume(Volume) end
---@param Options UMediaSource
function UMediaPlayer:SetMediaOptions(Options) end
---@param Looping boolean
function UMediaPlayer:SetLooping(Looping) end
---@param PlayerName FName
function UMediaPlayer:SetDesiredPlayerName(PlayerName) end
---@param Time FTimespan
function UMediaPlayer:SetBlockOnTime(Time) end
---@param TrackType EMediaPlayerTrack
---@param TrackIndex int32
function UMediaPlayer:SelectTrack(TrackType, TrackIndex) end
---@param Time FTimespan
function UMediaPlayer:Seek(Time) end
---@param Time FTimespan
function UMediaPlayer:Scrub(Time) end
function UMediaPlayer:Rewind() end
function UMediaPlayer:Reopen() end
function UMediaPlayer:Previous() end
function UMediaPlayer:PlayAndSeek() end
function UMediaPlayer:Play() end
function UMediaPlayer:Pause() end
---@param URL FString
function UMediaPlayer:OpenUrl(URL) end
---@param MediaSource UMediaSource
---@param Options FMediaPlayerOptions
function UMediaPlayer:OpenSourceWithOptions(MediaSource, Options) end
---@param WorldContextObject UObject
---@param LatentInfo FLatentActionInfo
---@param MediaSource UMediaSource
---@param Options FMediaPlayerOptions
---@param bSuccess boolean
function UMediaPlayer:OpenSourceLatent(WorldContextObject, LatentInfo, MediaSource, Options, bSuccess) end
---@param MediaSource UMediaSource
function UMediaPlayer:OpenSource(MediaSource) end
---@param InPlaylist UMediaPlaylist
---@param Index int32
function UMediaPlayer:OpenPlaylistIndex(InPlaylist, Index) end
---@param InPlaylist UMediaPlaylist
function UMediaPlayer:OpenPlaylist(InPlaylist) end
---@param FilePath FString
function UMediaPlayer:OpenFile(FilePath) end
function UMediaPlayer:Next() end
function UMediaPlayer:IsReady() end
function UMediaPlayer:IsPreparing() end
function UMediaPlayer:IsPlaying() end
function UMediaPlayer:IsPaused() end
function UMediaPlayer:IsLooping() end
function UMediaPlayer:IsConnecting() end
function UMediaPlayer:IsClosed() end
function UMediaPlayer:IsBuffering() end
function UMediaPlayer:HasError() end
function UMediaPlayer:GetViewRotation() end
---@param TrackIndex int32
---@param FormatIndex int32
function UMediaPlayer:GetVideoTrackType(TrackIndex, FormatIndex) end
---@param TrackIndex int32
---@param FormatIndex int32
function UMediaPlayer:GetVideoTrackFrameRates(TrackIndex, FormatIndex) end
---@param TrackIndex int32
---@param FormatIndex int32
function UMediaPlayer:GetVideoTrackFrameRate(TrackIndex, FormatIndex) end
---@param TrackIndex int32
---@param FormatIndex int32
function UMediaPlayer:GetVideoTrackDimensions(TrackIndex, FormatIndex) end
---@param TrackIndex int32
---@param FormatIndex int32
function UMediaPlayer:GetVideoTrackAspectRatio(TrackIndex, FormatIndex) end
function UMediaPlayer:GetVerticalFieldOfView() end
function UMediaPlayer:GetUrl() end
---@param TrackType EMediaPlayerTrack
---@param TrackIndex int32
function UMediaPlayer:GetTrackLanguage(TrackType, TrackIndex) end
---@param TrackType EMediaPlayerTrack
---@param TrackIndex int32
function UMediaPlayer:GetTrackFormat(TrackType, TrackIndex) end
---@param TrackType EMediaPlayerTrack
---@param TrackIndex int32
function UMediaPlayer:GetTrackDisplayName(TrackType, TrackIndex) end
function UMediaPlayer:GetTimeStamp() end
function UMediaPlayer:GetTimeDelay() end
function UMediaPlayer:GetTime() end
---@param OutRates TArray<FFloatRange>
---@param Unthinned boolean
function UMediaPlayer:GetSupportedRates(OutRates, Unthinned) end
---@param TrackType EMediaPlayerTrack
function UMediaPlayer:GetSelectedTrack(TrackType) end
function UMediaPlayer:GetRate() end
function UMediaPlayer:GetPlaylistIndex() end
function UMediaPlayer:GetPlaylist() end
function UMediaPlayer:GetPlayerName() end
---@param InRangeToGet EMediaTimeRangeBPType
function UMediaPlayer:GetPlaybackTimeRange(InRangeToGet) end
---@param TrackType EMediaPlayerTrack
function UMediaPlayer:GetNumTracks(TrackType) end
---@param TrackType EMediaPlayerTrack
---@param TrackIndex int32
function UMediaPlayer:GetNumTrackFormats(TrackType, TrackIndex) end
function UMediaPlayer:GetMediaName() end
function UMediaPlayer:GetMediaMetadataItems() end
function UMediaPlayer:GetHorizontalFieldOfView() end
function UMediaPlayer:GetDuration() end
function UMediaPlayer:GetDisplayTimeStamp() end
function UMediaPlayer:GetDisplayTime() end
function UMediaPlayer:GetDesiredPlayerName() end
---@param TrackIndex int32
---@param FormatIndex int32
function UMediaPlayer:GetAudioTrackType(TrackIndex, FormatIndex) end
---@param TrackIndex int32
---@param FormatIndex int32
function UMediaPlayer:GetAudioTrackSampleRate(TrackIndex, FormatIndex) end
---@param TrackIndex int32
---@param FormatIndex int32
function UMediaPlayer:GetAudioTrackChannels(TrackIndex, FormatIndex) end
function UMediaPlayer:Close() end
---@param URL FString
function UMediaPlayer:CanPlayUrl(URL) end
---@param MediaSource UMediaSource
function UMediaPlayer:CanPlaySource(MediaSource) end
function UMediaPlayer:CanPause() end


---@class UMediaPlaylist : UObject
---@field Items TArray<UMediaSource>
local UMediaPlaylist = {}

---@param Index int32
---@param Replacement UMediaSource
function UMediaPlaylist:Replace(Index, Replacement) end
---@param Index int32
function UMediaPlaylist:RemoveAt(Index) end
---@param MediaSource UMediaSource
function UMediaPlaylist:Remove(MediaSource) end
function UMediaPlaylist:Num() end
---@param MediaSource UMediaSource
---@param Index int32
function UMediaPlaylist:Insert(MediaSource, Index) end
---@param OutIndex int32
function UMediaPlaylist:GetRandom(OutIndex) end
---@param InOutIndex int32
function UMediaPlaylist:GetPrevious(InOutIndex) end
---@param InOutIndex int32
function UMediaPlaylist:GetNext(InOutIndex) end
---@param Index int32
function UMediaPlaylist:Get(Index) end
---@param URL FString
function UMediaPlaylist:AddUrl(URL) end
---@param FilePath FString
function UMediaPlaylist:AddFile(FilePath) end
---@param MediaSource UMediaSource
function UMediaPlaylist:Add(MediaSource) end


---@class UMediaSoundComponent : USynthComponent
---@field Channels EMediaSoundChannels
---@field DynamicRateAdjustment boolean
---@field RateAdjustmentFactor float
---@field RateAdjustmentRange FFloatRange
---@field MediaPlayer UMediaPlayer
local UMediaSoundComponent = {}

---@param InFrequenciesToAnalyze TArray<float>
---@param InFFTSize EMediaSoundComponentFFTSize
function UMediaSoundComponent:SetSpectralAnalysisSettings(InFrequenciesToAnalyze, InFFTSize) end
---@param NewMediaPlayer UMediaPlayer
function UMediaSoundComponent:SetMediaPlayer(NewMediaPlayer) end
---@param AttackTimeMsec int32
---@param ReleaseTimeMsec int32
function UMediaSoundComponent:SetEnvelopeFollowingsettings(AttackTimeMsec, ReleaseTimeMsec) end
---@param bInSpectralAnalysisEnabled boolean
function UMediaSoundComponent:SetEnableSpectralAnalysis(bInSpectralAnalysisEnabled) end
---@param bInEnvelopeFollowing boolean
function UMediaSoundComponent:SetEnableEnvelopeFollowing(bInEnvelopeFollowing) end
function UMediaSoundComponent:GetSpectralData() end
function UMediaSoundComponent:GetNormalizedSpectralData() end
function UMediaSoundComponent:GetMediaPlayer() end
function UMediaSoundComponent:GetEnvelopeValue() end
---@param OutAttenuationSettings FSoundAttenuationSettings
function UMediaSoundComponent:BP_GetAttenuationSettingsToApply(OutAttenuationSettings) end


---@class UMediaSource : UObject
local UMediaSource = {}

function UMediaSource:Validate() end
---@param Key FName
---@param Value FString
function UMediaSource:SetMediaOptionString(Key, Value) end
---@param Key FName
---@param Value int64
function UMediaSource:SetMediaOptionInt64(Key, Value) end
---@param Key FName
---@param Value float
function UMediaSource:SetMediaOptionFloat(Key, Value) end
---@param Key FName
---@param Value boolean
function UMediaSource:SetMediaOptionBool(Key, Value) end
function UMediaSource:GetUrl() end


---@class UMediaTexture : UTexture
---@field AddressX TextureAddress
---@field AddressY TextureAddress
---@field AutoClear boolean
---@field ClearColor FLinearColor
---@field EnableGenMips boolean
---@field NewStyleOutput boolean
---@field CurrentAspectRatio float
---@field CurrentOrientation MediaTextureOrientation
---@field MediaPlayer UMediaPlayer
local UMediaTexture = {}

function UMediaTexture:UpdateResource() end
---@param NewMediaPlayer UMediaPlayer
function UMediaTexture:SetMediaPlayer(NewMediaPlayer) end
function UMediaTexture:GetWidth() end
function UMediaTexture:GetTextureNumMips() end
function UMediaTexture:GetMediaPlayer() end
function UMediaTexture:GetHeight() end
function UMediaTexture:GetAspectRatio() end


---@class UMediaTimeStampInfo : UObject
---@field Time FTimespan
---@field SequenceIndex int64
local UMediaTimeStampInfo = {}



---@class UPlatformMediaSource : UMediaSource
---@field MediaSource UMediaSource
local UPlatformMediaSource = {}



---@class UStreamMediaSource : UBaseMediaSource
---@field StreamUrl FString
local UStreamMediaSource = {}



---@class UTimeSynchronizableMediaSource : UBaseMediaSource
---@field bUseTimeSynchronization boolean
---@field FrameDelay int32
---@field TimeDelay double
---@field bAutoDetectInput boolean
local UTimeSynchronizableMediaSource = {}



