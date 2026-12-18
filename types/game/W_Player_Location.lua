---@meta

---@class UW_Player_Location_C : UUserWidget
---@field UberGraphFrame FPointerToUberGraphFrame
---@field LocationText URichTextBlock
---@field FadeIn UWidgetAnimation
---@field InitTimer FTimerHandle
---@field AttributeComp UNG_PlayerAttributeComponent
---@field TextStorage FText
local UW_Player_Location_C = {}

function UW_Player_Location_C:Construct() end
function UW_Player_Location_C:Destruct() end
---@param OverlappedActor AActor
---@param OtherActor AActor
function UW_Player_Location_C:BeginOverlap(OverlappedActor, OtherActor) end
function UW_Player_Location_C:Init() end
function UW_Player_Location_C:OnInit() end
---@param EntryPoint int32
function UW_Player_Location_C:ExecuteUbergraph_W_Player_Location(EntryPoint) end


