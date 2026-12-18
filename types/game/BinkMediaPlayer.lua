---@meta

---@class UBinkFunctionLibrary : UBlueprintFunctionLibrary
local UBinkFunctionLibrary = {}

function UBinkFunctionLibrary:BinkLoadingMovie_GetTime() end
function UBinkFunctionLibrary:BinkLoadingMovie_GetDuration() end
function UBinkFunctionLibrary:Bink_DrawOverlays() end


---@class UBinkMediaPlayer : UObject
---@field OnMediaClosed FBinkMediaPlayerOnMediaClosed
---@field OnMediaOpened FBinkMediaPlayerOnMediaOpened
---@field OnMediaReachedEnd FBinkMediaPlayerOnMediaReachedEnd
---@field OnPlaybackSuspended FBinkMediaPlayerOnPlaybackSuspended
---@field Looping boolean
---@field StartImmediately boolean
---@field DelayedOpen boolean
---@field BinkDestinationUpperLeft FVector2D
---@field BinkDestinationLowerRight FVector2D
---@field URL FString
---@field BinkBufferMode EBinkMediaPlayerBinkBufferModes
---@field BinkSoundTrack EBinkMediaPlayerBinkSoundTrack
---@field BinkSoundTrackStart int32
---@field BinkDrawStyle EBinkMediaPlayerBinkDrawStyle
---@field BinkLayerDepth int32
local UBinkMediaPlayer = {}

function UBinkMediaPlayer:SupportsSeeking() end
function UBinkMediaPlayer:SupportsScrubbing() end
---@param Rate float
---@param Unthinned boolean
function UBinkMediaPlayer:SupportsRate(Rate, Unthinned) end
function UBinkMediaPlayer:Stop() end
---@param Rate float
function UBinkMediaPlayer:SetVolume(Rate) end
---@param Rate float
function UBinkMediaPlayer:SetRate(Rate) end
---@param InLooping boolean
function UBinkMediaPlayer:SetLooping(InLooping) end
---@param InTime FTimespan
function UBinkMediaPlayer:Seek(InTime) end
function UBinkMediaPlayer:Rewind() end
function UBinkMediaPlayer:Play() end
function UBinkMediaPlayer:Pause() end
---@param NewUrl FString
function UBinkMediaPlayer:OpenUrl(NewUrl) end
function UBinkMediaPlayer:IsStopped() end
function UBinkMediaPlayer:IsPlaying() end
function UBinkMediaPlayer:IsPaused() end
function UBinkMediaPlayer:IsLooping() end
function UBinkMediaPlayer:IsInitialized() end
function UBinkMediaPlayer:IsGotoing() end
function UBinkMediaPlayer:GetUrl() end
function UBinkMediaPlayer:GetTime() end
function UBinkMediaPlayer:GetRate() end
function UBinkMediaPlayer:GetDuration() end
---@param Texture UTexture
---@param tonemap boolean
---@param out_nits int32
---@param Alpha float
---@param srgb_decode boolean
---@param hdr boolean
function UBinkMediaPlayer:Draw(Texture, tonemap, out_nits, Alpha, srgb_decode, hdr) end
function UBinkMediaPlayer:CloseUrl() end
function UBinkMediaPlayer:CanPlay() end
function UBinkMediaPlayer:CanPause() end


---@class UBinkMediaTexture : UTexture
---@field AddressX TextureAddress
---@field AddressY TextureAddress
---@field MediaPlayer UBinkMediaPlayer
---@field PixelFormat EPixelFormat
---@field tonemap boolean
---@field OutputNits float
---@field Alpha float
---@field DecodeSRGB boolean
local UBinkMediaTexture = {}

---@param InMediaPlayer UBinkMediaPlayer
function UBinkMediaTexture:SetMediaPlayer(InMediaPlayer) end
function UBinkMediaTexture:Clear() end


---@class UBinkMoviePlayerSettings : UObject
---@field BinkBufferMode EBinkMoviePlayerBinkBufferModes
---@field BinkSoundTrack EBinkMoviePlayerBinkSoundTrack
---@field BinkSoundTrackStart int32
---@field BinkDestinationUpperLeft FVector2D
---@field BinkDestinationLowerRight FVector2D
---@field BinkPixelFormat EPixelFormat
local UBinkMoviePlayerSettings = {}



