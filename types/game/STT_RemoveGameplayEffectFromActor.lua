---@meta

---@class USTT_RemoveGameplayEffectFromActor_C : UStateTreeTaskBlueprintBase
---@field UberGraphFrame FPointerToUberGraphFrame
---@field GameplayEffect TSubclassOf<UGameplayEffect>
---@field TargetActor AActor
---@field TargetASC UAbilitySystemComponent
---@field StacksToRemove int32
---@field ReportCompleted boolean
local USTT_RemoveGameplayEffectFromActor_C = {}

---@param Transition FStateTreeTransitionResult
function USTT_RemoveGameplayEffectFromActor_C:ReceiveLatentEnterState(Transition) end
---@param EntryPoint int32
function USTT_RemoveGameplayEffectFromActor_C:ExecuteUbergraph_STT_RemoveGameplayEffectFromActor(EntryPoint) end


