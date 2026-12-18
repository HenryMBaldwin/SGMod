---@meta

---@class FAnimBlueprintGeneratedConstantData : FAnimBlueprintConstantData
---@field __NameProperty_92 FName
---@field __NameProperty_93 FName
---@field __NameProperty_94 FName
---@field __NameProperty_95 FName
---@field __NameProperty_96 FName
---@field __NameProperty_97 FName
---@field __NameProperty_98 FName
---@field __NameProperty_99 FName
---@field __NameProperty_100 FName
---@field __IntProperty_101 int32
---@field __CurveFloat_102 UCurveFloat
---@field __EnumProperty_103 EBlendListChildUpdateMode
---@field __EnumProperty_104 EAlphaBlendOption
---@field __EnumProperty_105 EBlendListTransitionType
---@field __ArrayProperty_106 TArray<float>
---@field __BoolProperty_107 boolean
---@field __BlendProfile_108 UBlendProfile
---@field __NameProperty_109 FName
---@field __NameProperty_110 FName
---@field __IntProperty_111 int32
---@field __StructProperty_112 FAnimNodeFunctionRef
---@field __NameProperty_113 FName
---@field __NameProperty_114 FName
---@field AnimBlueprintExtension_PropertyAccess FAnimSubsystem_PropertyAccess
---@field AnimBlueprintExtension_Base FAnimSubsystem_Base
---@field AnimGraphNode_Root_5 FAnimNodeExposedValueHandler_PropertyAccess
---@field AnimGraphNode_Root_4 FAnimNodeExposedValueHandler_PropertyAccess
---@field AnimGraphNode_Root_3 FAnimNodeExposedValueHandler_PropertyAccess
---@field AnimGraphNode_Root_2 FAnimNodeExposedValueHandler_PropertyAccess
---@field AnimGraphNode_Root_1 FAnimNodeExposedValueHandler_PropertyAccess
---@field AnimGraphNode_LinkedAnimLayer FAnimNodeExposedValueHandler_PropertyAccess
---@field AnimGraphNode_StateResult_2 FAnimNodeExposedValueHandler_PropertyAccess
---@field AnimGraphNode_StateMachine_1 FAnimNodeExposedValueHandler_PropertyAccess
---@field AnimGraphNode_SaveCachedPose_2 FAnimNodeExposedValueHandler_PropertyAccess
---@field AnimGraphNode_TransitionResult FAnimNodeExposedValueHandler_PropertyAccess
---@field AnimGraphNode_StateResult_1 FAnimNodeExposedValueHandler_PropertyAccess
---@field AnimGraphNode_Inertialization FAnimNodeExposedValueHandler_PropertyAccess
---@field AnimGraphNode_BlendListByBool FAnimNodeExposedValueHandler_PropertyAccess
---@field AnimGraphNode_Slot_1 FAnimNodeExposedValueHandler_PropertyAccess
---@field AnimGraphNode_UseCachedPose_3 FAnimNodeExposedValueHandler_PropertyAccess
---@field AnimGraphNode_UseCachedPose_2 FAnimNodeExposedValueHandler_PropertyAccess
---@field AnimGraphNode_StateResult FAnimNodeExposedValueHandler_PropertyAccess
---@field AnimGraphNode_StateMachine FAnimNodeExposedValueHandler_PropertyAccess
---@field AnimGraphNode_Slot FAnimNodeExposedValueHandler_PropertyAccess
---@field AnimGraphNode_SaveCachedPose_1 FAnimNodeExposedValueHandler_PropertyAccess
---@field AnimGraphNode_UseCachedPose_1 FAnimNodeExposedValueHandler_PropertyAccess
---@field AnimGraphNode_UseCachedPose FAnimNodeExposedValueHandler_PropertyAccess
---@field AnimGraphNode_LayeredBoneBlend FAnimNodeExposedValueHandler_PropertyAccess
---@field AnimGraphNode_SaveCachedPose FAnimNodeExposedValueHandler_PropertyAccess
---@field AnimGraphNode_Root FAnimNodeExposedValueHandler_PropertyAccess
local FAnimBlueprintGeneratedConstantData = {}



---@class FAnimBlueprintGeneratedMutableData : FAnimBlueprintMutableData
---@field __BoolProperty boolean
local FAnimBlueprintGeneratedMutableData = {}



---@class UABP_Enemy_Base_C : UNG_AnimInstance
---@field UberGraphFrame FPointerToUberGraphFrame
---@field __AnimBlueprintMutables FAnimBlueprintGeneratedMutableData
---@field AnimBlueprintExtension_PropertyAccess FAnimSubsystemInstance
---@field AnimBlueprintExtension_Base FAnimSubsystemInstance
---@field AnimGraphNode_Root_5 FAnimNode_Root
---@field AnimGraphNode_Root_4 FAnimNode_Root
---@field AnimGraphNode_Root_3 FAnimNode_Root
---@field AnimGraphNode_Root_2 FAnimNode_Root
---@field AnimGraphNode_Root_1 FAnimNode_Root
---@field AnimGraphNode_LinkedAnimLayer FAnimNode_LinkedAnimLayer
---@field AnimGraphNode_StateResult_2 FAnimNode_StateResult
---@field AnimGraphNode_StateMachine_1 FAnimNode_StateMachine
---@field AnimGraphNode_SaveCachedPose_2 FAnimNode_SaveCachedPose
---@field AnimGraphNode_TransitionResult FAnimNode_TransitionResult
---@field AnimGraphNode_StateResult_1 FAnimNode_StateResult
---@field AnimGraphNode_Inertialization FAnimNode_Inertialization
---@field AnimGraphNode_BlendListByBool FAnimNode_BlendListByBool
---@field AnimGraphNode_Slot_1 FAnimNode_Slot
---@field AnimGraphNode_UseCachedPose_3 FAnimNode_UseCachedPose
---@field AnimGraphNode_UseCachedPose_2 FAnimNode_UseCachedPose
---@field AnimGraphNode_StateResult FAnimNode_StateResult
---@field AnimGraphNode_StateMachine FAnimNode_StateMachine
---@field AnimGraphNode_Slot FAnimNode_Slot
---@field AnimGraphNode_SaveCachedPose_1 FAnimNode_SaveCachedPose
---@field AnimGraphNode_UseCachedPose_1 FAnimNode_UseCachedPose
---@field AnimGraphNode_UseCachedPose FAnimNode_UseCachedPose
---@field AnimGraphNode_LayeredBoneBlend FAnimNode_LayeredBoneBlend
---@field AnimGraphNode_SaveCachedPose FAnimNode_SaveCachedPose
---@field AnimGraphNode_Root FAnimNode_Root
---@field K2Node_PropertyAccess APawn
---@field IsStunned boolean
---@field AimOffsetAlpha float
---@field AimOffsetBlendSpace UBlendSpace
local UABP_Enemy_Base_C = {}

---@param Fullbody_StunEnd FPoseLink
function UABP_Enemy_Base_C:Fullbody_StunEnd(Fullbody_StunEnd) end
---@param Fullbody_StunLoop FPoseLink
function UABP_Enemy_Base_C:Fullbody_StunLoop(Fullbody_StunLoop) end
---@param Fullbody_StunStart FPoseLink
function UABP_Enemy_Base_C:Fullbody_StunStart(Fullbody_StunStart) end
---@param FullBody_RunState FPoseLink
function UABP_Enemy_Base_C:FullBody_RunState(FullBody_RunState) end
---@param FullBody_IdleState FPoseLink
function UABP_Enemy_Base_C:FullBody_IdleState(FullBody_IdleState) end
---@param AnimGraph FPoseLink
function UABP_Enemy_Base_C:AnimGraph(AnimGraph) end
function UABP_Enemy_Base_C:GetCharacterBase() end
function UABP_Enemy_Base_C:AnimNotify_RunStep() end
---@param EntryPoint int32
function UABP_Enemy_Base_C:ExecuteUbergraph_ABP_Enemy_Base(EntryPoint) end


