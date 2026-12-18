---@meta

---@class ASeed_CritAoe_Actor_C : AActor
---@field UberGraphFrame FPointerToUberGraphFrame
---@field FlowerMesh UStaticMeshComponent
---@field DefaultSceneRoot USceneComponent
---@field EffectDuration double
---@field TickTimer FTimerHandle
---@field BurnRadius double
---@field TickPeriod float
---@field AbilityRef UGA_Seed_CritAoe_C
---@field FireAudio UAudioComponent
local ASeed_CritAoe_Actor_C = {}

function ASeed_CritAoe_Actor_C:DurationExpired() end
function ASeed_CritAoe_Actor_C:ReceiveDestroyed() end
function ASeed_CritAoe_Actor_C:DamageTick() end
function ASeed_CritAoe_Actor_C:ReceiveBeginPlay() end
---@param EntryPoint int32
function ASeed_CritAoe_Actor_C:ExecuteUbergraph_Seed_CritAoe_Actor(EntryPoint) end


