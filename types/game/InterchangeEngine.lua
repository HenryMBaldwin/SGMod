---@meta

---@class FImportAssetParameters
---@field ReimportAsset UObject
---@field ReimportSourceIndex int32
---@field bIsAutomated boolean
---@field bFollowRedirectors boolean
---@field OverridePipelines TArray<FSoftObjectPath>
---@field ImportLevel ULevel
---@field DestinationName FString
---@field bReplaceExisting boolean
---@field bForceShowDialog boolean
---@field OnAssetDone FImportAssetParametersOnAssetDone
---@field OnAssetsImportDone FImportAssetParametersOnAssetsImportDone
---@field OnSceneObjectDone FImportAssetParametersOnSceneObjectDone
---@field OnSceneImportDone FImportAssetParametersOnSceneImportDone
local FImportAssetParameters = {}



---@class FInterchangeContentImportSettings : FInterchangeImportSettings
---@field DefaultPipelineStackOverride TMap<EInterchangeTranslatorAssetType, FName>
---@field ShowImportDialogOverride TMap<EInterchangeTranslatorAssetType, FInterchangeDialogOverride>
local FInterchangeContentImportSettings = {}



---@class FInterchangeDialogOverride
---@field bShowImportDialog boolean
---@field bShowReimportDialog boolean
---@field PerTranslatorImportDialogOverride TArray<FInterchangePerTranslatorDialogOverride>
local FInterchangeDialogOverride = {}



---@class FInterchangeFilePickerParameters
---@field bAllowMultipleFiles boolean
---@field Title FText
---@field DefaultPath FString
---@field bShowAllFactoriesExtension boolean
---@field ExtraFormats TArray<FString>
local FInterchangeFilePickerParameters = {}



---@class FInterchangeGroup
---@field DisplayName FName
---@field UniqueID FGuid
---@field DefaultPipelineStack FName
---@field DefaultPipelineStackOverride TMap<EInterchangeTranslatorAssetType, FName>
---@field bShowImportDialog boolean
---@field bShowReimportDialog boolean
---@field ShowImportDialogOverride TMap<EInterchangeTranslatorAssetType, FInterchangeDialogOverride>
local FInterchangeGroup = {}



---@class FInterchangeImportSettings
---@field PipelineStacks TMap<FName, FInterchangePipelineStack>
---@field DefaultPipelineStack FName
---@field ImportDialogClass TSoftClassPtr<UInterchangePipelineConfigurationBase>
---@field bShowImportDialog boolean
---@field bShowReimportDialog boolean
local FInterchangeImportSettings = {}



---@class FInterchangePerTranslatorDialogOverride
---@field Translator TSoftClassPtr<UInterchangeTranslatorBase>
---@field bShowImportDialog boolean
---@field bShowReimportDialog boolean
local FInterchangePerTranslatorDialogOverride = {}



---@class FInterchangePipelineStack
---@field Pipelines TArray<FSoftObjectPath>
---@field PerTranslatorPipelines TArray<FInterchangeTranslatorPipelines>
local FInterchangePipelineStack = {}



---@class FInterchangeSceneImportSettings : FInterchangeImportSettings
---@field PerTranslatorDialogOverride TArray<FInterchangePerTranslatorDialogOverride>
local FInterchangeSceneImportSettings = {}



---@class FInterchangeStackInfo
---@field StackName FName
---@field Pipelines TArray<UInterchangePipelineBase>
local FInterchangeStackInfo = {}



---@class FInterchangeTranslatorPipelines
---@field Translator TSoftClassPtr<UInterchangeTranslatorBase>
---@field Pipelines TArray<FSoftObjectPath>
local FInterchangeTranslatorPipelines = {}



---@class FPropertyData
local FPropertyData = {}


---@class UInterchangeAnalyticsHandlerBase : UObject
local UInterchangeAnalyticsHandlerBase = {}


---@class UInterchangeAssetImportData : UAssetImportData
---@field SceneImportAsset FSoftObjectPath
---@field NodeUniqueID FString
---@field NodeContainer UInterchangeBaseNodeContainer
---@field Pipelines TArray<UObject>
---@field TransientNodeContainer UInterchangeBaseNodeContainer
---@field TransientPipelines TArray<UObject>
---@field TransientTranslatorSettings UInterchangeTranslatorSettings
local UInterchangeAssetImportData = {}

---@param TranslatorSettings UInterchangeTranslatorSettings
function UInterchangeAssetImportData:SetTranslatorSettings(TranslatorSettings) end
---@param InPipelines TArray<UObject>
function UInterchangeAssetImportData:SetPipelines(InPipelines) end
---@param InNodeContainer UInterchangeBaseNodeContainer
function UInterchangeAssetImportData:SetNodeContainer(InNodeContainer) end
function UInterchangeAssetImportData:ScriptGetFirstFilename() end
function UInterchangeAssetImportData:ScriptExtractFilenames() end
function UInterchangeAssetImportData:ScriptExtractDisplayLabels() end
function UInterchangeAssetImportData:GetTranslatorSettings() end
---@param InNodeUniqueId FString
function UInterchangeAssetImportData:GetStoredNode(InNodeUniqueId) end
---@param InNodeUniqueId FString
function UInterchangeAssetImportData:GetStoredFactoryNode(InNodeUniqueId) end
function UInterchangeAssetImportData:GetPipelines() end
function UInterchangeAssetImportData:GetNumberOfPipelines() end
function UInterchangeAssetImportData:GetNodeContainer() end


---@class UInterchangeAssetImportDataConverterBase : UObject
local UInterchangeAssetImportDataConverterBase = {}


---@class UInterchangeBlueprintPipelineBase : UBlueprint
local UInterchangeBlueprintPipelineBase = {}


---@class UInterchangeEditorSettings : UDeveloperSettings
---@field bShowImportDialogAtReimport boolean
---@field UsedGroupName FName
---@field UsedGroupUID FGuid
local UInterchangeEditorSettings = {}

---@param InUsedGroupName FName
function UInterchangeEditorSettings:SetUsedGroupName(InUsedGroupName) end
function UInterchangeEditorSettings:GetUsedGroupName() end
function UInterchangeEditorSettings:GetSelectableItems() end


---@class UInterchangeEditorUtilitiesBase : UObject
local UInterchangeEditorUtilitiesBase = {}


---@class UInterchangeFilePickerBase : UObject
local UInterchangeFilePickerBase = {}

---@param TranslatorType EInterchangeTranslatorType
---@param Parameters FInterchangeFilePickerParameters
---@param OutFilenames TArray<FString>
function UInterchangeFilePickerBase:ScriptedFilePickerForTranslatorType(TranslatorType, Parameters, OutFilenames) end
---@param TranslatorAssetType EInterchangeTranslatorAssetType
---@param Parameters FInterchangeFilePickerParameters
---@param OutFilenames TArray<FString>
function UInterchangeFilePickerBase:ScriptedFilePickerForTranslatorAssetType(TranslatorAssetType, Parameters, OutFilenames) end


---@class UInterchangeManager : UObject
---@field RegisteredTranslatorsClass TSet<UClass>
---@field RegisteredFactoryClasses TMap<UClass, UClass>
---@field RegisteredWriters TMap<UClass, UInterchangeWriterBase>
---@field RegisteredConverters TMap<UClass, UInterchangeAssetImportDataConverterBase>
local UInterchangeManager = {}

function UInterchangeManager:WarnIfInterchangeIsActive() end
---@param bCancel boolean
function UInterchangeManager:WaitUntilAllTasksDone(bCancel) end
---@param ObjectToReimport UObject
---@param ImportAssetParameters FImportAssetParameters
function UInterchangeManager:ScriptedReimportAssetAsync(ObjectToReimport, ImportAssetParameters) end
---@param ContentPath FString
---@param SourceData UInterchangeSourceData
---@param ImportAssetParameters FImportAssetParameters
function UInterchangeManager:ScriptedImportSceneAsync(ContentPath, SourceData, ImportAssetParameters) end
---@param ContentPath FString
---@param SourceData UInterchangeSourceData
---@param ImportAssetParameters FImportAssetParameters
function UInterchangeManager:ScriptedImportAssetAsync(ContentPath, SourceData, ImportAssetParameters) end
---@param ObjectToReimport UObject
---@param ImportAssetParameters FImportAssetParameters
---@param OutImportedObjects TArray<UObject>
function UInterchangeManager:ReimportAsset(ObjectToReimport, ImportAssetParameters, OutImportedObjects) end
---@param Object UObject
function UInterchangeManager:IsObjectBeingImported(Object) end
function UInterchangeManager:IsInterchangeActive() end
---@param ContentPath FString
---@param SourceData UInterchangeSourceData
---@param ImportAssetParameters FImportAssetParameters
function UInterchangeManager:ImportScene(ContentPath, SourceData, ImportAssetParameters) end
---@param ContentPath FString
---@param SourceData UInterchangeSourceData
---@param ImportAssetParameters FImportAssetParameters
---@param OutImportedObjects TArray<UObject>
function UInterchangeManager:ImportAsset(ContentPath, SourceData, ImportAssetParameters, OutImportedObjects) end
---@param SourceData UInterchangeSourceData
function UInterchangeManager:GetTranslatorForSourceData(SourceData) end
---@param Object UObject
---@param SourceFileIndex int32
function UInterchangeManager:GetSupportedFormatsForObject(Object, SourceFileIndex) end
---@param ForTranslatorType EInterchangeTranslatorType
function UInterchangeManager:GetSupportedFormats(ForTranslatorType) end
---@param ForTranslatorAssetType EInterchangeTranslatorAssetType
---@param ForTranslatorType EInterchangeTranslatorType
---@param bStrictMatchTranslatorType boolean
function UInterchangeManager:GetSupportedAssetTypeFormats(ForTranslatorAssetType, ForTranslatorType, bStrictMatchTranslatorType) end
---@param ClassToMake UClass
function UInterchangeManager:GetRegisteredFactoryClass(ClassToMake) end
function UInterchangeManager:GetInterchangeManagerScripted() end
---@param Asset UObject
function UInterchangeManager:GetAssetImportData(Asset) end
---@param World UObject
---@param bIsAutomated boolean
function UInterchangeManager:ExportScene(World, bIsAutomated) end
---@param Asset UObject
---@param bIsAutomated boolean
function UInterchangeManager:ExportAsset(Asset, bIsAutomated) end
---@param InFilename FString
function UInterchangeManager:CreateSourceData(InFilename) end
---@param SourceData UInterchangeSourceData
---@param bSceneImportOnly boolean
function UInterchangeManager:CanTranslateSourceData(SourceData, bSceneImportOnly) end
---@param Object UObject
---@param OutFilenames TArray<FString>
function UInterchangeManager:CanReimport(Object, OutFilenames) end
function UInterchangeManager:CancelAllTasks() end


---@class UInterchangeMeshUtilities : UObject
local UInterchangeMeshUtilities = {}

---@param SkeletalMesh USkeletalMesh
---@param LODIndex int32
---@param SourceData UInterchangeSourceData
---@param MorphTargetName FString
function UInterchangeMeshUtilities:ScriptedImportMorphTarget(SkeletalMesh, LODIndex, SourceData, MorphTargetName) end


---@class UInterchangePipelineConfigurationBase : UObject
local UInterchangePipelineConfigurationBase = {}

---@param PipelineStacks TArray<FInterchangeStackInfo>
---@param OutPipelines TArray<UInterchangePipelineBase>
---@param SourceData UInterchangeSourceData
---@param Translator UInterchangeTranslatorBase
---@param BaseNodeContainer UInterchangeBaseNodeContainer
---@param ReimportAsset UObject
---@param bSceneImport boolean
---@param bReimport boolean
function UInterchangePipelineConfigurationBase:ScriptedShowTestPlanConfigurationDialog(PipelineStacks, OutPipelines, SourceData, Translator, BaseNodeContainer, ReimportAsset, bSceneImport, bReimport) end
---@param PipelineStacks TArray<FInterchangeStackInfo>
---@param OutPipelines TArray<UInterchangePipelineBase>
---@param SourceData UInterchangeSourceData
---@param Translator UInterchangeTranslatorBase
---@param BaseNodeContainer UInterchangeBaseNodeContainer
function UInterchangePipelineConfigurationBase:ScriptedShowScenePipelineConfigurationDialog(PipelineStacks, OutPipelines, SourceData, Translator, BaseNodeContainer) end
---@param PipelineStacks TArray<FInterchangeStackInfo>
---@param OutPipelines TArray<UInterchangePipelineBase>
---@param SourceData UInterchangeSourceData
---@param Translator UInterchangeTranslatorBase
---@param BaseNodeContainer UInterchangeBaseNodeContainer
---@param ReimportAsset UObject
---@param bSceneImport boolean
function UInterchangePipelineConfigurationBase:ScriptedShowReimportPipelineConfigurationDialog(PipelineStacks, OutPipelines, SourceData, Translator, BaseNodeContainer, ReimportAsset, bSceneImport) end
---@param PipelineStacks TArray<FInterchangeStackInfo>
---@param OutPipelines TArray<UInterchangePipelineBase>
---@param SourceData UInterchangeSourceData
---@param Translator UInterchangeTranslatorBase
---@param BaseNodeContainer UInterchangeBaseNodeContainer
function UInterchangePipelineConfigurationBase:ScriptedShowPipelineConfigurationDialog(PipelineStacks, OutPipelines, SourceData, Translator, BaseNodeContainer) end


---@class UInterchangePipelineStackOverride : UObject
---@field OverridePipelines TArray<FSoftObjectPath>
local UInterchangePipelineStackOverride = {}

---@param PipelineBase UInterchangePythonPipelineBase
function UInterchangePipelineStackOverride:AddPythonPipeline(PipelineBase) end
---@param PipelineBase UInterchangePipelineBase
function UInterchangePipelineStackOverride:AddPipeline(PipelineBase) end
---@param PipelineBase UInterchangeBlueprintPipelineBase
function UInterchangePipelineStackOverride:AddBlueprintPipeline(PipelineBase) end


---@class UInterchangeProjectSettings : UDeveloperSettings
---@field ContentImportSettings FInterchangeContentImportSettings
---@field SceneImportSettings FInterchangeSceneImportSettings
---@field FilePickerClass TSoftClassPtr<UInterchangeFilePickerBase>
---@field bStaticMeshUseSmoothEdgesIfSmoothingInformationIsMissing boolean
---@field GenericPipelineClass TSoftClassPtr<UInterchangePipelineBase>
---@field ConverterDefaultPipeline FSoftObjectPath
---@field InterchangeGroups TArray<FInterchangeGroup>
local UInterchangeProjectSettings = {}



---@class UInterchangeProjectSettingsScript : UObject
local UInterchangeProjectSettingsScript = {}

---@param bIsSceneImport boolean
---@param SourceData UInterchangeSourceData
function UInterchangeProjectSettingsScript:GetPipelineStackFromSourceData(bIsSceneImport, SourceData) end
---@param InterchangeTranslatorPipeline FInterchangeTranslatorPipelines
function UInterchangeProjectSettingsScript:GetPipelineArrayFromTranslatorPipelines(InterchangeTranslatorPipeline) end
---@param InterchangePipelineStack FInterchangePipelineStack
function UInterchangeProjectSettingsScript:GetPipelineArrayFromPipelineStack(InterchangePipelineStack) end


---@class UInterchangePythonPipelineAsset : UObject
---@field PythonClass TSoftClassPtr<UInterchangePythonPipelineBase>
---@field GeneratedPipeline UInterchangePythonPipelineBase
---@field JsonDefaultProperties FString
local UInterchangePythonPipelineAsset = {}



---@class UInterchangePythonPipelineBase : UInterchangePipelineBase
local UInterchangePythonPipelineBase = {}


---@class UInterchangeSceneImportAsset : UObject
local UInterchangeSceneImportAsset = {}


