---@meta

---@class AUtility_BurningGround_Actor_C : AActor
---@field UberGraphFrame FPointerToUberGraphFrame
---@field Audio UAudioComponent
---@field NS_BurningGround UNiagaraComponent
---@field FlowerMesh UStaticMeshComponent
---@field DefaultSceneRoot USceneComponent
---@field Duration double
---@field TickPeriod float
---@field AbilityRef UGA_Utility_BurningGround_Passive_C
---@field Radius double
---@field TickTimer FTimerHandle
local AUtility_BurningGround_Actor_C = {}

function AUtility_BurningGround_Actor_C:ReceiveBeginPlay() end
function AUtility_BurningGround_Actor_C:UpdateOverlaps() end
function AUtility_BurningGround_Actor_C:DurationExpired() end
---@param EntryPoint int32
function AUtility_BurningGround_Actor_C:ExecuteUbergraph_Utility_BurningGround_Actor(EntryPoint) end


