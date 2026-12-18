---@meta

---@class FAnimBlueprintGeneratedConstantData : FAnimBlueprintConstantData
---@field __NameProperty_45 FName
---@field __NameProperty_46 FName
---@field __StructProperty_47 FInputScaleBiasClampConstants
---@field __FloatProperty_48 float
---@field __BoolProperty_49 boolean
---@field __FloatProperty_50 float
---@field __EnumProperty_51 EAnimSyncMethod
---@field __ByteProperty_52 EAnimGroupRole::Type
---@field __NameProperty_53 FName
---@field __StructProperty_54 FAnimNodeFunctionRef
---@field __CurveFloat_55 UCurveFloat
---@field __EnumProperty_56 EBlendListChildUpdateMode
---@field __EnumProperty_57 EAlphaBlendOption
---@field __EnumProperty_58 EBlendListTransitionType
---@field __ArrayProperty_59 TArray<float>
---@field __BoolProperty_60 boolean
---@field __BlendProfile_61 UBlendProfile
---@field AnimBlueprintExtension_PropertyAccess FAnimSubsystem_PropertyAccess
---@field AnimBlueprintExtension_Base FAnimSubsystem_Base
---@field AnimGraphNode_Root FAnimNodeExposedValueHandler_PropertyAccess
---@field AnimGraphNode_Slot FAnimNodeExposedValueHandler_PropertyAccess
---@field AnimGraphNode_SequencePlayer FAnimNodeExposedValueHandler_PropertyAccess
---@field AnimGraphNode_ApplyMeshSpaceAdditive FAnimNodeExposedValueHandler_PropertyAccess
---@field AnimGraphNode_BlendSpacePlayer_1 FAnimNodeExposedValueHandler_PropertyAccess
---@field AnimGraphNode_Inertialization FAnimNodeExposedValueHandler_PropertyAccess
---@field AnimGraphNode_BlendSpacePlayer FAnimNodeExposedValueHandler_PropertyAccess
---@field AnimGraphNode_BlendListByBool FAnimNodeExposedValueHandler_PropertyAccess
local FAnimBlueprintGeneratedConstantData = {}



---@class FAnimBlueprintGeneratedMutableData : FAnimBlueprintMutableData
---@field __FloatProperty float
---@field __FloatProperty_0 float
---@field __FloatProperty_1 float
---@field __FloatProperty_2 float
---@field __BoolProperty_3 boolean
local FAnimBlueprintGeneratedMutableData = {}



---@class UABP_Witness_C : UNG_AnimInstance
---@field UberGraphFrame FPointerToUberGraphFrame
---@field __AnimBlueprintMutables FAnimBlueprintGeneratedMutableData
---@field AnimBlueprintExtension_PropertyAccess FAnimSubsystemInstance
---@field AnimBlueprintExtension_Base FAnimSubsystemInstance
---@field AnimGraphNode_Root FAnimNode_Root
---@field AnimGraphNode_Slot FAnimNode_Slot
---@field AnimGraphNode_SequencePlayer FAnimNode_SequencePlayer
---@field AnimGraphNode_ApplyMeshSpaceAdditive FAnimNode_ApplyMeshSpaceAdditive
---@field AnimGraphNode_BlendSpacePlayer_1 FAnimNode_BlendSpacePlayer
---@field AnimGraphNode_Inertialization FAnimNode_Inertialization
---@field AnimGraphNode_BlendSpacePlayer FAnimNode_BlendSpacePlayer
---@field AnimGraphNode_BlendListByBool FAnimNode_BlendListByBool
---@field Sequence UAnimSequenceBase
---@field ['Aim Offset Alpha'] double
---@field UseBS boolean
local UABP_Witness_C = {}

---@param AnimGraph FPoseLink
function UABP_Witness_C:AnimGraph(AnimGraph) end
---@param DeltaTimeX float
function UABP_Witness_C:BlueprintUpdateAnimation(DeltaTimeX) end
---@param EntryPoint int32
function UABP_Witness_C:ExecuteUbergraph_ABP_Witness(EntryPoint) end


