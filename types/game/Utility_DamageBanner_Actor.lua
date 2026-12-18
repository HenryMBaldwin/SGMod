---@meta

---@class AUtility_DamageBanner_Actor_C : AActor
---@field UberGraphFrame FPointerToUberGraphFrame
---@field Niagara UNiagaraComponent
---@field FlowerMesh UStaticMeshComponent
---@field DefaultSceneRoot USceneComponent
---@field BaseDuration double
---@field DurationPerLevel double
---@field BaseBuffRadius double
---@field RadiusPerLevel double
---@field TickTimer FTimerHandle
---@field TickPeriod float
---@field AbilityLevel int32
local AUtility_DamageBanner_Actor_C = {}

function AUtility_DamageBanner_Actor_C:ReceiveBeginPlay() end
function AUtility_DamageBanner_Actor_C:DamageTick() end
function AUtility_DamageBanner_Actor_C:DurationExpired() end
function AUtility_DamageBanner_Actor_C:ReceiveDestroyed() end
---@param EntryPoint int32
function AUtility_DamageBanner_Actor_C:ExecuteUbergraph_Utility_DamageBanner_Actor(EntryPoint) end


