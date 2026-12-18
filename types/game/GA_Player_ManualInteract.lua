---@meta

---@class UGA_Player_ManualInteract_C : UNG_GameplayAbility
---@field UberGraphFrame FPointerToUberGraphFrame
---@field CompInteractedWith UPrimitiveComponent
---@field ActorInteractedWith AActor
---@field PreInteractSyncTask UAbilityTask_NetworkSyncPoint
---@field PostInteractSyncTask UAbilityTask_NetworkSyncPoint
---@field PlayerState ANG_PlayerState
local UGA_Player_ManualInteract_C = {}

function UGA_Player_ManualInteract_C:OnSync_8F9B87C648DCF721418A47804830B275() end
function UGA_Player_ManualInteract_C:OnSync_2F1B6A37469D8A93C8F0DCB2DEC96C7B() end
---@param EventData FGameplayEventData
function UGA_Player_ManualInteract_C:K2_ActivateAbilityFromEvent(EventData) end
---@param EntryPoint int32
function UGA_Player_ManualInteract_C:ExecuteUbergraph_GA_Player_ManualInteract(EntryPoint) end


