---@meta

---@class FInterchangeLODMeshData
---@field MeshUid FString
---@field SceneNodeName FString
---@field Transform FTransform
---@field GeometricTransform FTransform
local FInterchangeLODMeshData = {}



---@class FInterchangePipelineContextParams
---@field ContextType EInterchangePipelineContext
---@field ImportObjectType UClass
---@field ReimportAsset UObject
---@field BaseNodeContainer UInterchangeBaseNodeContainer
local FInterchangePipelineContextParams = {}



---@class FInterchangePipelinePropertyStatePerContext
---@field bVisible boolean
local FInterchangePipelinePropertyStatePerContext = {}



---@class FInterchangePipelinePropertyStates
---@field bLocked boolean
---@field bPreDialogReset boolean
---@field BasicLayoutStates FInterchangePipelinePropertyStatePerContext
---@field ImportStates FInterchangePipelinePropertyStatePerContext
---@field ReimportStates FInterchangePipelinePropertyStatePerContext
local FInterchangePipelinePropertyStates = {}



---@class FInterchangeUserDefinedAttributeInfo
---@field Name FString
local FInterchangeUserDefinedAttributeInfo = {}



---@class UInterchangeBaseNode : UObject
local UInterchangeBaseNode = {}

---@param bIsEnabled boolean
function UInterchangeBaseNode:SetEnabled(bIsEnabled) end
---@param InDisplayLabel FString
function UInterchangeBaseNode:SetDisplayLabel(InDisplayLabel) end
---@param AssetName FString
function UInterchangeBaseNode:SetAssetName(AssetName) end
---@param AssetUid FString
function UInterchangeBaseNode:RemoveTargetNodeUid(AssetUid) end
---@param NodeAttributeKey FString
function UInterchangeBaseNode:RemoveAttribute(NodeAttributeKey) end
function UInterchangeBaseNode:IsEnabled() end
---@param UniqueID FString
---@param DisplayLabel FString
---@param NodeContainerType EInterchangeNodeContainerType
function UInterchangeBaseNode:InitializeNode(UniqueID, DisplayLabel, NodeContainerType) end
---@param NodeAttributeKey FString
---@param OutValue FVector2f
function UInterchangeBaseNode:GetVector2Attribute(NodeAttributeKey, OutValue) end
function UInterchangeBaseNode:GetUniqueID() end
function UInterchangeBaseNode:GetTypeName() end
---@param OutTargetAssets TArray<FString>
function UInterchangeBaseNode:GetTargetNodeUids(OutTargetAssets) end
function UInterchangeBaseNode:GetTargetNodeCount() end
---@param NodeAttributeKey FString
---@param OutValue FString
function UInterchangeBaseNode:GetStringAttribute(NodeAttributeKey, OutValue) end
function UInterchangeBaseNode:GetParentUid() end
function UInterchangeBaseNode:GetNodeContainerType() end
---@param Namespace FString
function UInterchangeBaseNode:GetNameSpace(Namespace) end
---@param NodeAttributeKey FString
---@param OutValue FLinearColor
function UInterchangeBaseNode:GetLinearColorAttribute(NodeAttributeKey, OutValue) end
---@param NodeAttributeKey FString
---@param OutValue int32
function UInterchangeBaseNode:GetInt32Attribute(NodeAttributeKey, OutValue) end
function UInterchangeBaseNode:GetIconName() end
---@param NodeAttributeKey FString
---@param OutValue FGuid
function UInterchangeBaseNode:GetGuidAttribute(NodeAttributeKey, OutValue) end
---@param NodeAttributeKey FString
---@param OutValue float
function UInterchangeBaseNode:GetFloatAttribute(NodeAttributeKey, OutValue) end
---@param NodeAttributeKey FString
---@param OutValue double
function UInterchangeBaseNode:GetDoubleAttribute(NodeAttributeKey, OutValue) end
function UInterchangeBaseNode:GetDisplayLabel() end
function UInterchangeBaseNode:GetDesiredChildIndex() end
---@param NodeAttributeKey FString
---@param OutValue boolean
function UInterchangeBaseNode:GetBooleanAttribute(NodeAttributeKey, OutValue) end
function UInterchangeBaseNode:GetAssetName() end
---@param NodeAttributeKey FString
---@param Value FVector2f
function UInterchangeBaseNode:AddVector2Attribute(NodeAttributeKey, Value) end
---@param AssetUid FString
function UInterchangeBaseNode:AddTargetNodeUid(AssetUid) end
---@param NodeAttributeKey FString
---@param Value FString
function UInterchangeBaseNode:AddStringAttribute(NodeAttributeKey, Value) end
---@param NodeAttributeKey FString
---@param Value FLinearColor
function UInterchangeBaseNode:AddLinearColorAttribute(NodeAttributeKey, Value) end
---@param NodeAttributeKey FString
---@param Value int32
function UInterchangeBaseNode:AddInt32Attribute(NodeAttributeKey, Value) end
---@param NodeAttributeKey FString
---@param Value FGuid
function UInterchangeBaseNode:AddGuidAttribute(NodeAttributeKey, Value) end
---@param NodeAttributeKey FString
---@param Value float
function UInterchangeBaseNode:AddFloatAttribute(NodeAttributeKey, Value) end
---@param NodeAttributeKey FString
---@param Value double
function UInterchangeBaseNode:AddDoubleAttribute(NodeAttributeKey, Value) end
---@param NodeAttributeKey FString
---@param Value boolean
function UInterchangeBaseNode:AddBooleanAttribute(NodeAttributeKey, Value) end


---@class UInterchangeBaseNodeContainer : UObject
---@field Nodes TMap<FString, UInterchangeBaseNode>
local UInterchangeBaseNodeContainer = {}

---@param NodeUniqueID FString
---@param NewParentNodeUid FString
function UInterchangeBaseNodeContainer:SetNodeParentUid(NodeUniqueID, NewParentNodeUid) end
---@param NodeUniqueID FString
---@param NewNodeDesiredChildIndex int32
function UInterchangeBaseNodeContainer:SetNodeDesiredChildIndex(NodeUniqueID, NewNodeDesiredChildIndex) end
---@param Namespace FString
---@param TargetClass UClass
function UInterchangeBaseNodeContainer:SetNamespace(Namespace, TargetClass) end
---@param Filename FString
function UInterchangeBaseNodeContainer:SaveToFile(Filename) end
function UInterchangeBaseNodeContainer:ResetChildrenCache() end
function UInterchangeBaseNodeContainer:Reset() end
---@param NodeUniqueID FString
---@param NewNode UInterchangeFactoryBaseNode
function UInterchangeBaseNodeContainer:ReplaceFactoryNode(NodeUniqueID, NewNode) end
---@param NodeUniqueID FString
function UInterchangeBaseNodeContainer:RemoveNode(NodeUniqueID) end
---@param NodeUniqueID FString
function UInterchangeBaseNodeContainer:RemoveFactoryNode(NodeUniqueID) end
---@param Filename FString
function UInterchangeBaseNodeContainer:LoadFromFile(Filename) end
---@param NodeUniqueID FString
function UInterchangeBaseNodeContainer:IsNodeUidValid(NodeUniqueID) end
---@param RootNodes TArray<FString>
function UInterchangeBaseNodeContainer:GetRoots(RootNodes) end
---@param ClassNode UClass
---@param OutNodes TArray<FString>
function UInterchangeBaseNodeContainer:GetNodes(ClassNode, OutNodes) end
---@param NodeUniqueID FString
function UInterchangeBaseNodeContainer:GetNodeChildrenUids(NodeUniqueID) end
---@param NodeUniqueID FString
function UInterchangeBaseNodeContainer:GetNodeChildrenCount(NodeUniqueID) end
---@param NodeUniqueID FString
---@param ChildIndex int32
function UInterchangeBaseNodeContainer:GetNodeChildren(NodeUniqueID, ChildIndex) end
---@param NodeUniqueID FString
function UInterchangeBaseNodeContainer:GetNode(NodeUniqueID) end
---@param NodeUniqueID FString
---@param AncestorUID FString
function UInterchangeBaseNodeContainer:GetIsAncestor(NodeUniqueID, AncestorUID) end
---@param NodeUniqueID FString
function UInterchangeBaseNodeContainer:GetFactoryNode(NodeUniqueID) end
function UInterchangeBaseNodeContainer:ComputeChildrenCache() end
---@param NodeUniqueID FString
function UInterchangeBaseNodeContainer:ClearNodeParentUid(NodeUniqueID) end
---@param Node UInterchangeBaseNode
function UInterchangeBaseNodeContainer:AddNode(Node) end


---@class UInterchangeFactoryBase : UObject
---@field Results UInterchangeResultsContainer
local UInterchangeFactoryBase = {}

---@param Object UObject
---@param SourceFilename FString
---@param SourceIndex int32
function UInterchangeFactoryBase:SetSourceFilename(Object, SourceFilename, SourceIndex) end
---@param Object UObject
---@param OutSourceFilenames TArray<FString>
function UInterchangeFactoryBase:GetSourceFilenames(Object, OutSourceFilenames) end
function UInterchangeFactoryBase:GetFactoryClass() end
function UInterchangeFactoryBase:GetFactoryAssetType() end


---@class UInterchangeFactoryBaseNode : UInterchangeBaseNode
---@field AttributesAppliedThroughDelegatesKeySet TSet<FString>
local UInterchangeFactoryBaseNode = {}

function UInterchangeFactoryBaseNode:UnsetSkipNodeImport() end
function UInterchangeFactoryBaseNode:UnsetForceNodeReimport() end
function UInterchangeFactoryBaseNode:ShouldSkipNodeImport() end
function UInterchangeFactoryBaseNode:ShouldForceNodeReimport() end
function UInterchangeFactoryBaseNode:SetSkipNodeImport() end
---@param ReimportStrategyFlags EReimportStrategyFlags
function UInterchangeFactoryBaseNode:SetReimportStrategyFlags(ReimportStrategyFlags) end
function UInterchangeFactoryBaseNode:SetForceNodeReimport() end
---@param AttributeValue FString
function UInterchangeFactoryBaseNode:SetCustomSubPath(AttributeValue) end
---@param AttributeValue FSoftObjectPath
function UInterchangeFactoryBaseNode:SetCustomReferenceObject(AttributeValue) end
---@param AttributeValue FString
function UInterchangeFactoryBaseNode:SetCustomLevelUid(AttributeValue) end
---@param DependencyUid FString
function UInterchangeFactoryBaseNode:RemoveFactoryDependencyUid(DependencyUid) end
function UInterchangeFactoryBaseNode:IsRuntimeImportAllowed() end
---@param DependencyUid FString
function UInterchangeFactoryBaseNode:HasFactoryDependency(DependencyUid) end
function UInterchangeFactoryBaseNode:GetReimportStrategyFlags() end
function UInterchangeFactoryBaseNode:GetObjectClass() end
---@param Index int32
---@param OutDependency FString
function UInterchangeFactoryBaseNode:GetFactoryDependency(Index, OutDependency) end
function UInterchangeFactoryBaseNode:GetFactoryDependenciesCount() end
function UInterchangeFactoryBaseNode:GetFactoryDependencies() end
---@param AttributeValue FString
function UInterchangeFactoryBaseNode:GetCustomSubPath(AttributeValue) end
---@param AttributeValue FSoftObjectPath
function UInterchangeFactoryBaseNode:GetCustomReferenceObject(AttributeValue) end
---@param AttributeValue FString
function UInterchangeFactoryBaseNode:GetCustomLevelUid(AttributeValue) end
---@param DependencyUid FString
function UInterchangeFactoryBaseNode:AddFactoryDependencyUid(DependencyUid) end


---@class UInterchangePipelineBase : UObject
---@field DestinationName FString
---@field ContentImportPath FString
---@field bAllowPropertyStatesEdition boolean
---@field bIsReimportContext boolean
---@field bIsShowEssentials boolean
---@field bFromReimportOrOverride boolean
---@field Results UInterchangeResultsContainer
---@field PropertiesStates TMap<FName, FInterchangePipelinePropertyStates>
---@field CachePropertiesStates TMap<FName, FInterchangePipelinePropertyStates>
---@field CacheContextParam FInterchangePipelineContextParams
local UInterchangePipelineBase = {}

function UInterchangePipelineBase:SupportReimport() end
---@param ReimportObjectClass UClass
---@param SourceFileIndex int32
function UInterchangePipelineBase:ScriptedSetReimportSourceIndex(ReimportObjectClass, SourceFileIndex) end
function UInterchangePipelineBase:ScriptedGetPipelineDisplayName() end
---@param BaseNodeContainer UInterchangeBaseNodeContainer
---@param FactoryNodeKey FString
---@param CreatedAsset UObject
---@param bIsAReimport boolean
function UInterchangePipelineBase:ScriptedExecutePostImportPipeline(BaseNodeContainer, FactoryNodeKey, CreatedAsset, bIsAReimport) end
---@param BaseNodeContainer UInterchangeBaseNodeContainer
---@param FactoryNodeKey FString
---@param CreatedAsset UObject
---@param bIsAReimport boolean
function UInterchangePipelineBase:ScriptedExecutePostFactoryPipeline(BaseNodeContainer, FactoryNodeKey, CreatedAsset, bIsAReimport) end
---@param BaseNodeContainer UInterchangeBaseNodeContainer
---@param FactoryNodeKey FString
---@param CreatedAsset UObject
---@param bIsAReimport boolean
function UInterchangePipelineBase:ScriptedExecutePostBroadcastPipeline(BaseNodeContainer, FactoryNodeKey, CreatedAsset, bIsAReimport) end
---@param BaseNodeContainer UInterchangeBaseNodeContainer
---@param SourceDatas TArray<UInterchangeSourceData>
---@param ContentBasePath FString
function UInterchangePipelineBase:ScriptedExecutePipeline(BaseNodeContainer, SourceDatas, ContentBasePath) end
---@param BaseNodeContainer UInterchangeBaseNodeContainer
function UInterchangePipelineBase:ScriptedExecuteExportPipeline(BaseNodeContainer) end
function UInterchangePipelineBase:IsReimportContext() end
---@param PropertyPath FName
function UInterchangePipelineBase:FindOrAddPropertyStates(PropertyPath) end
---@param PropertyPath FName
function UInterchangePipelineBase:DoesPropertyStatesExist(PropertyPath) end


---@class UInterchangeResult : UObject
---@field SourceAssetName FString
---@field DestinationAssetName FString
---@field AssetFriendlyName FString
---@field AssetType UClass
---@field InterchangeKey FString
local UInterchangeResult = {}



---@class UInterchangeResultDisplay_Generic : UInterchangeResultSuccess
---@field Text FText
local UInterchangeResultDisplay_Generic = {}



---@class UInterchangeResultError : UInterchangeResult
local UInterchangeResultError = {}


---@class UInterchangeResultError_Generic : UInterchangeResultError
---@field Text FText
local UInterchangeResultError_Generic = {}



---@class UInterchangeResultError_ReimportFail : UInterchangeResultError
local UInterchangeResultError_ReimportFail = {}


---@class UInterchangeResultSuccess : UInterchangeResult
local UInterchangeResultSuccess = {}


---@class UInterchangeResultWarning : UInterchangeResult
local UInterchangeResultWarning = {}


---@class UInterchangeResultWarning_Generic : UInterchangeResultWarning
---@field Text FText
local UInterchangeResultWarning_Generic = {}



---@class UInterchangeResultsContainer : UObject
---@field Results TArray<UInterchangeResult>
local UInterchangeResultsContainer = {}



---@class UInterchangeSourceData : UObject
---@field Filename FString
---@field ContextObjectsByTag TMap<FString, UObject>
local UInterchangeSourceData = {}

---@param InFilename FString
function UInterchangeSourceData:SetFilename(InFilename) end
---@param Tag FString
---@param Object UObject
function UInterchangeSourceData:SetContextObjectByTag(Tag, Object) end
function UInterchangeSourceData:RemoveAllContextObjects() end
function UInterchangeSourceData:GetFilename() end
---@param Tag FString
function UInterchangeSourceData:GetContextObjectByTag(Tag) end
function UInterchangeSourceData:GetAllContextObjectTags() end


---@class UInterchangeSourceNode : UInterchangeBaseNode
local UInterchangeSourceNode = {}

---@param Name FString
---@param Value FString
function UInterchangeSourceNode:SetExtraInformation(Name, Value) end
---@param Suffix boolean
function UInterchangeSourceNode:SetCustomUseAssetTypeSubPathSuffix(Suffix) end
---@param Prefix FString
function UInterchangeSourceNode:SetCustomSubPathPrefix(Prefix) end
---@param AttributeValue double
function UInterchangeSourceNode:SetCustomSourceTimelineStart(AttributeValue) end
---@param AttributeValue double
function UInterchangeSourceNode:SetCustomSourceTimelineEnd(AttributeValue) end
---@param AttributeValue int32
function UInterchangeSourceNode:SetCustomSourceFrameRateNumerator(AttributeValue) end
---@param AttributeValue int32
function UInterchangeSourceNode:SetCustomSourceFrameRateDenominator(AttributeValue) end
---@param AttributeValue uint8
function UInterchangeSourceNode:SetCustomSkeletalMeshFrontAxis(AttributeValue) end
---@param StrategyFlag uint8
function UInterchangeSourceNode:SetCustomReimportStrategyFlags(StrategyFlag) end
---@param MinNumTriangles int64
function UInterchangeSourceNode:SetCustomNaniteTriangleThreshold(MinNumTriangles) end
---@param AttributeValue boolean
function UInterchangeSourceNode:SetCustomImportUnusedMaterial(AttributeValue) end
---@param AxisConversionInverseTransform FTransform
function UInterchangeSourceNode:SetCustomAxisConversionInverseTransform(AxisConversionInverseTransform) end
---@param AttributeValue double
function UInterchangeSourceNode:SetCustomAnimatedTimeStart(AttributeValue) end
---@param AttributeValue double
function UInterchangeSourceNode:SetCustomAnimatedTimeEnd(AttributeValue) end
---@param bAllowSceneRootAsJoint boolean
function UInterchangeSourceNode:SetCustomAllowSceneRootAsJoint(bAllowSceneRootAsJoint) end
---@param AlignSkeletalMeshInScene boolean
function UInterchangeSourceNode:SetCustomAlignSkeletalMeshInScene(AlignSkeletalMeshInScene) end
---@param Name FString
function UInterchangeSourceNode:RemoveExtraInformation(Name) end
---@param UniqueID FString
---@param DisplayLabel FString
---@param NodeContainer UInterchangeBaseNodeContainer
function UInterchangeSourceNode:InitializeSourceNode(UniqueID, DisplayLabel, NodeContainer) end
---@param NodeContainer UInterchangeBaseNodeContainer
function UInterchangeSourceNode:GetUniqueInstance(NodeContainer) end
---@param OutExtraInformation TMap<FString, FString>
function UInterchangeSourceNode:GetExtraInformation(OutExtraInformation) end
---@param Suffix boolean
function UInterchangeSourceNode:GetCustomUseAssetTypeSubPathSuffix(Suffix) end
---@param Prefix FString
function UInterchangeSourceNode:GetCustomSubPathPrefix(Prefix) end
---@param AttributeValue double
function UInterchangeSourceNode:GetCustomSourceTimelineStart(AttributeValue) end
---@param AttributeValue double
function UInterchangeSourceNode:GetCustomSourceTimelineEnd(AttributeValue) end
---@param AttributeValue int32
function UInterchangeSourceNode:GetCustomSourceFrameRateNumerator(AttributeValue) end
---@param AttributeValue int32
function UInterchangeSourceNode:GetCustomSourceFrameRateDenominator(AttributeValue) end
---@param AttributeValue uint8
function UInterchangeSourceNode:GetCustomSkeletalMeshFrontAxis(AttributeValue) end
---@param StrategyFlag uint8
function UInterchangeSourceNode:GetCustomReimportStrategyFlags(StrategyFlag) end
---@param MinNumTriangles int64
function UInterchangeSourceNode:GetCustomNaniteTriangleThreshold(MinNumTriangles) end
---@param AttributeValue boolean
function UInterchangeSourceNode:GetCustomImportUnusedMaterial(AttributeValue) end
---@param AxisConversionInverseTransform FTransform
function UInterchangeSourceNode:GetCustomAxisConversionInverseTransform(AxisConversionInverseTransform) end
---@param AttributeValue double
function UInterchangeSourceNode:GetCustomAnimatedTimeStart(AttributeValue) end
---@param AttributeValue double
function UInterchangeSourceNode:GetCustomAnimatedTimeEnd(AttributeValue) end
---@param bAllowSceneRootAsJoint boolean
function UInterchangeSourceNode:GetCustomAllowSceneRootAsJoint(bAllowSceneRootAsJoint) end
---@param AlignSkeletalMeshInScene boolean
function UInterchangeSourceNode:GetCustomAlignSkeletalMeshInScene(AlignSkeletalMeshInScene) end


---@class UInterchangeTranslatorBase : UObject
---@field Results UInterchangeResultsContainer
---@field SourceData UInterchangeSourceData
local UInterchangeTranslatorBase = {}

---@param InterchangeTranslatorSettings UInterchangeTranslatorSettings
function UInterchangeTranslatorBase:SetSettings(InterchangeTranslatorSettings) end
function UInterchangeTranslatorBase:GetTranslatorType() end
function UInterchangeTranslatorBase:GetSupportedFormats() end
function UInterchangeTranslatorBase:GetSupportedAssetTypes() end
function UInterchangeTranslatorBase:GetSourceData() end
function UInterchangeTranslatorBase:GetSettings() end
---@param InSourceData UInterchangeSourceData
function UInterchangeTranslatorBase:CanImportSourceData(InSourceData) end


---@class UInterchangeTranslatorSettings : UObject
local UInterchangeTranslatorSettings = {}

function UInterchangeTranslatorSettings:SaveSettings() end
function UInterchangeTranslatorSettings:LoadSettings() end


---@class UInterchangeUserDefinedAttributesAPI : UObject
local UInterchangeUserDefinedAttributesAPI = {}

---@param InterchangeNode UInterchangeBaseNode
---@param UserDefinedAttributeName FString
function UInterchangeUserDefinedAttributesAPI:RemoveUserDefinedAttribute(InterchangeNode, UserDefinedAttributeName) end
---@param InterchangeNode UInterchangeBaseNode
---@param UserDefinedAttributeInfos TArray<FInterchangeUserDefinedAttributeInfo>
function UInterchangeUserDefinedAttributesAPI:GetUserDefinedAttributeInfos(InterchangeNode, UserDefinedAttributeInfos) end
---@param InterchangeNode UInterchangeBaseNode
---@param UserDefinedAttributeName FString
---@param OutValue int32
---@param OutPayloadKey FString
function UInterchangeUserDefinedAttributesAPI:GetUserDefinedAttribute_Int32(InterchangeNode, UserDefinedAttributeName, OutValue, OutPayloadKey) end
---@param InterchangeNode UInterchangeBaseNode
---@param UserDefinedAttributeName FString
---@param OutValue FString
---@param OutPayloadKey FString
function UInterchangeUserDefinedAttributesAPI:GetUserDefinedAttribute_FString(InterchangeNode, UserDefinedAttributeName, OutValue, OutPayloadKey) end
---@param InterchangeNode UInterchangeBaseNode
---@param UserDefinedAttributeName FString
---@param OutValue float
---@param OutPayloadKey FString
function UInterchangeUserDefinedAttributesAPI:GetUserDefinedAttribute_Float(InterchangeNode, UserDefinedAttributeName, OutValue, OutPayloadKey) end
---@param InterchangeNode UInterchangeBaseNode
---@param UserDefinedAttributeName FString
---@param OutValue double
---@param OutPayloadKey FString
function UInterchangeUserDefinedAttributesAPI:GetUserDefinedAttribute_Double(InterchangeNode, UserDefinedAttributeName, OutValue, OutPayloadKey) end
---@param InterchangeNode UInterchangeBaseNode
---@param UserDefinedAttributeName FString
---@param OutValue boolean
---@param OutPayloadKey FString
function UInterchangeUserDefinedAttributesAPI:GetUserDefinedAttribute_Boolean(InterchangeNode, UserDefinedAttributeName, OutValue, OutPayloadKey) end
---@param InterchangeSourceNode UInterchangeBaseNode
---@param InterchangeDestinationNode UInterchangeBaseNode
---@param bAddSourceNodeName boolean
function UInterchangeUserDefinedAttributesAPI:DuplicateAllUserDefinedAttribute(InterchangeSourceNode, InterchangeDestinationNode, bAddSourceNodeName) end
---@param InterchangeNode UInterchangeBaseNode
---@param UserDefinedAttributeName FString
---@param Value int32
---@param PayloadKey FString
---@param RequiresDelegate boolean
function UInterchangeUserDefinedAttributesAPI:CreateUserDefinedAttribute_Int32(InterchangeNode, UserDefinedAttributeName, Value, PayloadKey, RequiresDelegate) end
---@param InterchangeNode UInterchangeBaseNode
---@param UserDefinedAttributeName FString
---@param Value FString
---@param PayloadKey FString
---@param RequiresDelegate boolean
function UInterchangeUserDefinedAttributesAPI:CreateUserDefinedAttribute_FString(InterchangeNode, UserDefinedAttributeName, Value, PayloadKey, RequiresDelegate) end
---@param InterchangeNode UInterchangeBaseNode
---@param UserDefinedAttributeName FString
---@param Value float
---@param PayloadKey FString
---@param RequiresDelegate boolean
function UInterchangeUserDefinedAttributesAPI:CreateUserDefinedAttribute_Float(InterchangeNode, UserDefinedAttributeName, Value, PayloadKey, RequiresDelegate) end
---@param InterchangeNode UInterchangeBaseNode
---@param UserDefinedAttributeName FString
---@param Value double
---@param PayloadKey FString
---@param RequiresDelegate boolean
function UInterchangeUserDefinedAttributesAPI:CreateUserDefinedAttribute_Double(InterchangeNode, UserDefinedAttributeName, Value, PayloadKey, RequiresDelegate) end
---@param InterchangeNode UInterchangeBaseNode
---@param UserDefinedAttributeName FString
---@param Value boolean
---@param PayloadKey FString
---@param RequiresDelegate boolean
function UInterchangeUserDefinedAttributesAPI:CreateUserDefinedAttribute_Boolean(InterchangeNode, UserDefinedAttributeName, Value, PayloadKey, RequiresDelegate) end


---@class UInterchangeWriterBase : UObject
local UInterchangeWriterBase = {}


