---@meta

---@class FAnimBlueprintGeneratedConstantData : FAnimBlueprintConstantData
---@field __NameProperty_26 FName
---@field __NameProperty_27 FName
---@field __StructProperty_28 FInputScaleBiasClampConstants
---@field __BoolProperty_29 boolean
---@field __FloatProperty_30 float
---@field __FloatProperty_31 float
---@field __EnumProperty_32 EAnimSyncMethod
---@field __BoolProperty_33 boolean
---@field __ByteProperty_34 EAnimGroupRole::Type
---@field __NameProperty_35 FName
---@field __StructProperty_36 FAnimNodeFunctionRef
---@field AnimBlueprintExtension_PropertyAccess FAnimSubsystem_PropertyAccess
---@field AnimBlueprintExtension_Base FAnimSubsystem_Base
---@field AnimGraphNode_Root FAnimNodeExposedValueHandler_PropertyAccess
---@field AnimGraphNode_SequencePlayer FAnimNodeExposedValueHandler_PropertyAccess
---@field AnimGraphNode_Slot FAnimNodeExposedValueHandler_PropertyAccess
---@field AnimGraphNode_BlendSpacePlayer FAnimNodeExposedValueHandler_PropertyAccess
---@field AnimGraphNode_ApplyMeshSpaceAdditive FAnimNodeExposedValueHandler_PropertyAccess
local FAnimBlueprintGeneratedConstantData = {}



---@class FAnimBlueprintGeneratedMutableData : FAnimBlueprintMutableData
---@field __FloatProperty float
local FAnimBlueprintGeneratedMutableData = {}



---@class UABP_TheUnfading_C : UNG_AnimInstance
---@field UberGraphFrame FPointerToUberGraphFrame
---@field __AnimBlueprintMutables FAnimBlueprintGeneratedMutableData
---@field AnimBlueprintExtension_PropertyAccess FAnimSubsystemInstance
---@field AnimBlueprintExtension_Base FAnimSubsystemInstance
---@field AnimGraphNode_Root FAnimNode_Root
---@field AnimGraphNode_SequencePlayer FAnimNode_SequencePlayer
---@field AnimGraphNode_Slot FAnimNode_Slot
---@field AnimGraphNode_BlendSpacePlayer FAnimNode_BlendSpacePlayer
---@field AnimGraphNode_ApplyMeshSpaceAdditive FAnimNode_ApplyMeshSpaceAdditive
---@field ['Aim Offset Alpha'] double
---@field Sequence UAnimSequenceBase
local UABP_TheUnfading_C = {}

---@param AnimGraph FPoseLink
function UABP_TheUnfading_C:AnimGraph(AnimGraph) end
---@param DeltaTimeX float
function UABP_TheUnfading_C:BlueprintUpdateAnimation(DeltaTimeX) end
---@param EntryPoint int32
function UABP_TheUnfading_C:ExecuteUbergraph_ABP_TheUnfading(EntryPoint) end


