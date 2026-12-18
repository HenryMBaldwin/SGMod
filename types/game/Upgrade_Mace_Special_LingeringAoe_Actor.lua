---@meta

---@class AUpgrade_Mace_Special_LingeringAoe_Actor_C : AActor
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
---@field DamageSpec FGameplayEffectSpecHandle
---@field Audio UAudioComponent
local AUpgrade_Mace_Special_LingeringAoe_Actor_C = {}

function AUpgrade_Mace_Special_LingeringAoe_Actor_C:ReceiveBeginPlay() end
function AUpgrade_Mace_Special_LingeringAoe_Actor_C:SlowTickEvent() end
function AUpgrade_Mace_Special_LingeringAoe_Actor_C:ReceiveDestroyed() end
---@param Radius float
function AUpgrade_Mace_Special_LingeringAoe_Actor_C:SpikeVFX(Radius) end
---@param EntryPoint int32
function AUpgrade_Mace_Special_LingeringAoe_Actor_C:ExecuteUbergraph_Upgrade_Mace_Special_LingeringAoe_Actor(EntryPoint) end


