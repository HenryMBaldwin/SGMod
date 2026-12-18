---@meta

---@class AUtility_DecayAoe_Actor_C : AActor
---@field UberGraphFrame FPointerToUberGraphFrame
---@field DefaultSceneRoot USceneComponent
---@field Radius double
---@field Duration double
---@field TickSpeed double
---@field TickTimerHandle FTimerHandle
---@field DurationTimerHandle FTimerHandle
---@field VFX UNiagaraComponent
---@field RotCounter int32
---@field RotInterval int32
---@field AbilityLevel int32
---@field DamageEffectHandle FGameplayEffectSpecHandle
---@field AbilityRef UGA_Ability_Base_C
---@field DecayAudio UAudioComponent
local AUtility_DecayAoe_Actor_C = {}

function AUtility_DecayAoe_Actor_C:ReceiveBeginPlay() end
function AUtility_DecayAoe_Actor_C:SlowTickEvent() end
function AUtility_DecayAoe_Actor_C:ReceiveDestroyed() end
function AUtility_DecayAoe_Actor_C:KillActor() end
---@param EntryPoint int32
function AUtility_DecayAoe_Actor_C:ExecuteUbergraph_Utility_DecayAoe_Actor(EntryPoint) end


