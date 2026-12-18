---@meta

---@class FLineStripScribbleNode : FScribbleNode
---@field LineStrips TArray<FScribbleLineStrip>
local FLineStripScribbleNode = {}



---@class FScribbleGraph
local FScribbleGraph = {}


---@class FScribbleLineStrip
---@field Vertices TArray<FVector2f>
---@field Thickness float
---@field Color FLinearColor
local FScribbleLineStrip = {}



---@class FScribbleNode
---@field Type EScribbleNodeType::Type
---@field Guid FGuid
---@field Anchor FName
---@field position FVector2f
---@field RelativePosition FVector2f
---@field Size FVector2f
local FScribbleNode = {}



---@class UScribbleEditorSettings : UDeveloperSettings
local UScribbleEditorSettings = {}


