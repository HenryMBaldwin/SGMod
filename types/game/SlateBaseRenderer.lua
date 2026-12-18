---@meta

---@class USlateFXBaseSubsystem : UEngineSubsystem
---@field SlatePostBufferProcessors TMap<ESlatePostRT, USlatePostBufferProcessor>
local USlateFXBaseSubsystem = {}

---@param InPostBufferBit ESlatePostRT
function USlateFXBaseSubsystem:GetSlatePostProcessor(InPostBufferBit) end


---@class USlateFontInfoBlueprintLibrary : UObject
local USlateFontInfoBlueprintLibrary = {}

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
function USlateFontInfoBlueprintLibrary:MakeSlateFontInfo(FontObject, FontMaterial, OutlineSettings, TypefaceFontName, Size, LetterSpacing, SkewAmount, bForceMonospaced, bMaterialIsStencil, MonospacedWidth) end


---@class USlatePostBufferBlur : USlatePostBufferProcessor
---@field GaussianBlurStrength float
local USlatePostBufferBlur = {}



---@class USlatePostBufferProcessor : UObject
local USlatePostBufferProcessor = {}


