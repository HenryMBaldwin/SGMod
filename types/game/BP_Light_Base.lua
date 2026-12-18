---@meta

---@class ABP_Light_Base_C : AActor
---@field UberGraphFrame FPointerToUberGraphFrame
---@field PointLight UPointLightComponent
---@field DefaultSceneRoot USceneComponent
---@field Intensity float
---@field Radius float
---@field ['Light Color'] FLinearColor
---@field ['Indirect Intensity'] float
---@field ['Volumetric Scattering Intensity'] float
---@field IsLit boolean
---@field UpdateFlickerTime float
---@field FlickerAmount double
---@field FlickerSpeed double
---@field FlickerTimeOffset double
---@field CastShadows boolean
local ABP_Light_Base_C = {}

function ABP_Light_Base_C:UserConstructionScript() end
function ABP_Light_Base_C:FlickeringLights() end
function ABP_Light_Base_C:ReceiveBeginPlay() end
---@param EntryPoint int32
function ABP_Light_Base_C:ExecuteUbergraph_BP_Light_Base(EntryPoint) end


