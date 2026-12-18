---@meta

---@class FMassChildOfFragment : FMassFragment
---@field Parent FMassEntityHandle
local FMassChildOfFragment = {}



---@class FMassChildOfRelation : FMassRelation
local FMassChildOfRelation = {}


---@class FMassDebugLogFragment : FMassFragment
---@field LogOwner TWeakObjectPtr<UObject>
local FMassDebugLogFragment = {}



---@class FMassEntityLinkFragment : FMassConstSharedFragment
---@field LinkedEntityHandle FMassEntityHandle
local FMassEntityLinkFragment = {}



---@class FMassEntityObserverClassesMap
---@field Container TMap<UScriptStruct, FMassProcessorClassCollection>
local FMassEntityObserverClassesMap = {}



---@class FMassEntityView
local FMassEntityView = {}


---@class FMassGenericDebugEvent
local FMassGenericDebugEvent = {}


---@class FMassObserverExecutionContext
local FMassObserverExecutionContext = {}


---@class FMassObserverManager
---@field ElementObservers FMassObserversMap
local FMassObserverManager = {}



---@class FMassObserversMap
---@field Container TMap<UScriptStruct, FMassRuntimePipeline>
local FMassObserversMap = {}



---@class FMassProcessingContext_DEPRECATED
---@field DeltaSeconds float
---@field AuxData FInstancedStruct
---@field bFlushCommandBuffer boolean
local FMassProcessingContext_DEPRECATED = {}



---@class FMassProcessingPhaseConfig
---@field PhaseName FName
---@field PhaseGroupClass TSubclassOf<UMassCompositeProcessor>
---@field ProcessorCDOs TArray<UMassProcessor>
local FMassProcessingPhaseConfig = {}



---@class FMassProcessorClassCollection
---@field ClassCollection TArray<TSubclassOf<UMassProcessor>>
local FMassProcessorClassCollection = {}



---@class FMassProcessorExecutionOrder
---@field ExecuteInGroup FName
---@field ExecuteBefore TArray<FName>
---@field ExecuteAfter TArray<FName>
local FMassProcessorExecutionOrder = {}



---@class FMassRelation : FMassTag
local FMassRelation = {}


---@class FMassRelationFragment : FMassFragment
local FMassRelationFragment = {}


---@class FMassRelationMappingFragment : FMassFragment
local FMassRelationMappingFragment = {}


---@class FMassRuntimePipeline
---@field Processors TArray<UMassProcessor>
local FMassRuntimePipeline = {}



---@class FProcessorAuxDataBase
local FProcessorAuxDataBase = {}


---@class UMassChildOfRelationEntityCreation : UMassRelationEntityCreation
local UMassChildOfRelationEntityCreation = {}


---@class UMassCompositeProcessor : UMassProcessor
---@field ChildPipeline FMassRuntimePipeline
---@field GroupName FName
local UMassCompositeProcessor = {}



---@class UMassEntitySettings : UMassModuleSettings
---@field ChunkMemorySize uint32
---@field DumpDependencyGraphFileName FString
---@field ProcessingPhasesConfig FMassProcessingPhaseConfig
---@field ProcessorCDOs TArray<UMassProcessor>
local UMassEntitySettings = {}



---@class UMassEntitySubsystem : UMassSubsystemBase
local UMassEntitySubsystem = {}


---@class UMassModuleSettings : UObject
local UMassModuleSettings = {}


---@class UMassObserverProcessor : UMassProcessor
---@field ObservedType UScriptStruct
---@field ObservedTypes TArray<UScriptStruct>
---@field bAutoRegisterWithObserverRegistry boolean
local UMassObserverProcessor = {}



---@class UMassObserverRegistry : UObject
---@field FragmentObservers FMassEntityObserverClassesMap
---@field TagObservers FMassEntityObserverClassesMap
local UMassObserverRegistry = {}



---@class UMassProcessor : UObject
---@field ExecutionOrder FMassProcessorExecutionOrder
---@field ProcessingPhase EMassProcessingPhase
---@field ExecutionFlags uint8
---@field bAutoRegisterWithProcessingPhases boolean
---@field bRequiresGameThreadExecution boolean
---@field bAggregateRequirements boolean
---@field ActivationState EActivationState
---@field ExecutionPriority int16
local UMassProcessor = {}



---@class UMassRelationEntityCreation : UMassRelationObserver
local UMassRelationEntityCreation = {}


---@class UMassRelationEntityDestruction : UMassRelationObserver
local UMassRelationEntityDestruction = {}


---@class UMassRelationEntityGuardDog : UMassRelationObserver
local UMassRelationEntityGuardDog = {}


---@class UMassRelationObserver : UMassObserverProcessor
local UMassRelationObserver = {}


---@class UMassRelationRoleDestruction : UMassRelationObserver
local UMassRelationRoleDestruction = {}


---@class UMassSettings : UDeveloperSettings
---@field ModuleSettings TMap<FName, UMassModuleSettings>
local UMassSettings = {}



---@class UMassSubsystemBase : UWorldSubsystem
local UMassSubsystemBase = {}


---@class UMassTickableSubsystemBase : UTickableWorldSubsystem
local UMassTickableSubsystemBase = {}


