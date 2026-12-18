---@meta

---@class ABP_Decal_C : ADecalActor
---@field UberGraphFrame FPointerToUberGraphFrame
---@field FadeInDuration double
---@field ['Start Delay'] double
---@field FadeDuration double
---@field DecalMaterial UMaterialInterface
---@field DynamicMat UMaterialInstanceDynamic
---@field ParticleLifeTime double
---@field Blots boolean
---@field Pixelated boolean
local ABP_Decal_C = {}

function ABP_Decal_C:UserConstructionScript() end
function ABP_Decal_C:ReceiveBeginPlay() end
---@param EntryPoint int32
function ABP_Decal_C:ExecuteUbergraph_BP_Decal(EntryPoint) end


