---@meta

---@class USTT_MoveToInitLocation_C : UStateTreeTaskBlueprintBase
---@field UberGraphFrame FPointerToUberGraphFrame
---@field Actor ANG_NonPlayable_Character
---@field MoveToTask UAITask_MoveTo
---@field AcceptanceRadius float
---@field SpawnEffectHandle FActiveGameplayEffectHandle
---@field CollisionTags FGameplayTagContainer
---@field WaitTask UGameplayTask_WaitDelay
local USTT_MoveToInitLocation_C = {}

---@param Result EPathFollowingResult::Type
---@param AIController AAIController
function USTT_MoveToInitLocation_C:OnMoveFinished_DD394CE741C13BEE87B44DA5C804A056(Result, AIController) end
function USTT_MoveToInitLocation_C:OnRequestFailed_DD394CE741C13BEE87B44DA5C804A056() end
---@param Transition FStateTreeTransitionResult
function USTT_MoveToInitLocation_C:ReceiveLatentEnterState(Transition) end
---@param Transition FStateTreeTransitionResult
function USTT_MoveToInitLocation_C:ReceiveExitState(Transition) end
---@param Succeeded boolean
function USTT_MoveToInitLocation_C:FinishInit(Succeeded) end
---@param EntryPoint int32
function USTT_MoveToInitLocation_C:ExecuteUbergraph_STT_MoveToInitLocation(EntryPoint) end


