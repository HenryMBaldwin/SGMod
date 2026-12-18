---@meta

---@class UW_HealthBar_Boss_C : UCommonUserWidget
---@field UberGraphFrame FPointerToUberGraphFrame
---@field RotDebuff UW_Enemy_HealthBar_Debuff_C
---@field ProgressBar_129 UProgressBar
---@field NameText UTextBlock
---@field Health_RedBar UImage
---@field Health_Immunity UImage
---@field FatigueArmorImage UImage
---@field Fatigue_Armor UImage
---@field ExposedDebuff UW_Enemy_HealthBar_Debuff_C
---@field DoomDebuff UW_Enemy_HealthBar_Debuff_C
---@field DamageText UTextBlock
---@field BurningDebuff UW_Enemy_HealthBar_Debuff_C
---@field BleedDebuff UW_Enemy_HealthBar_Debuff_C
---@field BarBorder UImage
---@field BarBackground UImage
---@field Boss ANG_NonPlayable_Character
---@field HealthNormalized double
---@field YellowBarNormalized double
---@field HideDamageTimer FTimerHandle
---@field CurrentDamage double
---@field InterpSpeed double
---@field PendingDamage float
---@field SetDamageDoneTimer FTimerHandle
---@field PendingDamageTags FGameplayTagContainer
---@field CurrentTextSize double
---@field TextInterpSpeed double
---@field CurrentDamageTextColor FLinearColor
---@field DefaultDamageTextColor FLinearColor
---@field DefaultDamageTextSize double
---@field ColorInterpSpeed float
---@field ASC UNG_AbilitySystemComponent
---@field WaitImmunityAdded UAbilityAsync_WaitGameplayTagAdded
---@field WaitImunnityRemoved UAbilityAsync_WaitGameplayTagRemoved
---@field FatigueArmorNormalizedCurrent double
---@field FatigueArmorNormalized double
---@field FatigueMaxArmor double
local UW_HealthBar_Boss_C = {}

---@param AttributeComponent UNG_SharedAttributeComponent
function UW_HealthBar_Boss_C:UpdateFatigueArmor(AttributeComponent) end
---@param DeltaTime double
function UW_HealthBar_Boss_C:TickFatigueArmor(DeltaTime) end
function UW_HealthBar_Boss_C:UpdateDebuffBar() end
---@param DeltaTime float
function UW_HealthBar_Boss_C:UpdateYellowBar(DeltaTime) end
---@param DeltaTime float
function UW_HealthBar_Boss_C:UpdateFontColor(DeltaTime) end
---@param DeltaTime float
function UW_HealthBar_Boss_C:UpdateFontSize(DeltaTime) end
function UW_HealthBar_Boss_C:ResetValues() end
function UW_HealthBar_Boss_C:Added_6F1768234853383E180527B2FC6F6E7D() end
function UW_HealthBar_Boss_C:Removed_5EDB58B748DFCFC88A19F5B386F8E354() end
---@param bSuccess boolean
function UW_HealthBar_Boss_C:BP_OnEndEntryDropOperation(bSuccess) end
---@param Operation UDragDropOperation
function UW_HealthBar_Boss_C:BP_OnEntryDragged(Operation) end
---@param bIsDraggingOver boolean
function UW_HealthBar_Boss_C:BP_OnEntryDragOverChanged(bIsDraggingOver) end
---@param Operation UDragDropOperation
function UW_HealthBar_Boss_C:BP_OnEntryDropped(Operation) end
function UW_HealthBar_Boss_C:BP_OnEntryReleased() end
---@param bIsExpanded boolean
function UW_HealthBar_Boss_C:BP_OnItemExpansionChanged(bIsExpanded) end
---@param bIsSelected boolean
function UW_HealthBar_Boss_C:BP_OnItemSelectionChanged(bIsSelected) end
---@param DropZone EUMGItemDropZone
function UW_HealthBar_Boss_C:BP_OnUpdateEntryDropIndicator(DropZone) end
---@param SharedAttributeComponent UNG_SharedAttributeComponent
---@param OldValue float
---@param NewValue float
---@param Instigator AActor
function UW_HealthBar_Boss_C:OnHealthChanged(SharedAttributeComponent, OldValue, NewValue, Instigator) end
function UW_HealthBar_Boss_C:ResetDamageText() end
---@param MyGeometry FGeometry
---@param InDeltaTime float
function UW_HealthBar_Boss_C:Tick(MyGeometry, InDeltaTime) end
function UW_HealthBar_Boss_C:SetDamageDone() end
---@param DamageDealt FNG_DamageEvent
---@param TargetCharacter ANG_Character
function UW_HealthBar_Boss_C:OnDamageDealtEventDelegate_Event(DamageDealt, TargetCharacter) end
function UW_HealthBar_Boss_C:Construct() end
function UW_HealthBar_Boss_C:Destruct() end
function UW_HealthBar_Boss_C:UpdateDamageImmunity() end
---@param ListItemObject UObject
function UW_HealthBar_Boss_C:OnListItemObjectSet(ListItemObject) end
function UW_HealthBar_Boss_C:RemoveSelf() end
---@param SharedAttributeComponent UNG_SharedAttributeComponent
---@param OldValue float
---@param NewValue float
---@param Instigator AActor
function UW_HealthBar_Boss_C:OnFatigueArmorChanged(SharedAttributeComponent, OldValue, NewValue, Instigator) end
---@param EntryPoint int32
function UW_HealthBar_Boss_C:ExecuteUbergraph_W_HealthBar_Boss(EntryPoint) end


