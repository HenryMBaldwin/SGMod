---@meta

---@class AMediaPlate : AActor
---@field MediaPlateComponent UMediaPlateComponent
---@field StaticMeshComponent UStaticMeshComponent
---@field bEnableHoldoutComposite boolean
local AMediaPlate = {}

---@param bInEnabled boolean
function AMediaPlate:SetHoldoutCompositeEnabled(bInEnabled) end
function AMediaPlate:IsHoldoutCompositeEnabled() end


---@class FMediaPlateResource
---@field Type EMediaPlateResourceType
---@field ExternalMediaPath FString
---@field MediaAsset TSoftObjectPtr<UMediaSource>
---@field SourcePlaylist TSoftObjectPtr<UMediaPlaylist>
local FMediaPlateResource = {}



---@class FMediaTextureResourceSettings
---@field bEnableGenMips boolean
local FMediaTextureResourceSettings = {}



---@class UMediaPlateAssetUserData : UAssetUserData
local UMediaPlateAssetUserData = {}


---@class UMediaPlateComponent : UActorComponent
---@field bPlayOnOpen boolean
---@field bAutoPlay boolean
---@field bEnableAudio boolean
---@field StartTime float
---@field SoundComponent UMediaSoundComponent
---@field StaticMeshComponent UStaticMeshComponent
---@field Letterboxes TArray<UStaticMeshComponent>
---@field MediaPlateResource FMediaPlateResource
---@field PlaylistIndex int32
---@field CacheSettings FMediaSourceCacheSettings
---@field bIsMediaPlatePlaying boolean
---@field bPlayOnlyWhenVisible boolean
---@field bLoop boolean
---@field VisibleMipsTilesCalculations EMediaTextureVisibleMipsTiles
---@field MipMapBias float
---@field bIsAspectRatioAuto boolean
---@field bEnableMipMapUpscaling boolean
---@field MipLevelToUpscale int32
---@field bAdaptivePoleMipUpscaling boolean
---@field LetterboxAspectRatio float
---@field MeshRange FVector2D
---@field MediaTextures TArray<UMediaTexture>
---@field MediaTextureSettings FMediaTextureResourceSettings
---@field MediaPlayer UMediaPlayer
---@field ExternalMediaSource UMediaSource
---@field ActivePlaylist UMediaPlaylist
local UMediaPlateComponent = {}

---@param bInPlayOnlyWhenVisible boolean
function UMediaPlateComponent:SetPlayOnlyWhenVisible(bInPlayOnlyWhenVisible) end
---@param InMeshRange FVector2D
function UMediaPlateComponent:SetMeshRange(InMeshRange) end
---@param bInLoop boolean
function UMediaPlateComponent:SetLoop(bInLoop) end
---@param AspectRatio float
function UMediaPlateComponent:SetLetterboxAspectRatio(AspectRatio) end
---@param bInIsAspectRatioAuto boolean
function UMediaPlateComponent:SetIsAspectRatioAuto(bInIsAspectRatioAuto) end
---@param bInEnableAudio boolean
function UMediaPlateComponent:SetEnableAudio(bInEnableAudio) end
---@param InMediaSource UMediaSource
function UMediaPlateComponent:SelectMediaSourceAsset(InMediaSource) end
---@param InMediaPlaylist UMediaPlaylist
function UMediaPlateComponent:SelectMediaPlaylistAsset(InMediaPlaylist) end
---@param InFilePath FString
function UMediaPlateComponent:SelectExternalMedia(InFilePath) end
---@param Time FTimespan
function UMediaPlateComponent:Seek(Time) end
function UMediaPlateComponent:Rewind() end
function UMediaPlateComponent:Previous() end
function UMediaPlateComponent:PlayReverse() end
function UMediaPlateComponent:Play() end
function UMediaPlateComponent:Pause() end
---@param InWorldContextObject UObject
---@param InLatentInfo FLatentActionInfo
---@param InTimeout float
---@param bInWaitForTexture boolean
---@param bOutSuccess boolean
function UMediaPlateComponent:OpenLatent(InWorldContextObject, InLatentInfo, InTimeout, bInWaitForTexture, bOutSuccess) end
function UMediaPlateComponent:Open() end
function UMediaPlateComponent:OnMediaSuspended() end
function UMediaPlateComponent:OnMediaResumed() end
---@param DeviceUrl FString
function UMediaPlateComponent:OnMediaOpened(DeviceUrl) end
function UMediaPlateComponent:OnMediaEnd() end
function UMediaPlateComponent:Next() end
function UMediaPlateComponent:IsMediaPlatePlaying() end
---@param InRequestEventState EMediaPlateEventState
function UMediaPlateComponent:IsEventStateChangeAllowed(InRequestEventState) end
function UMediaPlateComponent:GetSelectedMediaSource() end
function UMediaPlateComponent:GetMeshRange() end
---@param Index int32
function UMediaPlateComponent:GetMediaTexture(Index) end
function UMediaPlateComponent:GetMediaPlaylist() end
function UMediaPlateComponent:GetMediaPlayer() end
function UMediaPlateComponent:GetLoop() end
function UMediaPlateComponent:GetLetterboxAspectRatio() end
function UMediaPlateComponent:GetIsAspectRatioAuto() end
function UMediaPlateComponent:Close() end


