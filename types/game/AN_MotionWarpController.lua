---@meta

---@class UAN_MotionWarpController_C : UNG_MotionWarpingController
---@field CommitToCurrentTargetLocation boolean
local UAN_MotionWarpController_C = {}

---@param MeshComp USkeletalMeshComponent
---@param Animation UAnimSequenceBase
---@param TotalDuration float
---@param EventReference FAnimNotifyEventReference
function UAN_MotionWarpController_C:Received_NotifyBegin(MeshComp, Animation, TotalDuration, EventReference) end


