---@meta

---@class USTT_MoveToEQSLocation_C : UNG_StateTreeEQSBlueprintBaseTask
---@field UberGraphFrame FPointerToUberGraphFrame
---@field Actor ANG_NonPlayable_Character
---@field AcceptanceRadius double
---@field MovementSpeedOverride double
---@field MovementSpeedOverrides TArray<FNG_MovementSpeedOverrides>
---@field MaxDuration double
---@field MaxDurationRandomDeviation double
---@field MaxDurationReductionPerDifficulty double
---@field CanStrafe boolean
---@field FocusTarget boolean
---@field FullyRandomLocation boolean
---@field RandomDeviationAddsOnly boolean
---@field AllowPartialPath boolean
---@field HasStartedMoving boolean
---@field TimeElapsed double
---@field ActualDuration double
---@field BeforeTargetFocus AActor
---@field InternalMovementSpeedOverride float
---@field MovementSpeedOverrideHandle FActiveGameplayEffectHandle
---@field MoveToTask UNG_AITask_MoveTo
local USTT_MoveToEQSLocation_C = {}

---@param MovementSpeed double
function USTT_MoveToEQSLocation_C:GetMovementSpeedOverride(MovementSpeed) end
---@param Result EPathFollowingResult::Type
---@param AIController AAIController
function USTT_MoveToEQSLocation_C:OnMoveFinished_561A3A964166947FD0F78DA8FB232404(Result, AIController) end
---@param Result EPathFollowingResult::Type
---@param AIController AAIController
function USTT_MoveToEQSLocation_C:OnRequestFailed_561A3A964166947FD0F78DA8FB232404(Result, AIController) end
---@param Transition FStateTreeTransitionResult
function USTT_MoveToEQSLocation_C:ReceiveExitState(Transition) end
---@param Transition FStateTreeTransitionResult
function USTT_MoveToEQSLocation_C:ReceiveLatentEnterState(Transition) end
---@param DeltaTime float
function USTT_MoveToEQSLocation_C:ReceiveLatentTick(DeltaTime) end
---@param EntryPoint int32
function USTT_MoveToEQSLocation_C:ExecuteUbergraph_STT_MoveToEQSLocation(EntryPoint) end


