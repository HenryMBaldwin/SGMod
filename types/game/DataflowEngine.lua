---@meta

---@class FDataflowCallSubGraphNode : FDataflowNode
---@field SubGraphGuid FGuid
---@field SubGraphName FName
---@field DynamicInputs FDataflowDynamicConnections
---@field InputsPropertyBag FInstancedPropertyBag
---@field DynamicOutputs FDataflowDynamicConnections
---@field OutputsPropertyBag FInstancedPropertyBag
local FDataflowCallSubGraphNode = {}



---@class FDataflowColorRamp
local FDataflowColorRamp = {}


---@class FDataflowDynamicConnections
---@field DynamicProperties TArray<FDataflowAllTypes>
local FDataflowDynamicConnections = {}



---@class FDataflowGetAssetPathNode : FDataflowNode
---@field Asset FDataflowUObjectConvertibleTypes
---@field Path FString
local FDataflowGetAssetPathNode = {}



---@class FDataflowGetTextureAssetFromPathNode : FDataflowNode
---@field TexturePath FString
---@field TextureAsset UTexture2D
local FDataflowGetTextureAssetFromPathNode = {}



---@class FDataflowGetTextureAssetNode : FDataflowNode
---@field TextureAsset UTexture2D
local FDataflowGetTextureAssetNode = {}



---@class FDataflowImageToTextureNode : FDataflowNode
---@field Image FDataflowImage
---@field TextureName FName
---@field TransientTexture UTexture2D
local FDataflowImageToTextureNode = {}



---@class FDataflowInstance
---@field DataflowAsset UDataflow
---@field DataflowTerminal FName
---@field VariableOverrides FDataflowVariableOverrides
---@field Owner UObject
local FDataflowInstance = {}



---@class FDataflowLinearColorRamp
---@field RichCurves FRichCurve
local FDataflowLinearColorRamp = {}



---@class FDataflowNodeDebugDrawSettings
---@field RenderType EDataflowDebugDrawRenderType
---@field bTranslucent boolean
---@field Color FLinearColor
---@field LineWidthMultiplier float
local FDataflowNodeDebugDrawSettings = {}



---@class FDataflowNodeSphereCoveringDebugDrawSettings
---@field bDisplaySphereCovering boolean
---@field RenderType EDataflowDebugDrawRenderType
---@field bTranslucent boolean
---@field LineWidthMultiplier float
---@field ColorMethod EDataflowSphereCoveringColorMethod
---@field Color FLinearColor
---@field ColorRandomSeed int32
---@field ColorA FLinearColor
---@field ColorB FLinearColor
local FDataflowNodeSphereCoveringDebugDrawSettings = {}



---@class FDataflowPathReplaceNode : FDataflowNode
---@field Path FString
---@field PathRules TArray<FDataflowPathReplaceRule>
---@field NameRules TArray<FDataflowPathReplaceRule>
local FDataflowPathReplaceNode = {}



---@class FDataflowPathReplaceRule
---@field Method EDataflowPathReplaceMethod
---@field From FString
---@field To FString
---@field bIgnoreCase boolean
---@field bInsertIfNoFound boolean
local FDataflowPathReplaceRule = {}



---@class FDataflowPreviewCacheParams
---@field FrameRate int32
---@field SubframeRate int32
---@field bCanEditSubframeRate boolean
---@field TimeRange FVector2f
---@field bRestartSimulation boolean
---@field RestartTimeRange FVector2f
---@field bEnableAsyncCaching boolean
---@field bAsyncCaching boolean
local FDataflowPreviewCacheParams = {}



---@class FDataflowProxyElement : FDataflowBaseElement
local FDataflowProxyElement = {}


---@class FDataflowSkeleton
local FDataflowSkeleton = {}


---@class FDataflowSubGraphGetCurrentIndexNode : FDataflowNode
---@field Index int32
local FDataflowSubGraphGetCurrentIndexNode = {}



---@class FDataflowSubGraphInputNode : FDataflowNode
---@field DynamicConnections FDataflowDynamicConnections
---@field PropertyBag FInstancedPropertyBag
local FDataflowSubGraphInputNode = {}



---@class FDataflowSubGraphOutputNode : FDataflowNode
---@field DynamicConnections FDataflowDynamicConnections
---@field PropertyBag FInstancedPropertyBag
local FDataflowSubGraphOutputNode = {}



---@class FDataflowTexture2DTerminalNode : FDataflowTerminalNode
---@field Image FDataflowImage
---@field AssetPath FString
---@field TextureAsset UTexture2D
local FDataflowTexture2DTerminalNode = {}



---@class FDataflowTextureTerminalNode : FDataflowTerminalNode
---@field Image FDataflowImage
---@field TextureAsset UTexture2D
local FDataflowTextureTerminalNode = {}



---@class FDataflowTextureToImageNode : FDataflowNode
---@field TextureAsset UTexture2D
---@field Image FDataflowImage
local FDataflowTextureToImageNode = {}



---@class FDataflowVariable
---@field VariableName FName
---@field Type EPropertyBagPropertyType
---@field ContainerType EPropertyBagContainerType
---@field Value FString
local FDataflowVariable = {}



---@class FDataflowVariableOverrides
---@field Variables FInstancedPropertyBag
---@field OverriddenVariableGuids TArray<FGuid>
local FDataflowVariableOverrides = {}



---@class FGetDataflowVariableNode : FDataflowNode
---@field Value FDataflowAnyType
---@field VariablePropertyBag FInstancedPropertyBag
---@field VariableName FName
---@field Category FString
---@field Description FString
local FGetDataflowVariableNode = {}



---@class FMergeSkeletonsDataflowNode : FDataflowNode
---@field Skeletons TArray<FDataflowSkeleton>
---@field SharedRootPosition FVector
---@field bPreserveBoneNames boolean
---@field MergedSkeleton FDataflowSkeleton
local FMergeSkeletonsDataflowNode = {}



---@class FStringValuePair
---@field Key FString
---@field Value FString
local FStringValuePair = {}



---@class IDataflowContentOwner : IInterface
local IDataflowContentOwner = {}


---@class IDataflowInstanceInterface : IInterface
local IDataflowInstanceInterface = {}


---@class UDataflow : UEdGraph
---@field bActive boolean
---@field Targets TArray<UObject>
---@field Material UMaterial
---@field Type EDataflowType
---@field Variables FInstancedPropertyBag
---@field ReferenceAsset UObject
---@field DataflowSubGraphs TArray<UDataflowSubGraph>
local UDataflow = {}



---@class UDataflowAttachment : UAssetUserData
---@field Instance FDataflowInstance
local UDataflowAttachment = {}



---@class UDataflowBaseContent : UDataflowContextObject
---@field DataflowTerminal FString
---@field TerminalAsset UObject
---@field bIsConstructionDirty boolean
---@field bIsSimulationDirty boolean
local UDataflowBaseContent = {}



---@class UDataflowBlueprintLibrary : UBlueprintFunctionLibrary
local UDataflowBlueprintLibrary = {}

---@param AssetToRegenerate UObject
---@param bRegenerateDependentAssets boolean
function UDataflowBlueprintLibrary:RegenerateAssetFromDataflow(AssetToRegenerate, bRegenerateDependentAssets) end
---@param Asset UObject
---@param VariableName FName
---@param VariableArrayValue TArray<UObject>
function UDataflowBlueprintLibrary:OverrideDataflowVariableObjectArray(Asset, VariableName, VariableArrayValue) end
---@param Asset UObject
---@param VariableName FName
---@param VariableValue UObject
function UDataflowBlueprintLibrary:OverrideDataflowVariableObject(Asset, VariableName, VariableValue) end
---@param Asset UObject
---@param VariableName FName
---@param VariableArrayValue TArray<int32>
function UDataflowBlueprintLibrary:OverrideDataflowVariableIntArray(Asset, VariableName, VariableArrayValue) end
---@param Asset UObject
---@param VariableName FName
---@param VariableValue int64
function UDataflowBlueprintLibrary:OverrideDataflowVariableInt(Asset, VariableName, VariableValue) end
---@param Asset UObject
---@param VariableName FName
---@param VariableArrayValue TArray<float>
function UDataflowBlueprintLibrary:OverrideDataflowVariableFloatArray(Asset, VariableName, VariableArrayValue) end
---@param Asset UObject
---@param VariableName FName
---@param VariableValue float
function UDataflowBlueprintLibrary:OverrideDataflowVariableFloat(Asset, VariableName, VariableValue) end
---@param Asset UObject
---@param VariableName FName
---@param VariableArrayValue TArray<boolean>
function UDataflowBlueprintLibrary:OverrideDataflowVariableBoolArray(Asset, VariableName, VariableArrayValue) end
---@param Asset UObject
---@param VariableName FName
---@param VariableValue boolean
function UDataflowBlueprintLibrary:OverrideDataflowVariableBool(Asset, VariableName, VariableValue) end
---@param Asset UObject
function UDataflowBlueprintLibrary:GetDataflowVariableList(Asset) end
---@param Dataflow UDataflow
---@param TerminalNodeName FName
---@param ResultAsset UObject
function UDataflowBlueprintLibrary:EvaluateTerminalNodeByName(Dataflow, TerminalNodeName, ResultAsset) end
---@param Dataflow UDataflow
---@param AssetToUpdate UObject
function UDataflowBlueprintLibrary:EvaluateDataflow(Dataflow, AssetToUpdate) end


---@class UDataflowContextObject : UObject
---@field SelectedNode UDataflowEdNode
---@field DataflowGraph UDataflow
local UDataflowContextObject = {}



---@class UDataflowDebugDrawComponent : UDebugDrawComponent
local UDataflowDebugDrawComponent = {}


---@class UDataflowEdNode : UEdGraphNode
---@field bRenderInAssetEditor boolean
---@field bRenderWireframeInAssetEditor boolean
---@field bCanEnableRenderWireframe boolean
local UDataflowEdNode = {}



---@class UDataflowMesh : UObject
---@field Materials TArray<UMaterialInterface>
local UDataflowMesh = {}



---@class UDataflowSkeletalContent : UDataflowBaseContent
---@field SkeletalMesh USkeletalMesh
---@field bListCompatibleAnimationsOnly boolean
---@field AnimationAsset UAnimationAsset
local UDataflowSkeletalContent = {}



---@class UDataflowSkeletalMeshAttachment : UDataflowAttachment
local UDataflowSkeletalMeshAttachment = {}


---@class UDataflowSubGraph : UEdGraph
---@field SubGraphGuid FGuid
---@field bIsForEach boolean
local UDataflowSubGraph = {}



