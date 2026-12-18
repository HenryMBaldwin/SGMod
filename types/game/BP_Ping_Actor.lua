---@meta

---@class ABP_Ping_Actor_C : AActor
---@field UberGraphFrame FPointerToUberGraphFrame
---@field DefaultSceneRoot USceneComponent
---@field PingDuration double
---@field MaxScalarDistance double
---@field PingWidgetClass TSubclassOf<UUserWidget>
---@field UIWidget UW_Ping_C
---@field OwningController APlayerController
---@field ScreenLocation FVector2D
---@field UIScale double
---@field PingSound USoundBase
---@field PingType Enum_Ping_Types::Type
---@field PlaySound boolean
---@field HUDCanvas UCanvasPanel
---@field WidgetCanvasSlot UCanvasPanelSlot
---@field PlayerColor ENG_PlayerColor
local ABP_Ping_Actor_C = {}

function ABP_Ping_Actor_C:ScaleWidgetSize() end
function ABP_Ping_Actor_C:OnRep_PingType() end
---@param DeltaSeconds float
function ABP_Ping_Actor_C:ReceiveTick(DeltaSeconds) end
function ABP_Ping_Actor_C:ReceiveBeginPlay() end
---@param EndPlayReason EEndPlayReason::Type
function ABP_Ping_Actor_C:ReceiveEndPlay(EndPlayReason) end
function ABP_Ping_Actor_C:Init() end
---@param OldRunInfo FNG_RunInfo
---@param NewRunInfo FNG_RunInfo
function ABP_Ping_Actor_C:OnRunInfoChanged_Event(OldRunInfo, NewRunInfo) end
---@param Color ENG_PlayerColor
function ABP_Ping_Actor_C:OnPlayerColorChanged_Event(Color) end
---@param EntryPoint int32
function ABP_Ping_Actor_C:ExecuteUbergraph_BP_Ping_Actor(EntryPoint) end


