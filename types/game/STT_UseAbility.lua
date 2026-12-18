---@meta

---@class USTT_UseAbility_C : UStateTreeTaskBlueprintBase
---@field UberGraphFrame FPointerToUberGraphFrame
---@field Actor ANG_NonPlayable_Character
---@field Ability TSubclassOf<UNG_GameplayAbility>
---@field ShouldClearFocus boolean
---@field MotionWarpingTarget AActor
---@field SpecHandle FGameplayAbilitySpecHandle
local USTT_UseAbility_C = {}

---@param Transition FStateTreeTransitionResult
function USTT_UseAbility_C:ReceiveLatentEnterState(Transition) end
---@param DeltaTime float
function USTT_UseAbility_C:ReceiveLatentTick(DeltaTime) end
---@param Transition FStateTreeTransitionResult
function USTT_UseAbility_C:ReceiveExitState(Transition) end
---@param EntryPoint int32
function USTT_UseAbility_C:ExecuteUbergraph_STT_UseAbility(EntryPoint) end


