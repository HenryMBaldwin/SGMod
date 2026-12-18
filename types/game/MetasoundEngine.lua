---@meta

---@class FDefaultMetaSoundAssetAutoUpdateSettings
---@field MetaSound FSoftObjectPath
local FDefaultMetaSoundAssetAutoUpdateSettings = {}



---@class FMetaSoundAssetDirectory
---@field Directory FDirectoryPath
local FMetaSoundAssetDirectory = {}



---@class FMetaSoundAsyncAssetDependencies
local FMetaSoundAsyncAssetDependencies = {}


---@class FMetaSoundBuilderNodeInputHandle : FMetasoundFrontendVertexHandle
local FMetaSoundBuilderNodeInputHandle = {}


---@class FMetaSoundBuilderNodeOutputHandle : FMetasoundFrontendVertexHandle
local FMetaSoundBuilderNodeOutputHandle = {}


---@class FMetaSoundBuilderOptions
---@field Name FName
---@field bForceUniqueClassName boolean
---@field bAddToRegistry boolean
---@field ExistingMetaSound TScriptInterface<IMetaSoundDocumentInterface>
local FMetaSoundBuilderOptions = {}



---@class FMetaSoundNodeHandle
---@field NodeID FGuid
local FMetaSoundNodeHandle = {}



---@class FMetaSoundOutput : FSoundGeneratorOutput
local FMetaSoundOutput = {}


---@class FMetaSoundPageSettings
---@field UniqueID FGuid
---@field Name FName
local FMetaSoundPageSettings = {}



---@class FMetaSoundQualitySettings
---@field UniqueID FGuid
---@field Name FName
---@field SampleRate FPerPlatformInt
---@field BlockRate FPerPlatformFloat
local FMetaSoundQualitySettings = {}



---@class FMetaSoundRandomizerTemplate : FMetaSoundFrontendDocumentTemplate
---@field bIsOneShot boolean
---@field Sounds TArray<USoundWave>
---@field Pitch FVector2f
local FMetaSoundRandomizerTemplate = {}



---@class UMetaSoundAssetSubsystem : UEngineSubsystem
local UMetaSoundAssetSubsystem = {}

---@param Directories TArray<FMetaSoundAssetDirectory>
function UMetaSoundAssetSubsystem:UnregisterAssetClassesInDirectories(Directories) end
---@param Directories TArray<FMetaSoundAssetDirectory>
function UMetaSoundAssetSubsystem:RegisterAssetClassesInDirectories(Directories) end


---@class UMetaSoundBuilderBase : UObject
---@field Builder FMetaSoundFrontendDocumentBuilder
local UMetaSoundBuilderBase = {}

---@param Configuration FInstancedStruct
function UMetaSoundBuilderBase:SetTemplate(Configuration) end
---@param NodeInputHandle FMetaSoundBuilderNodeInputHandle
---@param Literal FMetasoundFrontendLiteral
---@param OutResult EMetaSoundBuilderResult
function UMetaSoundBuilderBase:SetNodeInputDefault(NodeInputHandle, Literal, OutResult) end
---@param OutputName FName
---@param NewName FName
---@param OutResult EMetaSoundBuilderResult
function UMetaSoundBuilderBase:SetGraphOutputName(OutputName, NewName, OutResult) end
---@param OutputName FName
---@param DataType FName
---@param OutResult EMetaSoundBuilderResult
function UMetaSoundBuilderBase:SetGraphOutputDataType(OutputName, DataType, OutResult) end
---@param OutputName FName
---@param AccessType EMetasoundFrontendVertexAccessType
---@param OutResult EMetaSoundBuilderResult
function UMetaSoundBuilderBase:SetGraphOutputAccessType(OutputName, AccessType, OutResult) end
---@param InputName FName
---@param NewName FName
---@param OutResult EMetaSoundBuilderResult
function UMetaSoundBuilderBase:SetGraphInputName(InputName, NewName, OutResult) end
---@param InputName FName
---@param Literal FMetasoundFrontendLiteral
---@param OutResult EMetaSoundBuilderResult
---@param PageName FName
function UMetaSoundBuilderBase:SetGraphInputDefault(InputName, Literal, OutResult, PageName) end
---@param InputName FName
---@param DataType FName
---@param OutResult EMetaSoundBuilderResult
function UMetaSoundBuilderBase:SetGraphInputDataType(InputName, DataType, OutResult) end
---@param InputName FName
---@param AccessType EMetasoundFrontendVertexAccessType
---@param OutResult EMetaSoundBuilderResult
function UMetaSoundBuilderBase:SetGraphInputAccessType(InputName, AccessType, OutResult) end
---@param Configuration FInstancedStruct
function UMetaSoundBuilderBase:SetConfiguration(Configuration) end
---@param Name FName
---@param OutResult EMetaSoundBuilderResult
function UMetaSoundBuilderBase:ResetGraphInputDefaults(Name, OutResult) end
function UMetaSoundBuilderBase:RemoveUnusedDependencies() end
---@param InputHandle FMetaSoundBuilderNodeInputHandle
---@param OutResult EMetaSoundBuilderResult
function UMetaSoundBuilderBase:RemoveNodeInputDefault(InputHandle, OutResult) end
---@param NodeHandle FMetaSoundNodeHandle
---@param OutResult EMetaSoundBuilderResult
---@param bRemoveUnusedDependencies boolean
function UMetaSoundBuilderBase:RemoveNode(NodeHandle, OutResult, bRemoveUnusedDependencies) end
---@param InterfaceName FName
---@param OutResult EMetaSoundBuilderResult
function UMetaSoundBuilderBase:RemoveInterface(InterfaceName, OutResult) end
---@param Name FName
---@param OutResult EMetaSoundBuilderResult
function UMetaSoundBuilderBase:RemoveGraphVariable(Name, OutResult) end
---@param Name FName
---@param OutResult EMetaSoundBuilderResult
function UMetaSoundBuilderBase:RemoveGraphOutput(Name, OutResult) end
---@param Name FName
---@param OutResult EMetaSoundBuilderResult
---@param PageName FName
function UMetaSoundBuilderBase:RemoveGraphInputDefault(Name, OutResult, PageName) end
---@param Name FName
---@param OutResult EMetaSoundBuilderResult
function UMetaSoundBuilderBase:RemoveGraphInput(Name, OutResult) end
---@param OutputHandle FMetaSoundBuilderNodeOutputHandle
---@param InputHandle FMetaSoundBuilderNodeInputHandle
function UMetaSoundBuilderBase:NodesAreConnected(OutputHandle, InputHandle) end
---@param OutputHandle FMetaSoundBuilderNodeOutputHandle
function UMetaSoundBuilderBase:NodeOutputIsConnected(OutputHandle) end
---@param InputHandle FMetaSoundBuilderNodeInputHandle
function UMetaSoundBuilderBase:NodeInputIsConnected(InputHandle) end
function UMetaSoundBuilderBase:IsPreset() end
---@param InterfaceName FName
function UMetaSoundBuilderBase:InterfaceIsDeclared(InterfaceName) end
function UMetaSoundBuilderBase:GetRootGraphClassName() end
function UMetaSoundBuilderBase:GetReferencedPresetAsset() end
---@param OutputHandle FMetaSoundBuilderNodeOutputHandle
function UMetaSoundBuilderBase:GetNodeOutputIsConstructorPin(OutputHandle) end
---@param OutputHandle FMetaSoundBuilderNodeOutputHandle
---@param Name FName
---@param DataType FName
---@param OutResult EMetaSoundBuilderResult
function UMetaSoundBuilderBase:GetNodeOutputData(OutputHandle, Name, DataType, OutResult) end
---@param InputHandle FMetaSoundBuilderNodeInputHandle
function UMetaSoundBuilderBase:GetNodeInputIsConstructorPin(InputHandle) end
---@param InputHandle FMetaSoundBuilderNodeInputHandle
---@param OutResult EMetaSoundBuilderResult
function UMetaSoundBuilderBase:GetNodeInputDefault(InputHandle, OutResult) end
---@param InputHandle FMetaSoundBuilderNodeInputHandle
---@param Name FName
---@param DataType FName
---@param OutResult EMetaSoundBuilderResult
function UMetaSoundBuilderBase:GetNodeInputData(InputHandle, Name, DataType, OutResult) end
---@param InputHandle FMetaSoundBuilderNodeInputHandle
---@param OutResult EMetaSoundBuilderResult
function UMetaSoundBuilderBase:GetNodeInputClassDefault(InputHandle, OutResult) end
function UMetaSoundBuilderBase:GetMetaSound() end
---@param VariableName FName
---@param OutResult EMetaSoundBuilderResult
function UMetaSoundBuilderBase:GetGraphVariableDefault(VariableName, OutResult) end
---@param OutResult EMetaSoundBuilderResult
function UMetaSoundBuilderBase:GetGraphOutputNames(OutResult) end
---@param OutResult EMetaSoundBuilderResult
function UMetaSoundBuilderBase:GetGraphInputNames(OutResult) end
---@param InputName FName
---@param OutResult EMetaSoundBuilderResult
---@param PageName FName
function UMetaSoundBuilderBase:GetGraphInputDefault(InputName, OutResult, PageName) end
---@param OutResult EMetaSoundBuilderResult
function UMetaSoundBuilderBase:GetDocumentTemplate(OutResult) end
---@param OutResult EMetaSoundBuilderResult
function UMetaSoundBuilderBase:GetConfiguration(OutResult) end
---@param NodeHandle FMetaSoundNodeHandle
---@param OutResult EMetaSoundBuilderResult
---@param DataType FName
function UMetaSoundBuilderBase:FindNodeOutputsByDataType(NodeHandle, OutResult, DataType) end
---@param NodeHandle FMetaSoundNodeHandle
---@param OutResult EMetaSoundBuilderResult
function UMetaSoundBuilderBase:FindNodeOutputs(NodeHandle, OutResult) end
---@param OutputHandle FMetaSoundBuilderNodeOutputHandle
---@param OutResult EMetaSoundBuilderResult
function UMetaSoundBuilderBase:FindNodeOutputParent(OutputHandle, OutResult) end
---@param NodeHandle FMetaSoundNodeHandle
---@param OutputName FName
---@param OutResult EMetaSoundBuilderResult
function UMetaSoundBuilderBase:FindNodeOutputByName(NodeHandle, OutputName, OutResult) end
---@param NodeHandle FMetaSoundNodeHandle
---@param OutResult EMetaSoundBuilderResult
---@param DataType FName
function UMetaSoundBuilderBase:FindNodeInputsByDataType(NodeHandle, OutResult, DataType) end
---@param NodeHandle FMetaSoundNodeHandle
---@param OutResult EMetaSoundBuilderResult
function UMetaSoundBuilderBase:FindNodeInputs(NodeHandle, OutResult) end
---@param InputHandle FMetaSoundBuilderNodeInputHandle
---@param OutResult EMetaSoundBuilderResult
function UMetaSoundBuilderBase:FindNodeInputParent(InputHandle, OutResult) end
---@param NodeHandle FMetaSoundNodeHandle
---@param InputName FName
---@param OutResult EMetaSoundBuilderResult
function UMetaSoundBuilderBase:FindNodeInputByName(NodeHandle, InputName, OutResult) end
---@param NodeHandle FMetaSoundNodeHandle
---@param OutResult EMetaSoundBuilderResult
function UMetaSoundBuilderBase:FindNodeClassVersion(NodeHandle, OutResult) end
---@param InterfaceName FName
---@param OutResult EMetaSoundBuilderResult
function UMetaSoundBuilderBase:FindInterfaceOutputNodes(InterfaceName, OutResult) end
---@param InterfaceName FName
---@param OutResult EMetaSoundBuilderResult
function UMetaSoundBuilderBase:FindInterfaceInputNodes(InterfaceName, OutResult) end
---@param OutputName FName
---@param OutDataType FName
---@param NodeInputHandle FMetaSoundBuilderNodeInputHandle
---@param OutResult EMetaSoundBuilderResult
function UMetaSoundBuilderBase:FindGraphOutputNode(OutputName, OutDataType, NodeInputHandle, OutResult) end
---@param InputName FName
---@param OutDataType FName
---@param NodeOutputHandle FMetaSoundBuilderNodeOutputHandle
---@param OutResult EMetaSoundBuilderResult
function UMetaSoundBuilderBase:FindGraphInputNode(InputName, OutDataType, NodeOutputHandle, OutResult) end
---@param FromNodeHandle FMetaSoundNodeHandle
---@param ToNodeHandle FMetaSoundNodeHandle
---@param OutResult EMetaSoundBuilderResult
function UMetaSoundBuilderBase:DisconnectNodesByInterfaceBindings(FromNodeHandle, ToNodeHandle, OutResult) end
---@param NodeOutputHandle FMetaSoundBuilderNodeOutputHandle
---@param NodeInputHandle FMetaSoundBuilderNodeInputHandle
---@param OutResult EMetaSoundBuilderResult
function UMetaSoundBuilderBase:DisconnectNodes(NodeOutputHandle, NodeInputHandle, OutResult) end
---@param NodeOutputHandle FMetaSoundBuilderNodeOutputHandle
---@param OutResult EMetaSoundBuilderResult
function UMetaSoundBuilderBase:DisconnectNodeOutput(NodeOutputHandle, OutResult) end
---@param NodeInputHandle FMetaSoundBuilderNodeInputHandle
---@param OutResult EMetaSoundBuilderResult
function UMetaSoundBuilderBase:DisconnectNodeInput(NodeInputHandle, OutResult) end
---@param ReferencedNodeClass TScriptInterface<IMetaSoundDocumentInterface>
---@param OutResult EMetaSoundBuilderResult
function UMetaSoundBuilderBase:ConvertToPreset(ReferencedNodeClass, OutResult) end
---@param OutResult EMetaSoundBuilderResult
function UMetaSoundBuilderBase:ConvertFromPreset(OutResult) end
---@param Output FMetaSoundBuilderNodeOutputHandle
function UMetaSoundBuilderBase:ContainsNodeOutput(Output) end
---@param Input FMetaSoundBuilderNodeInputHandle
function UMetaSoundBuilderBase:ContainsNodeInput(Input) end
---@param Node FMetaSoundNodeHandle
function UMetaSoundBuilderBase:ContainsNode(Node) end
---@param FromNodeHandle FMetaSoundNodeHandle
---@param ToNodeHandle FMetaSoundNodeHandle
---@param OutResult EMetaSoundBuilderResult
function UMetaSoundBuilderBase:ConnectNodesByInterfaceBindings(FromNodeHandle, ToNodeHandle, OutResult) end
---@param NodeOutputHandle FMetaSoundBuilderNodeOutputHandle
---@param NodeInputHandle FMetaSoundBuilderNodeInputHandle
---@param OutResult EMetaSoundBuilderResult
function UMetaSoundBuilderBase:ConnectNodes(NodeOutputHandle, NodeInputHandle, OutResult) end
---@param GraphOutputName FName
---@param NodeOutputHandle FMetaSoundBuilderNodeOutputHandle
---@param OutResult EMetaSoundBuilderResult
function UMetaSoundBuilderBase:ConnectNodeOutputToGraphOutput(GraphOutputName, NodeOutputHandle, OutResult) end
---@param NodeHandle FMetaSoundNodeHandle
---@param OutResult EMetaSoundBuilderResult
function UMetaSoundBuilderBase:ConnectNodeOutputsToMatchingGraphInterfaceOutputs(NodeHandle, OutResult) end
---@param GraphInputName FName
---@param NodeInputHandle FMetaSoundBuilderNodeInputHandle
---@param OutResult EMetaSoundBuilderResult
function UMetaSoundBuilderBase:ConnectNodeInputToGraphInput(GraphInputName, NodeInputHandle, OutResult) end
---@param NodeHandle FMetaSoundNodeHandle
---@param OutResult EMetaSoundBuilderResult
function UMetaSoundBuilderBase:ConnectNodeInputsToMatchingGraphInterfaceInputs(NodeHandle, OutResult) end
---@param SourceNode FMetaSoundNodeHandle
---@param NodeOutputName FName
---@param GraphOutputName FName
---@param OutResult EMetaSoundBuilderResult
function UMetaSoundBuilderBase:ConnectNamedNodeOutputToNamedGraphOutput(SourceNode, NodeOutputName, GraphOutputName, OutResult) end
---@param SourceNode FMetaSoundNodeHandle
---@param NodeOutputName FName
---@param GraphOutput FMetaSoundBuilderNodeInputHandle
---@param OutResult EMetaSoundBuilderResult
function UMetaSoundBuilderBase:ConnectNamedNodeOutputToGraphOutput(SourceNode, NodeOutputName, GraphOutput, OutResult) end
---@param NameBase FName
function UMetaSoundBuilderBase:BuildNewMetaSound(NameBase) end
---@param ExistingMetaSound TScriptInterface<IMetaSoundDocumentInterface>
---@param bForceUniqueClassName boolean
function UMetaSoundBuilderBase:BuildAndOverwriteMetaSound(ExistingMetaSound, bForceUniqueClassName) end
---@param Parent UObject
---@param Options FMetaSoundBuilderOptions
function UMetaSoundBuilderBase:Build(Parent, Options) end
---@param ClassName FMetasoundFrontendClassName
---@param OutResult EMetaSoundBuilderResult
---@param MajorVersion int32
function UMetaSoundBuilderBase:AddNodeByClassName(ClassName, OutResult, MajorVersion) end
---@param NodeClass TScriptInterface<IMetaSoundDocumentInterface>
---@param OutResult EMetaSoundBuilderResult
function UMetaSoundBuilderBase:AddNode(NodeClass, OutResult) end
---@param InterfaceName FName
---@param OutResult EMetaSoundBuilderResult
function UMetaSoundBuilderBase:AddInterface(InterfaceName, OutResult) end
---@param Name FName
---@param OutResult EMetaSoundBuilderResult
function UMetaSoundBuilderBase:AddGraphVariableSetNode(Name, OutResult) end
---@param Name FName
---@param OutResult EMetaSoundBuilderResult
function UMetaSoundBuilderBase:AddGraphVariableGetNode(Name, OutResult) end
---@param Name FName
---@param OutResult EMetaSoundBuilderResult
function UMetaSoundBuilderBase:AddGraphVariableGetDelayedNode(Name, OutResult) end
---@param Name FName
---@param DataType FName
---@param DefaultValue FMetasoundFrontendLiteral
---@param OutResult EMetaSoundBuilderResult
function UMetaSoundBuilderBase:AddGraphVariable(Name, DataType, DefaultValue, OutResult) end
---@param Name FName
---@param DataType FName
---@param DefaultValue FMetasoundFrontendLiteral
---@param OutResult EMetaSoundBuilderResult
---@param bIsConstructorOutput boolean
function UMetaSoundBuilderBase:AddGraphOutputNode(Name, DataType, DefaultValue, OutResult, bIsConstructorOutput) end
---@param Name FName
---@param DataType FName
---@param DefaultValue FMetasoundFrontendLiteral
---@param OutResult EMetaSoundBuilderResult
---@param bIsConstructorInput boolean
function UMetaSoundBuilderBase:AddGraphInputNode(Name, DataType, DefaultValue, OutResult, bIsConstructorInput) end


---@class UMetaSoundBuilderSubsystem : UEngineSubsystem
---@field NamedBuilders TMap<FName, UMetaSoundBuilderBase>
local UMetaSoundBuilderSubsystem = {}

---@param BuilderName FName
function UMetaSoundBuilderSubsystem:UnregisterSourceBuilder(BuilderName) end
---@param BuilderName FName
function UMetaSoundBuilderSubsystem:UnregisterPatchBuilder(BuilderName) end
---@param BuilderName FName
function UMetaSoundBuilderSubsystem:UnregisterBuilder(BuilderName) end
---@param PageName FName
function UMetaSoundBuilderSubsystem:SetTargetPage(PageName) end
---@param BuilderName FName
---@param Builder UMetaSoundSourceBuilder
function UMetaSoundBuilderSubsystem:RegisterSourceBuilder(BuilderName, Builder) end
---@param BuilderName FName
---@param Builder UMetaSoundPatchBuilder
function UMetaSoundBuilderSubsystem:RegisterPatchBuilder(BuilderName, Builder) end
---@param BuilderName FName
---@param Builder UMetaSoundBuilderBase
function UMetaSoundBuilderSubsystem:RegisterBuilder(BuilderName, Builder) end
---@param InInterfaceName FName
function UMetaSoundBuilderSubsystem:IsInterfaceRegistered(InInterfaceName) end
---@param BuilderName FName
function UMetaSoundBuilderSubsystem:FindSourceBuilder(BuilderName) end
---@param BuilderName FName
function UMetaSoundBuilderSubsystem:FindPatchBuilder(BuilderName) end
---@param InMetaSoundPreset TScriptInterface<IMetaSoundDocumentInterface>
---@param bFollowPresetChain boolean
function UMetaSoundBuilderSubsystem:FindParentBuilderOfPreset(InMetaSoundPreset, bFollowPresetChain) end
---@param InMetaSound TScriptInterface<IMetaSoundDocumentInterface>
function UMetaSoundBuilderSubsystem:FindBuilderOfDocument(InMetaSound) end
---@param BuilderName FName
function UMetaSoundBuilderSubsystem:FindBuilder(BuilderName) end
---@param Value FString
---@param DataType FName
function UMetaSoundBuilderSubsystem:CreateStringMetaSoundLiteral(Value, DataType) end
---@param Value TArray<FString>
---@param DataType FName
function UMetaSoundBuilderSubsystem:CreateStringArrayMetaSoundLiteral(Value, DataType) end
---@param BuilderName FName
---@param ReferencedSourceClass TScriptInterface<IMetaSoundDocumentInterface>
---@param OutResult EMetaSoundBuilderResult
function UMetaSoundBuilderSubsystem:CreateSourcePresetBuilder(BuilderName, ReferencedSourceClass, OutResult) end
---@param BuilderName FName
---@param OnPlayNodeOutput FMetaSoundBuilderNodeOutputHandle
---@param OnFinishedNodeInput FMetaSoundBuilderNodeInputHandle
---@param AudioOutNodeInputs TArray<FMetaSoundBuilderNodeInputHandle>
---@param OutResult EMetaSoundBuilderResult
---@param OutputFormat EMetaSoundOutputAudioFormat
---@param bIsOneShot boolean
function UMetaSoundBuilderSubsystem:CreateSourceBuilder(BuilderName, OnPlayNodeOutput, OnFinishedNodeInput, AudioOutNodeInputs, OutResult, OutputFormat, bIsOneShot) end
---@param BuilderName FName
---@param ReferencedPatchClass TScriptInterface<IMetaSoundDocumentInterface>
---@param OutResult EMetaSoundBuilderResult
function UMetaSoundBuilderSubsystem:CreatePatchPresetBuilder(BuilderName, ReferencedPatchClass, OutResult) end
---@param BuilderName FName
---@param OutResult EMetaSoundBuilderResult
function UMetaSoundBuilderSubsystem:CreatePatchBuilder(BuilderName, OutResult) end
---@param Value UObject
function UMetaSoundBuilderSubsystem:CreateObjectMetaSoundLiteral(Value) end
---@param Value TArray<UObject>
function UMetaSoundBuilderSubsystem:CreateObjectArrayMetaSoundLiteral(Value) end
---@param Param FAudioParameter
function UMetaSoundBuilderSubsystem:CreateMetaSoundLiteralFromParam(Param) end
---@param Value int32
---@param DataType FName
function UMetaSoundBuilderSubsystem:CreateIntMetaSoundLiteral(Value, DataType) end
---@param Value TArray<int32>
---@param DataType FName
function UMetaSoundBuilderSubsystem:CreateIntArrayMetaSoundLiteral(Value, DataType) end
---@param Value float
---@param DataType FName
function UMetaSoundBuilderSubsystem:CreateFloatMetaSoundLiteral(Value, DataType) end
---@param Value TArray<float>
---@param DataType FName
function UMetaSoundBuilderSubsystem:CreateFloatArrayMetaSoundLiteral(Value, DataType) end
---@param Value boolean
---@param DataType FName
function UMetaSoundBuilderSubsystem:CreateBoolMetaSoundLiteral(Value, DataType) end
---@param Value TArray<boolean>
---@param DataType FName
function UMetaSoundBuilderSubsystem:CreateBoolArrayMetaSoundLiteral(Value, DataType) end


---@class UMetaSoundCacheSubsystem : UAudioEngineSubsystem
local UMetaSoundCacheSubsystem = {}

---@param InMetaSound UMetaSoundSource
---@param InNumInstances int32
function UMetaSoundCacheSubsystem:TouchOrPrecacheMetaSound(InMetaSound, InNumInstances) end
---@param InMetaSound UMetaSoundSource
function UMetaSoundCacheSubsystem:RemoveCachedOperatorsForMetaSound(InMetaSound) end
---@param InMetaSound UMetaSoundSource
---@param InNumInstances int32
function UMetaSoundCacheSubsystem:PrecacheMetaSound(InMetaSound, InNumInstances) end


---@class UMetaSoundOutputSubsystem : UWorldSubsystem
local UMetaSoundOutputSubsystem = {}

---@param AudioComponent UAudioComponent
---@param OutputName FName
---@param OnOutputValueChanged FWatchOutputOnOutputValueChanged
---@param AnalyzerName FName
---@param AnalyzerOutputName FName
function UMetaSoundOutputSubsystem:WatchOutput(AudioComponent, OutputName, OnOutputValueChanged, AnalyzerName, AnalyzerOutputName) end
---@param AudioComponent UAudioComponent
---@param OutputName FName
---@param OnOutputValueChanged FUnwatchOutputOnOutputValueChanged
---@param AnalyzerName FName
---@param AnalyzerOutputName FName
function UMetaSoundOutputSubsystem:UnwatchOutput(AudioComponent, OutputName, OnOutputValueChanged, AnalyzerName, AnalyzerOutputName) end


---@class UMetaSoundPatch : UObject
---@field RootMetaSoundDocument FMetasoundFrontendDocument
---@field ReferencedAssetClassKeys TSet<FString>
---@field ReferencedAssetClassObjects TSet<UObject>
local UMetaSoundPatch = {}



---@class UMetaSoundPatchBuilder : UMetaSoundBuilderBase
local UMetaSoundPatchBuilder = {}


---@class UMetaSoundQualityHelper : UObject
local UMetaSoundQualityHelper = {}

function UMetaSoundQualityHelper:GetQualityNames() end


---@class UMetaSoundSettings : UDeveloperSettings
---@field bAutoUpdateLogWarningOnDroppedConnection boolean
---@field DirectoriesToRegister TArray<FDirectoryPath>
---@field TargetPageName FName
---@field DefaultPageSettings FMetaSoundPageSettings
---@field PageSettings TArray<FMetaSoundPageSettings>
---@field QualitySettings TArray<FMetaSoundQualitySettings>
local UMetaSoundSettings = {}



---@class UMetaSoundSource : USoundWaveProcedural
---@field RootMetaSoundDocument FMetasoundFrontendDocument
---@field ReferencedAssetClassKeys TSet<FString>
---@field ReferencedAssetClassObjects TSet<UObject>
---@field OutputFormat EMetaSoundOutputAudioFormat
---@field ChannelAgnosticFormatChooser EMetasoundChannelAgnosticSourceFormatChooser
---@field ChannelAgnosticCustomFormat FName
local UMetaSoundSource = {}



---@class UMetaSoundSourceBuilder : UMetaSoundBuilderBase
local UMetaSoundSourceBuilder = {}

---@param SampleRate int32
function UMetaSoundSourceBuilder:SetSampleRateOverride(SampleRate) end
---@param Quality FName
function UMetaSoundSourceBuilder:SetQuality(Quality) end
---@param OutputFormat EMetaSoundOutputAudioFormat
---@param OutResult EMetaSoundBuilderResult
function UMetaSoundSourceBuilder:SetFormat(OutputFormat, OutResult) end
---@param BlockRate float
function UMetaSoundSourceBuilder:SetBlockRateOverride(BlockRate) end
function UMetaSoundSourceBuilder:GetLiveUpdatesEnabled() end
---@param Parent UObject
---@param AudioComponent UAudioComponent
---@param OnCreateGenerator FAuditionOnCreateGenerator
---@param bLiveUpdatesEnabled boolean
function UMetaSoundSourceBuilder:Audition(Parent, AudioComponent, OnCreateGenerator, bLiveUpdatesEnabled) end


---@class UMetasoundEditorGraphBase : UEdGraph
local UMetasoundEditorGraphBase = {}


---@class UMetasoundFrontendLiteralBlueprintAccess : UBlueprintFunctionLibrary
local UMetasoundFrontendLiteralBlueprintAccess = {}

---@param Literal FMetasoundFrontendLiteral
function UMetasoundFrontendLiteralBlueprintAccess:GetType(Literal) end
---@param Literal FMetasoundFrontendLiteral
---@param OutResult EMetaSoundBuilderResult
function UMetasoundFrontendLiteralBlueprintAccess:GetStringValueFromLiteral(Literal, OutResult) end
---@param Literal FMetasoundFrontendLiteral
---@param OutResult EMetaSoundBuilderResult
function UMetasoundFrontendLiteralBlueprintAccess:GetStringArrayValueFromLiteral(Literal, OutResult) end
---@param Literal FMetasoundFrontendLiteral
---@param OutResult EMetaSoundBuilderResult
function UMetasoundFrontendLiteralBlueprintAccess:GetObjectValueFromLiteral(Literal, OutResult) end
---@param Literal FMetasoundFrontendLiteral
---@param OutResult EMetaSoundBuilderResult
function UMetasoundFrontendLiteralBlueprintAccess:GetObjectArrayValueFromLiteral(Literal, OutResult) end
---@param InLiteral FMetasoundFrontendLiteral
function UMetasoundFrontendLiteralBlueprintAccess:GetMetaSoundLiteralAsStringArray(InLiteral) end
---@param InLiteral FMetasoundFrontendLiteral
function UMetasoundFrontendLiteralBlueprintAccess:GetMetaSoundLiteralAsString(InLiteral) end
---@param InLiteral FMetasoundFrontendLiteral
function UMetasoundFrontendLiteralBlueprintAccess:GetMetaSoundLiteralAsObjectArray(InLiteral) end
---@param InLiteral FMetasoundFrontendLiteral
function UMetasoundFrontendLiteralBlueprintAccess:GetMetaSoundLiteralAsObject(InLiteral) end
---@param InLiteral FMetasoundFrontendLiteral
function UMetasoundFrontendLiteralBlueprintAccess:GetMetaSoundLiteralAsIntegerArray(InLiteral) end
---@param InLiteral FMetasoundFrontendLiteral
function UMetasoundFrontendLiteralBlueprintAccess:GetMetaSoundLiteralAsInteger(InLiteral) end
---@param InLiteral FMetasoundFrontendLiteral
function UMetasoundFrontendLiteralBlueprintAccess:GetMetaSoundLiteralAsFloatArray(InLiteral) end
---@param InLiteral FMetasoundFrontendLiteral
function UMetasoundFrontendLiteralBlueprintAccess:GetMetaSoundLiteralAsFloat(InLiteral) end
---@param InLiteral FMetasoundFrontendLiteral
function UMetasoundFrontendLiteralBlueprintAccess:GetMetaSoundLiteralAsBoolArray(InLiteral) end
---@param InLiteral FMetasoundFrontendLiteral
function UMetasoundFrontendLiteralBlueprintAccess:GetMetaSoundLiteralAsBool(InLiteral) end
---@param Literal FMetasoundFrontendLiteral
---@param OutResult EMetaSoundBuilderResult
function UMetasoundFrontendLiteralBlueprintAccess:GetIntValueFromLiteral(Literal, OutResult) end
---@param Literal FMetasoundFrontendLiteral
---@param OutResult EMetaSoundBuilderResult
function UMetasoundFrontendLiteralBlueprintAccess:GetIntArrayValueFromLiteral(Literal, OutResult) end
---@param Literal FMetasoundFrontendLiteral
---@param OutResult EMetaSoundBuilderResult
function UMetasoundFrontendLiteralBlueprintAccess:GetFloatValueFromLiteral(Literal, OutResult) end
---@param Literal FMetasoundFrontendLiteral
---@param OutResult EMetaSoundBuilderResult
function UMetasoundFrontendLiteralBlueprintAccess:GetFloatArrayValueFromLiteral(Literal, OutResult) end
---@param Literal FMetasoundFrontendLiteral
---@param OutResult EMetaSoundBuilderResult
function UMetasoundFrontendLiteralBlueprintAccess:GetBoolValueFromLiteral(Literal, OutResult) end
---@param Literal FMetasoundFrontendLiteral
---@param OutResult EMetaSoundBuilderResult
function UMetasoundFrontendLiteralBlueprintAccess:GetBoolArrayValueFromLiteral(Literal, OutResult) end
---@param LiteralA FMetasoundFrontendLiteral
---@param LiteralB FMetasoundFrontendLiteral
function UMetasoundFrontendLiteralBlueprintAccess:EqualEqual_MetaSoundLiteral(LiteralA, LiteralB) end
---@param Value FString
function UMetasoundFrontendLiteralBlueprintAccess:CreateStringMetaSoundLiteral(Value) end
---@param Value TArray<FString>
function UMetasoundFrontendLiteralBlueprintAccess:CreateStringArrayMetaSoundLiteral(Value) end
---@param Value UObject
function UMetasoundFrontendLiteralBlueprintAccess:CreateObjectMetaSoundLiteral(Value) end
---@param Value TArray<UObject>
function UMetasoundFrontendLiteralBlueprintAccess:CreateObjectArrayMetaSoundLiteral(Value) end
---@param InStringArray TArray<FString>
function UMetasoundFrontendLiteralBlueprintAccess:CreateMetaSoundLiteralFromStringArray(InStringArray) end
---@param InString FString
function UMetasoundFrontendLiteralBlueprintAccess:CreateMetaSoundLiteralFromString(InString) end
---@param Param FAudioParameter
function UMetasoundFrontendLiteralBlueprintAccess:CreateMetaSoundLiteralFromParam(Param) end
---@param InObjectArray TArray<UObject>
function UMetasoundFrontendLiteralBlueprintAccess:CreateMetaSoundLiteralFromObjectArray(InObjectArray) end
---@param InObject UObject
function UMetasoundFrontendLiteralBlueprintAccess:CreateMetaSoundLiteralFromObject(InObject) end
---@param InIntegerArray TArray<int32>
function UMetasoundFrontendLiteralBlueprintAccess:CreateMetaSoundLiteralFromIntegerArray(InIntegerArray) end
---@param InInteger int32
function UMetasoundFrontendLiteralBlueprintAccess:CreateMetaSoundLiteralFromInteger(InInteger) end
---@param InFloatArray TArray<float>
function UMetasoundFrontendLiteralBlueprintAccess:CreateMetaSoundLiteralFromFloatArray(InFloatArray) end
---@param InFloat float
function UMetasoundFrontendLiteralBlueprintAccess:CreateMetaSoundLiteralFromFloat(InFloat) end
---@param InBooleanArray TArray<boolean>
function UMetasoundFrontendLiteralBlueprintAccess:CreateMetaSoundLiteralFromBooleanArray(InBooleanArray) end
---@param InBoolean boolean
function UMetasoundFrontendLiteralBlueprintAccess:CreateMetaSoundLiteralFromBoolean(InBoolean) end
---@param InAudioParameter FAudioParameter
function UMetasoundFrontendLiteralBlueprintAccess:CreateMetaSoundLiteralFromAudioParameter(InAudioParameter) end
---@param Value int32
function UMetasoundFrontendLiteralBlueprintAccess:CreateIntMetaSoundLiteral(Value) end
---@param Value TArray<int32>
function UMetasoundFrontendLiteralBlueprintAccess:CreateIntArrayMetaSoundLiteral(Value) end
---@param Value float
function UMetasoundFrontendLiteralBlueprintAccess:CreateFloatMetaSoundLiteral(Value) end
---@param Value TArray<float>
function UMetasoundFrontendLiteralBlueprintAccess:CreateFloatArrayMetaSoundLiteral(Value) end
---@param Value boolean
function UMetasoundFrontendLiteralBlueprintAccess:CreateBoolMetaSoundLiteral(Value) end
---@param Value TArray<boolean>
function UMetasoundFrontendLiteralBlueprintAccess:CreateBoolArrayMetaSoundLiteral(Value) end
---@param Literal FMetasoundFrontendLiteral
function UMetasoundFrontendLiteralBlueprintAccess:Conv_MetaSoundLiteralToString(Literal) end


---@class UMetasoundGeneratorHandle : UObject
local UMetasoundGeneratorHandle = {}

---@param OutputName FName
---@param OnOutputValueChanged FWatchOutputOnOutputValueChanged
---@param AnalyzerName FName
---@param AnalyzerOutputName FName
function UMetasoundGeneratorHandle:WatchOutput(OutputName, OnOutputValueChanged, AnalyzerName, AnalyzerOutputName) end
function UMetasoundGeneratorHandle:UpdateWatchers() end
function UMetasoundGeneratorHandle:GetCPUCoreUtilization() end
---@param Enable boolean
function UMetasoundGeneratorHandle:EnableRuntimeRenderTiming(Enable) end
---@param OnComponent UAudioComponent
function UMetasoundGeneratorHandle:CreateMetaSoundGeneratorHandle(OnComponent) end
---@param Pack UMetasoundParameterPack
function UMetasoundGeneratorHandle:ApplyParameterPack(Pack) end


---@class UMetasoundOutputBlueprintAccess : UBlueprintFunctionLibrary
local UMetasoundOutputBlueprintAccess = {}

---@param Output FMetaSoundOutput
function UMetasoundOutputBlueprintAccess:IsTime(Output) end
---@param Output FMetaSoundOutput
function UMetasoundOutputBlueprintAccess:IsString(Output) end
---@param Output FMetaSoundOutput
function UMetasoundOutputBlueprintAccess:IsInt32(Output) end
---@param Output FMetaSoundOutput
function UMetasoundOutputBlueprintAccess:IsFloat(Output) end
---@param Output FMetaSoundOutput
function UMetasoundOutputBlueprintAccess:IsBool(Output) end
---@param Output FMetaSoundOutput
---@param Success boolean
function UMetasoundOutputBlueprintAccess:GetTimeSeconds(Output, Success) end
---@param Output FMetaSoundOutput
---@param Success boolean
function UMetasoundOutputBlueprintAccess:GetString(Output, Success) end
---@param Output FMetaSoundOutput
---@param Success boolean
function UMetasoundOutputBlueprintAccess:GetInt32(Output, Success) end
---@param Output FMetaSoundOutput
---@param Success boolean
function UMetasoundOutputBlueprintAccess:GetFloat(Output, Success) end
---@param Output FMetaSoundOutput
---@param Success boolean
function UMetasoundOutputBlueprintAccess:GetBool(Output, Success) end


