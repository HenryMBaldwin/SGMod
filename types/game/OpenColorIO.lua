---@meta

---@class FOpenColorIOColorConversionSettings
---@field ConfigurationSource UOpenColorIOConfiguration
---@field SourceColorSpace FOpenColorIOColorSpace
---@field DestinationColorSpace FOpenColorIOColorSpace
---@field DestinationDisplayView FOpenColorIODisplayView
---@field DisplayViewDirection EOpenColorIOViewTransformDirection
local FOpenColorIOColorConversionSettings = {}



---@class FOpenColorIOColorSpace
---@field ColorSpaceName FString
---@field FamilyName FString
---@field Description FString
local FOpenColorIOColorSpace = {}



---@class FOpenColorIODisplayConfiguration
---@field bIsEnabled boolean
---@field ColorConfiguration FOpenColorIOColorConversionSettings
local FOpenColorIODisplayConfiguration = {}



---@class FOpenColorIODisplayView
---@field Display FString
---@field View FString
---@field Description FString
local FOpenColorIODisplayView = {}



---@class UOpenColorIOBlueprintLibrary : UBlueprintFunctionLibrary
local UOpenColorIOBlueprintLibrary = {}

---@param WorldContextObject UObject
---@param ConversionSettings FOpenColorIOColorConversionSettings
---@param InputTexture UTexture
---@param OutputRenderTarget UTextureRenderTarget2D
function UOpenColorIOBlueprintLibrary:ApplyColorSpaceTransform(WorldContextObject, ConversionSettings, InputTexture, OutputRenderTarget) end


---@class UOpenColorIOColorTransform : UObject
---@field bIsDisplayViewType boolean
---@field SourceColorSpace FString
---@field DestinationColorSpace FString
---@field Display FString
---@field View FString
---@field DisplayViewDirection EOpenColorIOViewTransformDirection
---@field LookupTextures TArray<UTexture>
local UOpenColorIOColorTransform = {}



---@class UOpenColorIOConfiguration : UObject
---@field DesiredColorSpaces TArray<FOpenColorIOColorSpace>
---@field DesiredDisplayViews TArray<FOpenColorIODisplayView>
---@field Context TMap<FString, FString>
---@field ConfigurationFile FFilePath
---@field ColorTransforms TArray<UOpenColorIOColorTransform>
---@field ConfigHash FString
local UOpenColorIOConfiguration = {}

---@param InFilePath FFilePath
function UOpenColorIOConfiguration:SetConfigurationFile(InFilePath) end
---@param bForce boolean
function UOpenColorIOConfiguration:ReloadExistingColorspaces(bForce) end
function UOpenColorIOConfiguration:GetConfigurationFile() end


---@class UOpenColorIODisplayExtensionWrapper : UObject
local UOpenColorIODisplayExtensionWrapper = {}

---@param IsActiveFunctions TArray<FSceneViewExtensionIsActiveFunctor>
function UOpenColorIODisplayExtensionWrapper:SetSceneExtensionIsActiveFunctions(IsActiveFunctions) end
---@param IsActiveFunction FSceneViewExtensionIsActiveFunctor
function UOpenColorIODisplayExtensionWrapper:SetSceneExtensionIsActiveFunction(IsActiveFunction) end
---@param InDisplayConfiguration FOpenColorIODisplayConfiguration
function UOpenColorIODisplayExtensionWrapper:SetOpenColorIOConfiguration(InDisplayConfiguration) end
function UOpenColorIODisplayExtensionWrapper:RemoveSceneExtension() end
function UOpenColorIODisplayExtensionWrapper:GetOpenColorIOConfiguration() end
---@param InDisplayConfiguration FOpenColorIODisplayConfiguration
---@param IsActiveFunction FSceneViewExtensionIsActiveFunctor
function UOpenColorIODisplayExtensionWrapper:CreateOpenColorIODisplayExtension(InDisplayConfiguration, IsActiveFunction) end
---@param InDisplayConfiguration FOpenColorIODisplayConfiguration
function UOpenColorIODisplayExtensionWrapper:CreateInGameOpenColorIODisplayExtension(InDisplayConfiguration) end


---@class UOpenColorIOSettings : UDeveloperSettings
---@field bUseLegacyProcessor boolean
---@field bUse32fLUT boolean
---@field bSupportInverseViewTransforms boolean
local UOpenColorIOSettings = {}



