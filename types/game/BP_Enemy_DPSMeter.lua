---@meta

---@class ABP_Enemy_DPSMeter_C : ABP_Enemy_Character_Base_C
---@field UberGraphFrame FPointerToUberGraphFrame
---@field BP_TargetComponent UBP_TargetComponent_C
---@field Timestamp double
---@field DamageStack TArray<double>
---@field DamageTimestamps TArray<double>
---@field FatigueStack TArray<double>
---@field FatigueTimestamps TArray<double>
local ABP_Enemy_DPSMeter_C = {}

---@param DPS FString
function ABP_Enemy_DPSMeter_C:GetFPS(DPS) end
---@param DPS FString
function ABP_Enemy_DPSMeter_C:GetDPS(DPS) end
---@param SharedAttributeComponent UNG_SharedAttributeComponent
---@param OldValue float
---@param NewValue float
---@param Instigator AActor
function ABP_Enemy_DPSMeter_C:FP_Changed(SharedAttributeComponent, OldValue, NewValue, Instigator) end
---@param SharedAttributeComponent UNG_SharedAttributeComponent
---@param OldValue float
---@param NewValue float
---@param Instigator AActor
function ABP_Enemy_DPSMeter_C:HP_Changed(SharedAttributeComponent, OldValue, NewValue, Instigator) end
function ABP_Enemy_DPSMeter_C:ReceiveBeginPlay() end
---@param DeltaSeconds float
function ABP_Enemy_DPSMeter_C:ReceiveTick(DeltaSeconds) end
---@param EntryPoint int32
function ABP_Enemy_DPSMeter_C:ExecuteUbergraph_BP_Enemy_DPSMeter(EntryPoint) end


