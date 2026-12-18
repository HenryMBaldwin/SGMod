---@meta

---@class FSkinnedDecalData
---@field Index int32
---@field DecalLocation FVector
---@field BasisX FVector
---@field BasisY FVector
---@field BasisZ FVector
---@field Info FVector
local FSkinnedDecalData = {}



---@class FSkinnedDecalSamplerState
---@field Decals TMap<int32, FSkinnedDecalData>
---@field DecalLocations TArray<FVector>
---@field EmptyIndexes TArray<int32>
---@field LastDecalIndex int32
local FSkinnedDecalSamplerState = {}



---@class USkinnedDecalInstance : USceneComponent
---@field Index int32
---@field SubUV int32
---@field Size float
local USkinnedDecalInstance = {}

function USkinnedDecalInstance:UpdateDecal() end
function USkinnedDecalInstance:GetSampler() end


---@class USkinnedDecalSampler : UActorComponent
---@field Mesh USkeletalMeshComponent
---@field MaxDecals int32
---@field MinDecalDistance float
---@field BlendMode ESkinnedDecalBlendMode
---@field OverlayBlendMaterial TSoftObjectPtr<UMaterialInterface>
---@field LayerIndex int32
---@field Association EMaterialParameterAssociation
---@field AdditionalData ESkinnedDecalAdditionalData
---@field Materials TArray<UMaterialInstanceDynamic>
---@field EnableSaveGame boolean
---@field InstanceMap TMap<USkinnedDecalInstance, int32>
---@field OverlayBlendMaterialDynamic UMaterialInstanceDynamic
---@field RenderMeshes TArray<USkeletalMeshComponent>
---@field DataTarget UTextureRenderTarget2D
---@field SamplerState FSkinnedDecalSamplerState
local USkinnedDecalSampler = {}

---@param Instance USkinnedDecalInstance
function USkinnedDecalSampler:UpdateInstance(Instance) end
function USkinnedDecalSampler:UpdateAllDecals() end
---@param Data FSkinnedDecalData
function USkinnedDecalSampler:SpawnDecalFromData(Data) end
---@param Location FVector
---@param Rotation FQuat
---@param BoneName FName
---@param Size float
---@param SubUV int32
---@param Index int32
function USkinnedDecalSampler:SpawnDecal(Location, Rotation, BoneName, Size, SubUV, Index) end
function USkinnedDecalSampler:SetupMaterials() end
---@param Component USkeletalMeshComponent
function USkinnedDecalSampler:SetupComponentMaterials(Component) end
---@param State FSkinnedDecalSamplerState
function USkinnedDecalSampler:SetSamplerState(State) end
---@param MeshComponent USkeletalMeshComponent
---@param Child boolean
function USkinnedDecalSampler:SetMeshComponent(MeshComponent, Child) end
---@param SlotName FString
---@param UserIndex int32
function USkinnedDecalSampler:SaveSampler(SlotName, UserIndex) end
---@param Index int32
function USkinnedDecalSampler:RemoveDecal(Index) end
---@param SlotName FString
---@param UserIndex int32
function USkinnedDecalSampler:LoadSampler(SlotName, UserIndex) end
function USkinnedDecalSampler:GetSamplerState() end
function USkinnedDecalSampler:GetDataTarget() end
---@param Source USkinnedDecalSampler
function USkinnedDecalSampler:CloneDecals(Source) end
function USkinnedDecalSampler:ClearAllDecals() end
function USkinnedDecalSampler:AutoSetup() end


---@class USkinnedDecalSamplerSave : USaveGame
---@field SamplerState FSkinnedDecalSamplerState
local USkinnedDecalSamplerSave = {}



