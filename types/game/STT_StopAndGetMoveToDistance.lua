---@meta

---@class USTT_StopAndGetMoveToDistance_C : UStateTreeTaskBlueprintBase
---@field UberGraphFrame FPointerToUberGraphFrame
---@field Actor ANG_NonPlayable_Character
---@field TargetActor AActor
---@field TimeElapsed double
---@field InternalMovementSpeedOverride double
---@field IsRunning boolean
---@field IsSearchingTargetLocation boolean
---@field StickyDuration double
---@field StickyStarted double
---@field UseLineOfSight boolean
---@field HasLineOfSight boolean
---@field ExitOnReachingGoal boolean
---@field GetGoalTask UNG_AITask_RunEQS
---@field MoveToAsyncTask UNG_AITask_MoveTo
---@field Controller AAIController
---@field MovingTarget ANG_AI_MovingTarget
---@field FailureReason ENG_MoveToFailure
---@field DistanceToTarget double
---@field MovementSpeedOverrideHandle FActiveGameplayEffectHandle
---@field WaitForPathReady UGameplayTask_WaitDelay
local USTT_StopAndGetMoveToDistance_C = {}

---@param Success boolean
function USTT_StopAndGetMoveToDistance_C:ApplyMovementSpeedDebuff(Success) end
---@param Result EPathFollowingResult::Type
---@param AIController AAIController
function USTT_StopAndGetMoveToDistance_C:OnMoveFinished_63D4955D43F13C4A9C99C8A7C4038BAA(Result, AIController) end
---@param Result EPathFollowingResult::Type
---@param AIController AAIController
function USTT_StopAndGetMoveToDistance_C:OnRequestFailed_63D4955D43F13C4A9C99C8A7C4038BAA(Result, AIController) end
---@param AIController AAIController
---@param Success boolean
---@param Locations TArray<FVector>
function USTT_StopAndGetMoveToDistance_C:OnEQSFinished_716D1B694692D09C106FFE8371FB6FA5(AIController, Success, Locations) end
function USTT_StopAndGetMoveToDistance_C:OnFinish_4964FD8646C474DCF62FF6885B6129A1() end
---@param Transition FStateTreeTransitionResult
function USTT_StopAndGetMoveToDistance_C:ReceiveExitState(Transition) end
---@param Transition FStateTreeTransitionResult
function USTT_StopAndGetMoveToDistance_C:ReceiveLatentEnterState(Transition) end
---@param DeltaTime float
function USTT_StopAndGetMoveToDistance_C:ReceiveLatentTick(DeltaTime) end
function USTT_StopAndGetMoveToDistance_C:TryDoMove() end
function USTT_StopAndGetMoveToDistance_C:Fail() end
---@param EntryPoint int32
function USTT_StopAndGetMoveToDistance_C:ExecuteUbergraph_STT_StopAndGetMoveToDistance(EntryPoint) end


