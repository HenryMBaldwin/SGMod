---@meta

---@class ACameraRig_Crane : AActor
---@field CranePitch float
---@field CraneYaw float
---@field CraneArmLength float
---@field bLockMountPitch boolean
---@field bLockMountYaw boolean
---@field TransformComponent USceneComponent
---@field CraneYawControl USceneComponent
---@field CranePitchControl USceneComponent
---@field CraneCameraMount USceneComponent
local ACameraRig_Crane = {}



---@class ACameraRig_Rail : AActor
---@field CurrentPositionOnRail float
---@field bLockOrientationToRail boolean
---@field TransformComponent USceneComponent
---@field RailSplineComponent USplineComponent
---@field RailCameraMount USceneComponent
local ACameraRig_Rail = {}

function ACameraRig_Rail:GetRailSplineComponent() end


---@class ACineCameraActor : ACameraActor
---@field LookatTrackingSettings FCameraLookatTrackingSettings
local ACineCameraActor = {}

function ACineCameraActor:GetCineCameraComponent() end


---@class FCameraFilmbackSettings
---@field SensorWidth float
---@field SensorHeight float
---@field SensorHorizontalOffset float
---@field SensorVerticalOffset float
---@field SensorAspectRatio float
local FCameraFilmbackSettings = {}



---@class FCameraFocusSettings
---@field FocusMethod ECameraFocusMethod
---@field ManualFocusDistance float
---@field TrackingFocusSettings FCameraTrackingFocusSettings
---@field bSmoothFocusChanges boolean
---@field FocusSmoothingInterpSpeed float
---@field FocusOffset float
local FCameraFocusSettings = {}



---@class FCameraLensSettings
---@field MinFocalLength float
---@field MaxFocalLength float
---@field MinFStop float
---@field MaxFStop float
---@field MinimumFocusDistance float
---@field SqueezeFactor float
---@field DiaphragmBladeCount int32
local FCameraLensSettings = {}



---@class FCameraLookatTrackingSettings
---@field bEnableLookAtTracking boolean
---@field bDrawDebugLookAtTrackingPosition boolean
---@field LookAtTrackingInterpSpeed float
---@field ActorToTrack TSoftObjectPtr<AActor>
---@field RelativeOffset FVector
---@field bAllowRoll boolean
local FCameraLookatTrackingSettings = {}



---@class FCameraTrackingFocusSettings
---@field ActorToTrack TSoftObjectPtr<AActor>
---@field RelativeOffset FVector
---@field bDrawDebugTrackingFocusPoint boolean
local FCameraTrackingFocusSettings = {}



---@class FNamedFilmbackPreset
---@field Name FString
---@field DisplayName FText
---@field FilmbackSettings FCameraFilmbackSettings
local FNamedFilmbackPreset = {}



---@class FNamedLensPreset
---@field Name FString
---@field LensSettings FCameraLensSettings
local FNamedLensPreset = {}



---@class FNamedPlateCropPreset
---@field Name FString
---@field CropSettings FPlateCropSettings
local FNamedPlateCropPreset = {}



---@class FPlateCropSettings
---@field AspectRatio float
local FPlateCropSettings = {}



---@class UCineCameraComponent : UCameraComponent
---@field FilmbackSettings FCameraFilmbackSettings
---@field Filmback FCameraFilmbackSettings
---@field LensSettings FCameraLensSettings
---@field FocusSettings FCameraFocusSettings
---@field CropSettings FPlateCropSettings
---@field CurrentFocalLength float
---@field CurrentAperture float
---@field CurrentFocusDistance float
---@field ExposureMethod ECameraExposureMethod
---@field bOverride_CustomNearClippingPlane boolean
---@field CustomNearClippingPlane float
---@field FilmbackPresets TArray<FNamedFilmbackPreset>
---@field LensPresets TArray<FNamedLensPreset>
---@field DefaultFilmbackPresetName FString
---@field DefaultFilmbackPreset FString
---@field DefaultLensPresetName FString
---@field DefaultLensFocalLength float
---@field DefaultLensFStop float
local UCineCameraComponent = {}

---@param NewLensSettings FCameraLensSettings
function UCineCameraComponent:SetLensSettings(NewLensSettings) end
---@param InPresetName FString
function UCineCameraComponent:SetLensPresetByName(InPresetName) end
---@param NewFocusSettings FCameraFocusSettings
function UCineCameraComponent:SetFocusSettings(NewFocusSettings) end
---@param InPresetName FString
function UCineCameraComponent:SetFilmbackPresetByName(InPresetName) end
---@param NewFilmback FCameraFilmbackSettings
function UCineCameraComponent:SetFilmback(NewFilmback) end
---@param NewCustomNearClippingPlane float
function UCineCameraComponent:SetCustomNearClippingPlane(NewCustomNearClippingPlane) end
---@param InFocalLength float
function UCineCameraComponent:SetCurrentFocalLength(InFocalLength) end
---@param NewCurrentAperture float
function UCineCameraComponent:SetCurrentAperture(NewCurrentAperture) end
---@param NewCropSettings FPlateCropSettings
function UCineCameraComponent:SetCropSettings(NewCropSettings) end
---@param InPresetName FString
function UCineCameraComponent:SetCropPresetByName(InPresetName) end
function UCineCameraComponent:GetVerticalProjectionOffset() end
function UCineCameraComponent:GetVerticalFieldOfView() end
function UCineCameraComponent:GetLensPresetsCopy() end
function UCineCameraComponent:GetLensPresetName() end
function UCineCameraComponent:GetHorizontalProjectionOffset() end
function UCineCameraComponent:GetHorizontalFieldOfView() end
function UCineCameraComponent:GetFilmbackPresetsCopy() end
function UCineCameraComponent:GetFilmbackPresetName() end
function UCineCameraComponent:GetDefaultFilmbackPresetName() end
function UCineCameraComponent:GetCropPresetName() end


---@class UCineCameraSettings : UDeveloperSettings
---@field DefaultLensPresetName FString
---@field DefaultLensFocalLength float
---@field DefaultLensFStop float
---@field LensPresets TArray<FNamedLensPreset>
---@field DefaultFilmbackPreset FString
---@field FilmbackPresets TArray<FNamedFilmbackPreset>
---@field DefaultCropPresetName FString
---@field CropPresets TArray<FNamedPlateCropPreset>
local UCineCameraSettings = {}

---@param InLensPresets TArray<FNamedLensPreset>
function UCineCameraSettings:SetLensPresets(InLensPresets) end
---@param InFilmbackPresets TArray<FNamedFilmbackPreset>
function UCineCameraSettings:SetFilmbackPresets(InFilmbackPresets) end
---@param InDefaultLensPresetName FString
function UCineCameraSettings:SetDefaultLensPresetName(InDefaultLensPresetName) end
---@param InDefaultLensFStop float
function UCineCameraSettings:SetDefaultLensFStop(InDefaultLensFStop) end
---@param InDefaultLensFocalLength float
function UCineCameraSettings:SetDefaultLensFocalLength(InDefaultLensFocalLength) end
---@param InDefaultFilmbackPreset FString
function UCineCameraSettings:SetDefaultFilmbackPreset(InDefaultFilmbackPreset) end
---@param InDefaultCropPresetName FString
function UCineCameraSettings:SetDefaultCropPresetName(InDefaultCropPresetName) end
---@param InCropPresets TArray<FNamedPlateCropPreset>
function UCineCameraSettings:SetCropPresets(InCropPresets) end
function UCineCameraSettings:GetLensPresetNames() end
---@param PresetName FString
---@param LensSettings FCameraLensSettings
function UCineCameraSettings:GetLensPresetByName(PresetName, LensSettings) end
function UCineCameraSettings:GetFilmbackPresetNames() end
---@param PresetName FString
---@param FilmbackSettings FCameraFilmbackSettings
function UCineCameraSettings:GetFilmbackPresetByName(PresetName, FilmbackSettings) end
function UCineCameraSettings:GetCropPresetNames() end
---@param PresetName FString
---@param CropSettings FPlateCropSettings
function UCineCameraSettings:GetCropPresetByName(PresetName, CropSettings) end
function UCineCameraSettings:GetCineCameraSettings() end


