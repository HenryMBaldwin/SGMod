---@meta

---@class AUpgrade_FireFister_Secondary_FireAoe_Actor_C : AActor
---@field UberGraphFrame FPointerToUberGraphFrame
---@field FlowerMesh UStaticMeshComponent
---@field DefaultSceneRoot USceneComponent
---@field EffectDuration double
---@field TickTimer FTimerHandle
---@field Radius double
---@field TickPeriod float
---@field AbilityRef UGA_FireFister_Secondary_C
---@field FireAudio UAudioComponent
---@field DamageMult double
local AUpgrade_FireFister_Secondary_FireAoe_Actor_C = {}

function AUpgrade_FireFister_Secondary_FireAoe_Actor_C:ReceiveBeginPlay() end
function AUpgrade_FireFister_Secondary_FireAoe_Actor_C:DamageTick() end
function AUpgrade_FireFister_Secondary_FireAoe_Actor_C:DurationExpired() end
function AUpgrade_FireFister_Secondary_FireAoe_Actor_C:ReceiveDestroyed() end
---@param EntryPoint int32
function AUpgrade_FireFister_Secondary_FireAoe_Actor_C:ExecuteUbergraph_Upgrade_FireFister_Secondary_FireAoe_Actor(EntryPoint) end


