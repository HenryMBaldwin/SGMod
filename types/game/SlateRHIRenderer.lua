---@meta

---@class FSlatePostSettings
---@field bEnabled boolean
---@field Resolution ESlatePostResolution
---@field PostProcessorClass TSubclassOf<USlatePostBufferProcessor>
---@field PathToSlatePostRT FString
---@field CachedSlatePostRT UTextureRenderTarget2D
local FSlatePostSettings = {}



---@class USlateFXSubsystem : USlateFXBaseSubsystem
local USlateFXSubsystem = {}


---@class USlateFontBlueprintLibrary : UObject
local USlateFontBlueprintLibrary = {}

---@param FontObject UObject
---@param FontMaterial UObject
---@param OutlineSettings FFontOutlineSettings
---@param TypefaceFontName FName
---@param Size float
---@param LetterSpacing int32
---@param SkewAmount float
---@param bForceMonospaced boolean
---@param bMaterialIsStencil boolean
---@param MonospacedWidth float
function USlateFontBlueprintLibrary:MakeSlateFontInfo(FontObject, FontMaterial, OutlineSettings, TypefaceFontName, Size, LetterSpacing, SkewAmount, bForceMonospaced, bMaterialIsStencil, MonospacedWidth) end


---@class USlateRHIRendererSettings : UDeveloperSettings
---@field SlatePostSettings TMap<ESlatePostRT, FSlatePostSettings>
local USlateRHIRendererSettings = {}

---@param InPostBufferBit ESlatePostRT
function USlateRHIRendererSettings:GetSlatePostSetting(InPostBufferBit) end
---@param InPostBufferBit ESlatePostRT
function USlateRHIRendererSettings:GetMutableSlatePostSetting(InPostBufferBit) end


