---@meta

---@class UW_Ping_C : UUserWidget
---@field UberGraphFrame FPointerToUberGraphFrame
---@field SizeBox USizeBox
---@field Image UImage
---@field Owner APawn
---@field DefaultSize double
---@field CurrentSize double
---@field Material UMaterialInterface
---@field DynamicMaterial UMaterialInstanceDynamic
local UW_Ping_C = {}

---@param Scale double
function UW_Ping_C:ScaleUI(Scale) end
---@param PingType Enum_Ping_Types::Type
---@param Color FLinearColor
function UW_Ping_C:SetPingTypeAndColor(PingType, Color) end
---@param EntryPoint int32
function UW_Ping_C:ExecuteUbergraph_W_Ping(EntryPoint) end


