---@meta

---@class FXRDeviceId
---@field SystemName FName
---@field DeviceID int32
local FXRDeviceId = {}



---@class FXRHMDData
---@field bValid boolean
---@field DeviceName FName
---@field ApplicationInstanceID FGuid
---@field TrackingStatus ETrackingStatus
---@field position FVector
---@field Rotation FQuat
local FXRHMDData = {}



---@class FXRHandTrackingState
---@field bValid boolean
---@field DeviceName FName
---@field ApplicationInstanceID FGuid
---@field XRSpaceType EXRSpaceType
---@field Hand EControllerHand
---@field TrackingStatus ETrackingStatus
---@field HandKeyLocations TArray<FVector>
---@field HandKeyRotations TArray<FQuat>
---@field HandKeyRadii TArray<float>
local FXRHandTrackingState = {}



---@class FXRMotionControllerState
---@field bValid boolean
---@field DeviceName FName
---@field ApplicationInstanceID FGuid
---@field XRSpaceType EXRSpaceType
---@field Hand EControllerHand
---@field TrackingStatus ETrackingStatus
---@field XRControllerPoseType EXRControllerPoseType
---@field ControllerLocation FVector
---@field ControllerRotation FQuat
---@field GripUnrealSpaceLocation FVector
---@field GripUnrealSpaceRotation FQuat
local FXRMotionControllerState = {}



---@class UHandKeypointConversion : UBlueprintFunctionLibrary
local UHandKeypointConversion = {}

---@param Input EHandKeypoint
function UHandKeypointConversion:Conv_HandKeypointToInt32(Input) end


---@class UMotionControllerComponent : UPrimitiveComponent
---@field PlayerIndex int32
---@field MotionSource FName
---@field bDisableLowLatencyUpdate boolean
---@field CurrentTrackingStatus ETrackingStatus
local UMotionControllerComponent = {}

---@param NewSource EControllerHand
function UMotionControllerComponent:SetTrackingSource(NewSource) end
---@param NewSource FName
function UMotionControllerComponent:SetTrackingMotionSource(NewSource) end
---@param NewPlayer int32
function UMotionControllerComponent:SetAssociatedPlayerIndex(NewPlayer) end
function UMotionControllerComponent:OnMotionControllerUpdated() end
function UMotionControllerComponent:IsTracked() end
function UMotionControllerComponent:GetTrackingSource() end
---@param InName FName
---@param bValueFound boolean
function UMotionControllerComponent:GetParameterValue(InName, bValueFound) end
---@param OutLinearVelocity FVector
function UMotionControllerComponent:GetLinearVelocity(OutLinearVelocity) end
---@param OutLinearAcceleration FVector
function UMotionControllerComponent:GetLinearAcceleration(OutLinearAcceleration) end
---@param jointIndex int32
---@param bValueFound boolean
function UMotionControllerComponent:GetHandJointPosition(jointIndex, bValueFound) end
---@param OutAngularVelocity FRotator
function UMotionControllerComponent:GetAngularVelocity(OutAngularVelocity) end


