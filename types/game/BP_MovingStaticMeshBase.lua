---@meta

---@class ABP_MovingStaticMeshBase_C : AActor
---@field InstancedStaticMesh UInstancedStaticMeshComponent
---@field DefaultSceneRoot USceneComponent
---@field WaveSpeed double
---@field WaveOffset double
---@field BendAmount double
---@field BendOffset double
---@field BendStiffness double
---@field TwistWaveSpeed double
---@field TwistWaveOffset double
---@field TwistAmount double
---@field WindDirection FVector
---@field BaseColor UTexture
---@field Normal UTexture
---@field ARM UTexture
---@field StaticMesh UStaticMesh
---@field Emissive UTexture
---@field EmissiveColor FLinearColor
---@field RoughnessMin double
---@field RoughnessMax double
---@field HueShift double
local ABP_MovingStaticMeshBase_C = {}

---@param InputPin UMaterialInstanceDynamic
function ABP_MovingStaticMeshBase_C:SetTextures(InputPin) end
function ABP_MovingStaticMeshBase_C:UserConstructionScript() end


