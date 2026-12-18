---@meta

---@class AUtility_Spikemania_Actor_C : AActor
---@field UberGraphFrame FPointerToUberGraphFrame
---@field DefaultSceneRoot USceneComponent
---@field Radius double
---@field AbilityRef UGA_Utility_Spikemania_C
---@field TickSpeed double
---@field TickTimerHandle FTimerHandle
---@field DurationTimerHandle FTimerHandle
---@field VFX UNiagaraComponent
---@field NumberOfSpikeTriggers int32
---@field SpikeCounter int32
---@field PhysicalDamage double
---@field DamageSpec FGameplayEffectSpecHandle
---@field Audio UAudioComponent
local AUtility_Spikemania_Actor_C = {}

---@param HitResults TArray<FHitResult>
---@param NotEmpty boolean
---@param FilteredHitResults TArray<FHitResult>
function AUtility_Spikemania_Actor_C:PruneDeadOrDying(HitResults, NotEmpty, FilteredHitResults) end
function AUtility_Spikemania_Actor_C:ReceiveBeginPlay() end
function AUtility_Spikemania_Actor_C:SlowTickEvent() end
function AUtility_Spikemania_Actor_C:ReceiveDestroyed() end
---@param Radius float
function AUtility_Spikemania_Actor_C:SpikeVFX(Radius) end
---@param EntryPoint int32
function AUtility_Spikemania_Actor_C:ExecuteUbergraph_Utility_Spikemania_Actor(EntryPoint) end


