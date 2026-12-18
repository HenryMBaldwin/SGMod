---@meta

---@class UGA_Player_Jump_C : UNG_GameplayAbility_Jump
---@field UberGraphFrame FPointerToUberGraphFrame
---@field ['Async Task'] UAbilityTask_WaitDelay
local UGA_Player_Jump_C = {}

function UGA_Player_Jump_C:OnFinish_31A6A9CC423E9122E2D27CB984BE9AFC() end
function UGA_Player_Jump_C:K2_ActivateAbility() end
---@param bWasCancelled boolean
function UGA_Player_Jump_C:K2_OnEndAbility(bWasCancelled) end
---@param EntryPoint int32
function UGA_Player_Jump_C:ExecuteUbergraph_GA_Player_Jump(EntryPoint) end


