---@meta

---@class UAnimCharacterMovementLibrary : UBlueprintFunctionLibrary
local UAnimCharacterMovementLibrary = {}

---@param Velocity FVector
---@param bUseSeparateBrakingFriction boolean
---@param BrakingFriction float
---@param GroundFriction float
---@param BrakingFrictionFactor float
---@param BrakingDecelerationWalking float
function UAnimCharacterMovementLibrary:PredictGroundMovementStopLocation(Velocity, bUseSeparateBrakingFriction, BrakingFriction, GroundFriction, BrakingFrictionFactor, BrakingDecelerationWalking) end
---@param Acceleration FVector
---@param Velocity FVector
---@param GroundFriction float
function UAnimCharacterMovementLibrary:PredictGroundMovementPivotLocation(Acceleration, Velocity, GroundFriction) end


---@class UAnimDistanceMatchingLibrary : UBlueprintFunctionLibrary
local UAnimDistanceMatchingLibrary = {}

---@param SequencePlayer FSequencePlayerReference
---@param SpeedToMatch float
---@param PlayRateClamp FVector2D
function UAnimDistanceMatchingLibrary:SetPlayrateToMatchSpeed(SequencePlayer, SpeedToMatch, PlayRateClamp) end
---@param SequenceEvaluator FSequenceEvaluatorReference
---@param DistanceToTarget float
---@param DistanceCurveName FName
function UAnimDistanceMatchingLibrary:DistanceMatchToTarget(SequenceEvaluator, DistanceToTarget, DistanceCurveName) end
---@param UpdateContext FAnimUpdateContext
---@param SequenceEvaluator FSequenceEvaluatorReference
---@param DistanceTraveled float
---@param DistanceCurveName FName
---@param PlayRateClamp FVector2D
function UAnimDistanceMatchingLibrary:AdvanceTimeByDistanceMatching(UpdateContext, SequenceEvaluator, DistanceTraveled, DistanceCurveName, PlayRateClamp) end


