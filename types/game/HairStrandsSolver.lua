---@meta

---@class FAddSolverDeformerDataflowNode : FDataflowSimulationNode
---@field PhysicsSolvers TArray<FDataflowSimulationProperty>
---@field SimulationTime FDataflowSimulationTime
---@field MeshDeformer UMeshDeformer
---@field DeformerNumericInputs TArray<FDataflowNumericTypes>
---@field DeformerVectorInputs TArray<FDataflowVectorTypes>
---@field DeformerStringInputs TArray<FDataflowStringTypes>
---@field DeformerBoolInputs TArray<FDataflowBoolTypes>
---@field DeformerTransformInputs TArray<FDataflowTransformTypes>
---@field DeformerNumericArrays TArray<FDataflowNumericArrayTypes>
---@field DeformerVectorArrays TArray<FDataflowVectorArrayTypes>
---@field DeformerStringArrays TArray<FDataflowStringArrayTypes>
---@field DeformerBoolArrays TArray<FDataflowBoolArrayTypes>
---@field DeformerTransformArrays TArray<FDataflowTransformArrayTypes>
local FAddSolverDeformerDataflowNode = {}



---@class FDataflowGroomSolverProxy : FDataflowPhysicsSolverProxy
local FDataflowGroomSolverProxy = {}


---@class FGroomSolverSettings
---@field MaxLODDistance float
---@field MinLODDistance float
---@field MaxPointsCount float
local FGroomSolverSettings = {}



---@class UGroomSolverComponent : UMeshComponent
---@field SolverSettings FGroomSolverSettings
---@field SimulationAsset FDataflowSimulationAsset
---@field GroomComponents TSet<UGroomComponent>
---@field MeshDeformer UMeshDeformer
---@field DeformerInstance UMeshDeformerInstance
---@field DeformerSettings UMeshDeformerInstanceSettings
---@field CollisionComponents TMap<UMeshComponent, int32>
local UGroomSolverComponent = {}

---@param DeformerSolver UMeshDeformer
function UGroomSolverComponent:SetDeformerSolver(DeformerSolver) end
function UGroomSolverComponent:ResetGroomComponents() end
function UGroomSolverComponent:ResetCollisionComponents() end
---@param GroomComponent UGroomComponent
function UGroomSolverComponent:RemoveGroomComponent(GroomComponent) end
---@param CollisionComponent UMeshComponent
function UGroomSolverComponent:RemoveCollisionComponent(CollisionComponent) end
---@param GroomComponent UGroomComponent
function UGroomSolverComponent:AddGroomComponent(GroomComponent) end
---@param CollisionComponent UMeshComponent
---@param LODIndex int32
function UGroomSolverComponent:AddCollisionComponent(CollisionComponent, LODIndex) end


