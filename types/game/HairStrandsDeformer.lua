---@meta

---@class UOptimusGroomAssetComponentSource : UOptimusComponentSource
local UOptimusGroomAssetComponentSource = {}


---@class UOptimusGroomAttributeReadDataInterface : UOptimusComputeDataInterface
---@field GroomAttributeName FName
---@field GroomAttributeGroup EOptimusGroomExecDomain
---@field GroomAttributeType EOptimusGroomAttributeTypes
local UOptimusGroomAttributeReadDataInterface = {}



---@class UOptimusGroomAttributeReadDataProvider : UComputeDataProvider
---@field MeshComponent UMeshComponent
---@field GroomAttributeName FName
---@field GroomAttributeGroup EOptimusGroomExecDomain
---@field GroomAttributeType EOptimusGroomAttributeTypes
local UOptimusGroomAttributeReadDataProvider = {}



---@class UOptimusGroomCollisionComponentSource : UOptimusComponentSource
local UOptimusGroomCollisionComponentSource = {}


---@class UOptimusGroomCollisionReadDataInterface : UOptimusComputeDataInterface
local UOptimusGroomCollisionReadDataInterface = {}


---@class UOptimusGroomCollisionReadDataProvider : UComputeDataProvider
---@field SolverComponent UGroomSolverComponent
local UOptimusGroomCollisionReadDataProvider = {}



---@class UOptimusGroomExecDataInterface : UOptimusComputeDataInterface
---@field Domain EOptimusGroomExecDomain
local UOptimusGroomExecDataInterface = {}



---@class UOptimusGroomExecDataProvider : UComputeDataProvider
---@field MeshComponent UMeshComponent
---@field Domain EOptimusGroomExecDomain
local UOptimusGroomExecDataProvider = {}



---@class UOptimusGroomGuidesReadDataInterface : UOptimusComputeDataInterface
local UOptimusGroomGuidesReadDataInterface = {}


---@class UOptimusGroomGuidesReadDataProvider : UComputeDataProvider
---@field MeshComponent UMeshComponent
local UOptimusGroomGuidesReadDataProvider = {}



---@class UOptimusGroomGuidesWriteDataInterface : UOptimusComputeDataInterface
local UOptimusGroomGuidesWriteDataInterface = {}


---@class UOptimusGroomGuidesWriteDataProvider : UComputeDataProvider
---@field MeshComponent UMeshComponent
local UOptimusGroomGuidesWriteDataProvider = {}



---@class UOptimusGroomMeshesReadDataInterface : UOptimusComputeDataInterface
local UOptimusGroomMeshesReadDataInterface = {}


---@class UOptimusGroomMeshesReadDataProvider : UComputeDataProvider
---@field MeshComponent UMeshComponent
local UOptimusGroomMeshesReadDataProvider = {}



---@class UOptimusGroomSolverComponentSource : UOptimusComponentSource
local UOptimusGroomSolverComponentSource = {}


---@class UOptimusGroomSolverReadDataInterface : UOptimusComputeDataInterface
---@field ResetSimulationTrigger FName
local UOptimusGroomSolverReadDataInterface = {}



---@class UOptimusGroomSolverReadDataProvider : UComputeDataProvider
---@field SolverComponent UGroomSolverComponent
---@field DeformerInstance UOptimusDeformerInstance
local UOptimusGroomSolverReadDataProvider = {}



---@class UOptimusGroomStrandsReadDataInterface : UOptimusComputeDataInterface
local UOptimusGroomStrandsReadDataInterface = {}


---@class UOptimusGroomStrandsReadDataProvider : UComputeDataProvider
---@field MeshComponent UMeshComponent
local UOptimusGroomStrandsReadDataProvider = {}



---@class UOptimusGroomStrandsWriteDataInterface : UOptimusComputeDataInterface
local UOptimusGroomStrandsWriteDataInterface = {}


---@class UOptimusGroomStrandsWriteDataProvider : UComputeDataProvider
---@field MeshComponent UMeshComponent
local UOptimusGroomStrandsWriteDataProvider = {}



