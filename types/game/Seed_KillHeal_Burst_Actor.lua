---@meta

---@class ASeed_KillHeal_Burst_Actor_C : AActor
---@field UberGraphFrame FPointerToUberGraphFrame
---@field PointLight UPointLightComponent
---@field NS_KillHeal_OrbGrow UNiagaraComponent
---@field TriggerSphere USphereComponent
---@field DefaultSceneRoot USceneComponent
---@field AbilityRef UNG_GameplayAbility
---@field HealingSpec FGameplayEffectSpecHandle
---@field EffectDuration double
---@field TickTimer FTimerHandle
---@field SpawnedSystem UNiagaraComponent
---@field Radius double
---@field DestroyDelay double
local ASeed_KillHeal_Burst_Actor_C = {}

function ASeed_KillHeal_Burst_Actor_C:ReceiveBeginPlay() end
function ASeed_KillHeal_Burst_Actor_C:HealTick() end
function ASeed_KillHeal_Burst_Actor_C:DurationExpired() end
function ASeed_KillHeal_Burst_Actor_C:HealVFX() end
---@param EntryPoint int32
function ASeed_KillHeal_Burst_Actor_C:ExecuteUbergraph_Seed_KillHeal_Burst_Actor(EntryPoint) end


