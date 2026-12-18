---@meta

---@class UW_Enemy_HealthBar_C : UNG_HealthBarWidget
---@field UberGraphFrame FPointerToUberGraphFrame
---@field RotDebuff UW_Enemy_HealthBar_Debuff_C
---@field Image_45 UImage
---@field HealthBar UProgressBar
---@field Health_Immunity UImage
---@field FatigueArmorImage UImage
---@field Fatigue_Armor UImage
---@field ExposedDebuff UW_Enemy_HealthBar_Debuff_C
---@field elite_decoration_right UImage
---@field elite_decoration_left UImage
---@field DoomDebuff UW_Enemy_HealthBar_Debuff_C
---@field DeltaDotDamageText UTextBlock
---@field DamageText UTextBlock
---@field CritDamageText UTextBlock
---@field BurningDebuff UW_Enemy_HealthBar_Debuff_C
---@field BleedDebuff UW_Enemy_HealthBar_Debuff_C
---@field HP double
---@field HP_Percent double
---@field Fatigue double
---@field ForceShowHealthBar boolean
---@field AttributeComponent UNG_SharedAttributeComponent
---@field Character ANG_Character
---@field FatigueArmorNormalizedCurrent double
---@field FatigueArmorNormalized double
---@field FatigueArmor double
---@field FatigueMaxArmor double
---@field InterpSpeed double
---@field CurrentTextSize double
---@field DefaultTextSize double
---@field TextInterpSpeed double
---@field CurrentDamage int32
---@field HideDamageTimer FTimerHandle
---@field DeltaMoveDuration double
---@field DeltaTimeLeft double
---@field DeltaOffset double
---@field DeltaAlpha double
---@field GameplayMaterialCollection UMaterialParameterCollection
---@field CurrentDotDamage int32
---@field HideDotDamageTimer FTimerHandle
---@field Attitude FName
---@field HealthBarMaterialInstance UMaterialInstanceDynamic
---@field ASC UNG_AbilitySystemComponent
---@field ImmunityAdded UAbilityAsync_WaitGameplayTagAdded
---@field ImmunityRemoved UAbilityAsync_WaitGameplayTagRemoved
---@field HasDamageImmunity boolean
---@field MaxFatigue float
local UW_Enemy_HealthBar_C = {}

---@param DeltaTime double
function UW_Enemy_HealthBar_C:TickFatigueArmor(DeltaTime) end
UW_Enemy_HealthBar_C['Update Debuff Bar'] = function(self) end
---@param DeltaTime double
function UW_Enemy_HealthBar_C:UpdateFontSize(DeltaTime) end
---@param AttributeComponent UNG_SharedAttributeComponent
function UW_Enemy_HealthBar_C:UpdateFatigueArmor(AttributeComponent) end
---@param AttributeComponent UNG_SharedAttributeComponent
function UW_Enemy_HealthBar_C:UpdateHealth(AttributeComponent) end
---@param AttributeComponent UNG_SharedAttributeComponent
function UW_Enemy_HealthBar_C:UpdateFatigue(AttributeComponent) end
function UW_Enemy_HealthBar_C:UpdateVisibility() end
function UW_Enemy_HealthBar_C:GetText_Fatigue() end
function UW_Enemy_HealthBar_C:GetText_HP() end
function UW_Enemy_HealthBar_C:Added_403F7ABD4E8D61064F0395A1EEF0178C() end
function UW_Enemy_HealthBar_C:Removed_F07846A7441FD497ECA121B7B121F064() end
---@param SharedAttributeComponent UNG_SharedAttributeComponent
---@param OldValue float
---@param NewValue float
---@param Instigator AActor
function UW_Enemy_HealthBar_C:OnFatigueArmorChanged(SharedAttributeComponent, OldValue, NewValue, Instigator) end
---@param MyGeometry FGeometry
---@param InDeltaTime float
function UW_Enemy_HealthBar_C:Tick(MyGeometry, InDeltaTime) end
---@param SharedAttributeComponent UNG_SharedAttributeComponent
---@param OldValue float
---@param NewValue float
---@param Instigator AActor
function UW_Enemy_HealthBar_C:OnHealthChanged(SharedAttributeComponent, OldValue, NewValue, Instigator) end
---@param Character ANG_Character
function UW_Enemy_HealthBar_C:Init(Character) end
function UW_Enemy_HealthBar_C:HideDamageText() end
---@param DamageDealt FNG_DamageEvent
function UW_Enemy_HealthBar_C:DamageReceived(DamageDealt) end
function UW_Enemy_HealthBar_C:HideNormalDamage() end
---@param OldAttitude ETeamAttitude::Type
---@param NewAttitude ETeamAttitude::Type
function UW_Enemy_HealthBar_C:OnAttitudeChanged(OldAttitude, NewAttitude) end
---@param EntryPoint int32
function UW_Enemy_HealthBar_C:ExecuteUbergraph_W_Enemy_HealthBar(EntryPoint) end


