---@meta

---@class ABP_Upgrade_OneHandedSword_Special_4_ExtraAoe_GroundActor_C : AActor
---@field UberGraphFrame FPointerToUberGraphFrame
---@field NS_OneHandedSword_Special_4_AoeExplode_GroundAoe UNiagaraComponent
---@field DefaultSceneRoot USceneComponent
---@field EffectDuration double
---@field TickTimer FTimerHandle
---@field Radius double
---@field TickPeriod float
---@field AbilityRef UBP_PassiveGameplayAbility_C
local ABP_Upgrade_OneHandedSword_Special_4_ExtraAoe_GroundActor_C = {}

function ABP_Upgrade_OneHandedSword_Special_4_ExtraAoe_GroundActor_C:DamageTick() end
function ABP_Upgrade_OneHandedSword_Special_4_ExtraAoe_GroundActor_C:DurationExpired() end
function ABP_Upgrade_OneHandedSword_Special_4_ExtraAoe_GroundActor_C:ReceiveDestroyed() end
function ABP_Upgrade_OneHandedSword_Special_4_ExtraAoe_GroundActor_C:ReceiveBeginPlay() end
---@param EntryPoint int32
function ABP_Upgrade_OneHandedSword_Special_4_ExtraAoe_GroundActor_C:ExecuteUbergraph_BP_Upgrade_OneHandedSword_Special_4_ExtraAoe_GroundActor(EntryPoint) end


