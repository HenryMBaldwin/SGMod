---@meta

---@class UW_Summon_HPBar_C : UUserWidget
---@field UberGraphFrame FPointerToUberGraphFrame
---@field SummonName URichTextBlock
---@field HpBar UImage
---@field Border UImage
---@field SummonRef ANG_NonPlayable_Character
---@field HealthNormalized double
---@field OwnerRef UW_Summon_List_C
local UW_Summon_HPBar_C = {}

function UW_Summon_HPBar_C:Construct() end
function UW_Summon_HPBar_C:InitSummonHPBar() end
---@param SharedAttributeComponent UNG_SharedAttributeComponent
---@param OldValue float
---@param NewValue float
---@param Instigator AActor
function UW_Summon_HPBar_C:OnHealthChanged(SharedAttributeComponent, OldValue, NewValue, Instigator) end
function UW_Summon_HPBar_C:Destruct() end
---@param NPC ANG_NonPlayable_Character
---@param DeathState FNG_DeathStateStruct
function UW_Summon_HPBar_C:OnDeathStartedDelegate_Event(NPC, DeathState) end
---@param Actor AActor
---@param EndPlayReason EEndPlayReason::Type
function UW_Summon_HPBar_C:OnEndPlay(Actor, EndPlayReason) end
---@param EntryPoint int32
function UW_Summon_HPBar_C:ExecuteUbergraph_W_Summon_HPBar(EntryPoint) end


