---@meta

---@class UW_Player_BloodBar_C : UUserWidget
---@field UberGraphFrame FPointerToUberGraphFrame
---@field Image_62 UImage
---@field DeltaText UTextBlock
---@field Border UImage
---@field BloodText UTextBlock
---@field Background UImage
---@field InitTimer FTimerHandle
---@field AttributeComp UNG_PlayerAttributeComponent
---@field DeltaTimeLeft double
---@field DeltaMoveDuration double
---@field DeltaOffset double
---@field DeltaAlpha double
---@field PlayerState ANG_PlayerState
local UW_Player_BloodBar_C = {}

---@param SharedAttributeComponent UNG_SharedAttributeComponent
---@param OldValue float
---@param NewValue float
---@param Instigator AActor
function UW_Player_BloodBar_C:OnBloodChanged(SharedAttributeComponent, OldValue, NewValue, Instigator) end
function UW_Player_BloodBar_C:OnInit() end
function UW_Player_BloodBar_C:Init() end
function UW_Player_BloodBar_C:Construct() end
function UW_Player_BloodBar_C:Destruct() end
---@param MyGeometry FGeometry
---@param InDeltaTime float
function UW_Player_BloodBar_C:Tick(MyGeometry, InDeltaTime) end
---@param EntryPoint int32
function UW_Player_BloodBar_C:ExecuteUbergraph_W_Player_BloodBar(EntryPoint) end


