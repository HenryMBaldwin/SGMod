---@meta

---@class FArrayShaderValue
---@field ArrayOfValues TArray<uint8>
local FArrayShaderValue = {}



---@class FComputeGraphEdge
---@field KernelIndex int32
---@field KernelBindingIndex int32
---@field DataInterfaceIndex int32
---@field DataInterfaceBindingIndex int32
---@field bKernelInput boolean
---@field BindingFunctionNameOverride FString
---@field BindingFunctionNamespace FString
local FComputeGraphEdge = {}



---@class FComputeGraphInstance
---@field DataProviders TArray<UComputeDataProvider>
local FComputeGraphInstance = {}



---@class FComputeKernelDefinition
---@field Symbol FString
---@field Define FString
local FComputeKernelDefinition = {}



---@class FComputeKernelDefinitionSet
---@field Defines TArray<FComputeKernelDefinition>
local FComputeKernelDefinitionSet = {}



---@class FComputeKernelPermutationBool
---@field Name FString
---@field Value boolean
local FComputeKernelPermutationBool = {}



---@class FComputeKernelPermutationSet
---@field BooleanOptions TArray<FComputeKernelPermutationBool>
local FComputeKernelPermutationSet = {}



---@class FComputeKernelPermutationVector
---@field Permutations TMap<FString, uint32>
---@field BitCount uint32
local FComputeKernelPermutationVector = {}



---@class FShaderFunctionDefinition
---@field Name FString
---@field ParamTypes TArray<FShaderParamTypeDefinition>
---@field bHasReturnType boolean
local FShaderFunctionDefinition = {}



---@class FShaderParamTypeDefinition
---@field TypeDeclaration FString
---@field Name FString
---@field ValueType FShaderValueTypeHandle
---@field ArrayElementCount uint16
---@field BindingType EShaderParamBindingType
---@field ResourceType EShaderResourceType
---@field Modifier EShaderParamModifier
local FShaderParamTypeDefinition = {}



---@class FShaderValueContainer
---@field ShaderValue TArray<uint8>
---@field ArrayList TArray<FArrayShaderValue>
local FShaderValueContainer = {}



---@class FShaderValueType
---@field Type EShaderFundamentalType
---@field DimensionType EShaderFundamentalDimensionType
---@field Name FName
---@field bIsDynamicArray boolean
local FShaderValueType = {}



---@class FShaderValueTypeHandle
local FShaderValueTypeHandle = {}


---@class UComputeDataInterface : UObject
local UComputeDataInterface = {}


---@class UComputeDataProvider : UObject
local UComputeDataProvider = {}


---@class UComputeGraph : UObject
---@field KernelInvocations TArray<UComputeKernel>
---@field DataInterfaces TArray<UComputeDataInterface>
---@field GraphEdges TArray<FComputeGraphEdge>
---@field Bindings TArray<UClass>
---@field DataInterfaceToBinding TArray<int32>
local UComputeGraph = {}



---@class UComputeGraphComponent : UActorComponent
---@field ComputeGraph UComputeGraph
---@field DataProviderTemplates TArray<UComputeDataProvider>
---@field ComputeGraphInstance FComputeGraphInstance
local UComputeGraphComponent = {}

function UComputeGraphComponent:QueueExecute() end
---@param InDataInterfaceIndex int32
---@param InOutDataProvider UObject
function UComputeGraphComponent:InitializeProvider(InDataInterfaceIndex, InOutDataProvider) end
---@param InBindingIndex int32
function UComputeGraphComponent:GetBindingObject(InBindingIndex) end


---@class UComputeKernel : UObject
---@field KernelSource UComputeKernelSource
---@field KernelFlags int32
local UComputeKernel = {}



---@class UComputeKernelSource : UObject
---@field EntryPoint FString
---@field GroupSize FIntVector
local UComputeKernelSource = {}



---@class UComputeKernelSourceWithText : UComputeKernelSource
local UComputeKernelSourceWithText = {}


---@class UComputeSource : UObject
---@field AdditionalSources TArray<UComputeSource>
local UComputeSource = {}



