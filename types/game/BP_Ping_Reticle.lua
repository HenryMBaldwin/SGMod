---@meta

---@class ABP_Ping_Reticle_C : ANG_GameplayAbilityWorldReticle
---@field UberGraphFrame FPointerToUberGraphFrame
---@field Widget UWidgetComponent
---@field DefaultSceneRoot USceneComponent
---@field PingDuration double
---@field MaxScalarDistance double
---@field UIWidget UW_Ping_C
---@field OwningController APlayerController
---@field ScreenLocation FVector2D
---@field UIScale double
---@field PingSound USoundBase
---@field Color FLinearColor
local ABP_Ping_Reticle_C = {}

---@param DeltaSeconds float
function ABP_Ping_Reticle_C:ReceiveTick(DeltaSeconds) end
function ABP_Ping_Reticle_C:ReceiveBeginPlay() end
---@param bNewValue boolean
function ABP_Ping_Reticle_C:OnValidTargetChanged(bNewValue) end
---@param bNewValue boolean
function ABP_Ping_Reticle_C:OnTargetingAnActor(bNewValue) end
---@param EntryPoint int32
function ABP_Ping_Reticle_C:ExecuteUbergraph_BP_Ping_Reticle(EntryPoint) end


