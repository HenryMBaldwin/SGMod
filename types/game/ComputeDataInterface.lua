---@meta

---@class UBufferDataProvider : UComputeDataProvider
---@field ValueType EComputeDataInterfaceBufferType
---@field ElementCount int32
---@field bClearBeforeUse boolean
local UBufferDataProvider = {}



---@class UComputeDataInterfaceBuffer : UComputeDataInterface
---@field ValueType EComputeDataInterfaceBufferType
---@field bAllowReadWrite boolean
local UComputeDataInterfaceBuffer = {}



---@class UComputeDataInterfaceDispatch : UComputeDataInterface
local UComputeDataInterfaceDispatch = {}


---@class UDispatchDataProvider : UComputeDataProvider
---@field ThreadCount FIntVector
local UDispatchDataProvider = {}



