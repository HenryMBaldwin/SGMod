---@meta

---@class FSharedImageConstRefBlueprint
local FSharedImageConstRefBlueprint = {}


---@class USharedImageConstRefBlueprintFns : UObject
local USharedImageConstRefBlueprintFns = {}

---@param Image FSharedImageConstRefBlueprint
function USharedImageConstRefBlueprintFns:IsValid(Image) end
---@param Image FSharedImageConstRefBlueprint
function USharedImageConstRefBlueprintFns:GetWidth(Image) end
---@param Image FSharedImageConstRefBlueprint
function USharedImageConstRefBlueprintFns:GetSize(Image) end
---@param Image FSharedImageConstRefBlueprint
---@param X int32
---@param Y int32
---@param bValid boolean
function USharedImageConstRefBlueprintFns:GetPixelValue(Image, X, Y, bValid) end
---@param Image FSharedImageConstRefBlueprint
---@param X int32
---@param Y int32
---@param bValid boolean
---@param FailureColor FLinearColor
function USharedImageConstRefBlueprintFns:GetPixelLinearColor(Image, X, Y, bValid, FailureColor) end
---@param Image FSharedImageConstRefBlueprint
function USharedImageConstRefBlueprintFns:GetHeight(Image) end


