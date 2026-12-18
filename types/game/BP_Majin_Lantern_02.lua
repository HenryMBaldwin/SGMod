---@meta

---@class ABP_Majin_Lantern_02_C : ABP_Light_Base_C
---@field UberGraphFrame FPointerToUberGraphFrame
---@field Audio UAudioComponent
---@field InstancedStaticMesh UInstancedStaticMeshComponent
---@field WaveSpeed double
---@field WaveOffset double
---@field BendAmount double
---@field BendOffset double
---@field BendStiffness double
---@field TwistWaveSpeed double
---@field TwistWaveOffset double
---@field TwistAmount double
---@field EmissiveColor FLinearColor
local ABP_Majin_Lantern_02_C = {}

function ABP_Majin_Lantern_02_C:UserConstructionScript() end
function ABP_Majin_Lantern_02_C:ReceiveBeginPlay() end
---@param EntryPoint int32
function ABP_Majin_Lantern_02_C:ExecuteUbergraph_BP_Majin_Lantern_02(EntryPoint) end


