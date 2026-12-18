---@meta

---@class FDataRegistrySourceToAdd
---@field RegistryToAddTo FName
---@field AssetPriority int32
---@field bClientSource boolean
---@field bServerSource boolean
---@field DataTableToAdd TSoftObjectPtr<UDataTable>
---@field CurveTableToAdd TSoftObjectPtr<UCurveTable>
local FDataRegistrySourceToAdd = {}



---@class FGameFeatureComponentEntry
---@field ActorClass TSoftClassPtr<AActor>
---@field ComponentClass TSoftClassPtr<UActorComponent>
---@field bClientComponent boolean
---@field bServerComponent boolean
---@field AdditionFlags uint8
local FGameFeatureComponentEntry = {}



---@class FGameFeaturePluginIdentifier
local FGameFeaturePluginIdentifier = {}


---@class FGameFeaturePluginInfo
---@field GfpUri FString
---@field Dependencies TArray<FName>
---@field ImplicitDependencies TArray<FName>
local FGameFeaturePluginInfo = {}



---@class FGameFeaturePluginStateMachineProperties
---@field GameFeatureData UGameFeatureData
local FGameFeaturePluginStateMachineProperties = {}



---@class FInstallBundlePluginProtocolOptions
local FInstallBundlePluginProtocolOptions = {}


---@class IGameFeatureStateChangeObserver : IInterface
local IGameFeatureStateChangeObserver = {}


---@class UDefaultGameFeaturesProjectPolicies : UGameFeaturesProjectPolicies
local UDefaultGameFeaturesProjectPolicies = {}


---@class UGameFeatureAction : UObject
local UGameFeatureAction = {}


---@class UGameFeatureAction_AddActorFactory : UGameFeatureAction
local UGameFeatureAction_AddActorFactory = {}


---@class UGameFeatureAction_AddCheats : UGameFeatureAction
---@field CheatManagers TArray<TSoftClassPtr<UCheatManagerExtension>>
---@field bLoadCheatManagersAsync boolean
---@field SpawnedCheatManagers TArray<TWeakObjectPtr<UCheatManagerExtension>>
local UGameFeatureAction_AddCheats = {}



---@class UGameFeatureAction_AddChunkOverride : UGameFeatureAction
local UGameFeatureAction_AddChunkOverride = {}


---@class UGameFeatureAction_AddComponents : UGameFeatureAction
---@field ComponentList TArray<FGameFeatureComponentEntry>
local UGameFeatureAction_AddComponents = {}



---@class UGameFeatureAction_AddWPContent : UGameFeatureAction
---@field ContentBundleDescriptor UContentBundleDescriptor
local UGameFeatureAction_AddWPContent = {}



---@class UGameFeatureAction_AddWorldPartitionContent : UGameFeatureAction
---@field ExternalDataLayerAsset UExternalDataLayerAsset
---@field RequiredCVar FName
local UGameFeatureAction_AddWorldPartitionContent = {}



---@class UGameFeatureAction_AudioActionBase : UGameFeatureAction
local UGameFeatureAction_AudioActionBase = {}


---@class UGameFeatureAction_DataRegistry : UGameFeatureAction
---@field RegistriesToAdd TArray<TSoftObjectPtr<UDataRegistry>>
---@field bPreloadInEditor boolean
---@field bPreloadInCommandlets boolean
local UGameFeatureAction_DataRegistry = {}



---@class UGameFeatureAction_DataRegistrySource : UGameFeatureAction
---@field SourcesToAdd TArray<FDataRegistrySourceToAdd>
---@field bPreloadInEditor boolean
local UGameFeatureAction_DataRegistrySource = {}



---@class UGameFeatureData : UPrimaryDataAsset
---@field Actions TArray<UGameFeatureAction>
---@field PrimaryAssetTypesToScan TArray<FPrimaryAssetTypeInfo>
local UGameFeatureData = {}

---@param GFD UGameFeatureData
---@param PluginName FString
function UGameFeatureData:GetPluginName(GFD, PluginName) end


---@class UGameFeatureOptionalContentInstaller : UObject
local UGameFeatureOptionalContentInstaller = {}


---@class UGameFeaturePluginStateMachine : UObject
---@field StateProperties FGameFeaturePluginStateMachineProperties
local UGameFeaturePluginStateMachine = {}



---@class UGameFeatureVersePathMapperCommandlet : UCommandlet
local UGameFeatureVersePathMapperCommandlet = {}


---@class UGameFeaturesProjectPolicies : UObject
local UGameFeaturesProjectPolicies = {}


---@class UGameFeaturesSubsystem : UEngineSubsystem
---@field GameFeaturePluginStateMachines TMap<int64, UGameFeaturePluginStateMachine>
---@field GameFeaturesByIdentifier TMap<FString, UGameFeaturePluginStateMachine>
---@field TerminalGameFeaturePluginStateMachines TArray<UGameFeaturePluginStateMachine>
---@field Observers TArray<UObject>
---@field GameSpecificPolicies UGameFeaturesProjectPolicies
local UGameFeaturesSubsystem = {}



---@class UGameFeaturesSubsystemSettings : UDeveloperSettings
---@field GameFeaturesManagerClassName FSoftClassPath
---@field EnabledPlugins TArray<FString>
---@field DisabledPlugins TArray<FString>
---@field AdditionalPluginMetadataKeys TArray<FString>
local UGameFeaturesSubsystemSettings = {}



---@class UIrisFilterGameFeatureAction : UGameFeatureAction
---@field FilterDefinition FNetObjectFilterDefinition
local UIrisFilterGameFeatureAction = {}



