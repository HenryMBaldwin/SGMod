---@meta

---@class FMetaHumanCustomizableBodyPart
---@field ControlRigClass TSubclassOf<UControlRig>
---@field ControlRigLODThreshold int32
---@field PhysicsAsset UPhysicsAsset
---@field RigidBodyLODThreshold int32
---@field ComponentName FString
local FMetaHumanCustomizableBodyPart = {}



---@class UMetaHumanComponentBase : UActorComponent
---@field BodyComponentName FString
---@field BodyType EMetaHumanBodyType
---@field bEnableBodyCorrectives boolean
---@field FaceComponentName FString
---@field RigLogicLODThreshold int32
---@field bEnableNeckCorrectives boolean
---@field NeckCorrectivesLODThreshold int32
---@field bEnableNeckProcControlRig boolean
---@field NeckProcControlRigLODThreshold int32
---@field Torso FMetaHumanCustomizableBodyPart
---@field Legs FMetaHumanCustomizableBodyPart
---@field Feet FMetaHumanCustomizableBodyPart
local UMetaHumanComponentBase = {}



---@class UMetaHumanComponentUE : UMetaHumanComponentBase
---@field PostProcessAnimBP TSoftClassPtr<UAnimInstance>
local UMetaHumanComponentUE = {}



