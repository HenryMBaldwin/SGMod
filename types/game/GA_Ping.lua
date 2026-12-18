---@meta

---@class UGA_Ping_C : UBP_PassiveGameplayAbility_C
---@field UberGraphFrame FPointerToUberGraphFrame
---@field PingActor ABP_Ping_Actor_C
---@field HitActor AActor
local UGA_Ping_C = {}

---@param PingActor ABP_Ping_Actor_C
function UGA_Ping_C:SetPingActor(PingActor) end
---@param EventData FGameplayEventData
function UGA_Ping_C:K2_ActivateAbilityFromEvent(EventData) end
---@param EntryPoint int32
function UGA_Ping_C:ExecuteUbergraph_GA_Ping(EntryPoint) end


