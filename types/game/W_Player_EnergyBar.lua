---@meta

---@class UW_Player_EnergyBar_C : UUserWidget
---@field UberGraphFrame FPointerToUberGraphFrame
---@field SizeBox USizeBox
---@field Energy_BlueBar UImage
---@field CostFailedBar UProgressBar
---@field CommonLazyImage_71 UCommonLazyImage
---@field Border UImage
---@field BarBackground UImage
---@field EnergyFailed UWidgetAnimation
---@field AttributeComp UNG_PlayerAttributeComponent
---@field PlayerController ANG_PlayerController
---@field MaxEnergy float
---@field EnergyNormalized double
---@field Energy float
---@field FailedBarAlpha float
---@field FailedBarNormalized double
---@field EnergyNormalizedCurrent double
---@field InterpSpeed double
---@field ShowText boolean
---@field InitTimer FTimerHandle
---@field ShouldTick boolean
---@field WidthPerEnergy double
---@field MinBarWidth double
---@field MaxBarWidth double
---@field EnergyFailedSound UAudioComponent
---@field SettingsObject UNG_SettingsLocal
---@field WaitPlayer UNG_AsyncAction_WaitUntilPlayerStateIsReady
local UW_Player_EnergyBar_C = {}

function UW_Player_EnergyBar_C:UpdateBarWidth() end
function UW_Player_EnergyBar_C:GetText() end
---@param PlayerState ANG_PlayerState
function UW_Player_EnergyBar_C:OnPlayerStateReady_1BEB796741855526ACA2FF8F95EB017C(PlayerState) end
---@param SharedAttributeComponent UNG_SharedAttributeComponent
---@param OldValue float
---@param NewValue float
---@param Instigator AActor
function UW_Player_EnergyBar_C:OnEnergyChanged_Event(SharedAttributeComponent, OldValue, NewValue, Instigator) end
---@param Ability UNG_GameplayAbility
---@param EnergyCost float
function UW_Player_EnergyBar_C:FailedAbilityEnergyCost(Ability, EnergyCost) end
function UW_Player_EnergyBar_C:Destruct() end
---@param MyGeometry FGeometry
---@param InDeltaTime float
function UW_Player_EnergyBar_C:Tick(MyGeometry, InDeltaTime) end
function UW_Player_EnergyBar_C:TryInit() end
---@param SharedAttributeComponent UNG_SharedAttributeComponent
---@param OldValue float
---@param NewValue float
---@param Instigator AActor
function UW_Player_EnergyBar_C:OnMaxEnergyChanged_Event(SharedAttributeComponent, OldValue, NewValue, Instigator) end
---@param ShowText boolean
function UW_Player_EnergyBar_C:ToggleHelpText(ShowText) end
function UW_Player_EnergyBar_C:Construct() end
---@param Index int32
function UW_Player_EnergyBar_C:SetLayout(Index) end
function UW_Player_EnergyBar_C:InitBar() end
function UW_Player_EnergyBar_C:UpdateEnergy() end
---@param EntryPoint int32
function UW_Player_EnergyBar_C:ExecuteUbergraph_W_Player_EnergyBar(EntryPoint) end


