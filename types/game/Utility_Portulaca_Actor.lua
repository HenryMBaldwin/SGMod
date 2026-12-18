---@meta

---@class AUtility_Portulaca_Actor_C : AActor
---@field UberGraphFrame FPointerToUberGraphFrame
---@field DefaultSceneRoot USceneComponent
---@field Radius double
---@field Duration double
---@field AbilityRef UNG_GameplayAbility
---@field ElapsedTime double
---@field TickSpeed double
---@field TickTimerHandle FTimerHandle
---@field DurationTimerHandle FTimerHandle
---@field ActiveSlowEffectHandles TMap<UAbilitySystemComponent, FActiveGameplayEffectHandle>
---@field IsDying boolean
---@field AbilityLevel int32
---@field VFX UNiagaraComponent
local AUtility_Portulaca_Actor_C = {}

function AUtility_Portulaca_Actor_C:ReceiveBeginPlay() end
function AUtility_Portulaca_Actor_C:SlowTickEvent() end
function AUtility_Portulaca_Actor_C:ReceiveDestroyed() end
function AUtility_Portulaca_Actor_C:KillActor() end
---@param EntryPoint int32
function AUtility_Portulaca_Actor_C:ExecuteUbergraph_Utility_Portulaca_Actor(EntryPoint) end


