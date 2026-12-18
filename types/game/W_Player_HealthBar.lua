---@meta

---@class UW_Player_HealthBar_C : UCommonUserWidget
---@field UberGraphFrame FPointerToUberGraphFrame
---@field SizeBox USizeBox
---@field Health_YellowBar UProgressBar
---@field Health_RedBar UImage
---@field Border UImage
---@field BarBackground UImage
---@field Health double
---@field HealthNormalized double
---@field YellowHealthNormalized double
---@field AttributeComponent UNG_PlayerAttributeComponent
---@field HealthNormalizedCurrent double
---@field InterpSpeed double
---@field YellowHealthCurrent double
---@field YellowInterpSpeed double
---@field WidthPerHealth double
---@field InitTimer FTimerHandle
---@field ShouldTick boolean
---@field MinBarWidth double
---@field MaxBarWidth double
---@field WaitPlayer UNG_AsyncAction_WaitUntilPlayerStateIsReady
local UW_Player_HealthBar_C = {}

---@param MaxHealth double
function UW_Player_HealthBar_C:UpdateBarWidth(MaxHealth) end
---@param Normalized double
function UW_Player_HealthBar_C:GetHealthRecoupNormalized(Normalized) end
---@param PlayerState ANG_PlayerState
function UW_Player_HealthBar_C:OnPlayerStateReady_2CEB8DC24A89ADC3674C4C85B8871A8C(PlayerState) end
---@param SharedAttributeComponent UNG_SharedAttributeComponent
---@param OldValue float
---@param NewValue float
---@param Instigator AActor
function UW_Player_HealthBar_C:OnHealthChanged(SharedAttributeComponent, OldValue, NewValue, Instigator) end
---@param MyGeometry FGeometry
---@param InDeltaTime float
function UW_Player_HealthBar_C:Tick(MyGeometry, InDeltaTime) end
---@param SharedAttributeComponent UNG_SharedAttributeComponent
---@param OldValue float
---@param NewValue float
---@param Instigator AActor
function UW_Player_HealthBar_C:OnHealthRecoupChanged_Event(SharedAttributeComponent, OldValue, NewValue, Instigator) end
---@param SharedAttributeComponent UNG_SharedAttributeComponent
---@param OldValue float
---@param NewValue float
---@param Instigator AActor
function UW_Player_HealthBar_C:OnMaxHealthChanged_Event(SharedAttributeComponent, OldValue, NewValue, Instigator) end
function UW_Player_HealthBar_C:TryInit() end
---@param ShowText boolean
function UW_Player_HealthBar_C:ToggleHelpText(ShowText) end
function UW_Player_HealthBar_C:Construct() end
function UW_Player_HealthBar_C:Destruct() end
function UW_Player_HealthBar_C:OnInitialized() end
function UW_Player_HealthBar_C:UpdateHealth() end
---@param EntryPoint int32
function UW_Player_HealthBar_C:ExecuteUbergraph_W_Player_HealthBar(EntryPoint) end


