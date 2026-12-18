---@meta

---@class FComputeGraphDataBindingObjectDesc
---@field Name FName
---@field Type UClass
local FComputeGraphDataBindingObjectDesc = {}



---@class FComputeGraphDataInterfaceDesc
---@field Name FName
---@field BindingObjectName FName
---@field Type UClass
---@field Settings UComputeDataInterface
local FComputeGraphDataInterfaceDesc = {}



---@class FComputeGraphDesc
---@field Kernels TArray<FComputeGraphKernelDesc>
---@field BindingObjects TArray<FComputeGraphDataBindingObjectDesc>
---@field DataInterfaces TArray<FComputeGraphDataInterfaceDesc>
local FComputeGraphDesc = {}



---@class FComputeGraphKernelDesc
---@field Name FName
---@field SourceText FString
---@field EntryPoint FString
---@field GroupSize FIntVector
---@field Inputs TArray<FKernelPin>
---@field Outputs TArray<FKernelPin>
local FComputeGraphKernelDesc = {}



---@class FKernelPin
---@field KernelFunctionName FString
---@field DataInterfaceName FName
---@field DataInterfaceFunctionName FString
---@field bOrphaned boolean
local FKernelPin = {}



---@class UEditableComputeGraph : UComputeGraph
local UEditableComputeGraph = {}


