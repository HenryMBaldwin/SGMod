---@meta

---@class UGameplayFunctionLibrary_C : UBlueprintFunctionLibrary
local UGameplayFunctionLibrary_C = {}

---@param Source UNG_AbilitySystemComponent
---@param Target AActor
---@param Level int32
---@param Hostile boolean
---@param Neutral boolean
---@param Friendly boolean
---@param Stacks int32
---@param __WorldContext UObject
function UGameplayFunctionLibrary_C:ApplyBleed(Source, Target, Level, Hostile, Neutral, Friendly, Stacks, __WorldContext) end
---@param Attribute FGameplayAttribute
---@param __WorldContext UObject
---@param Icon TSoftObjectPtr<UTexture2D>
function UGameplayFunctionLibrary_C:GetAttributeIcon(Attribute, __WorldContext, Icon) end
---@param Item UNG_BaseItemAsset
---@param __WorldContext UObject
---@param Color FSlateColor
function UGameplayFunctionLibrary_C:GetItemRarityColor(Item, __WorldContext, Color) end
---@param ProgressionTag FGameplayTag
---@param __WorldContext UObject
---@param PrayerTag FGameplayTag
function UGameplayFunctionLibrary_C:GetPrayerTagFromProgressionTag(ProgressionTag, __WorldContext, PrayerTag) end
---@param PrayerTag FGameplayTag
---@param __WorldContext UObject
---@param ProgressionTag FGameplayTag
function UGameplayFunctionLibrary_C:GetProgressionTagFromPrayerTag(PrayerTag, __WorldContext, ProgressionTag) end
---@param Tag FGameplayTag
---@param __WorldContext UObject
---@param Name FText
function UGameplayFunctionLibrary_C:GetStatName(Tag, __WorldContext, Name) end
---@param Tag FGameplayTag
---@param __WorldContext UObject
---@param Icon TSoftObjectPtr<UTexture2D>
function UGameplayFunctionLibrary_C:GetStatIcon(Tag, __WorldContext, Icon) end
---@param Source UNG_AbilitySystemComponent
---@param TargetData FGameplayAbilityTargetDataHandle
---@param Level int32
---@param Hostile boolean
---@param Neutral boolean
---@param Friendly boolean
---@param __WorldContext UObject
function UGameplayFunctionLibrary_C:ApplyBlight(Source, TargetData, Level, Hostile, Neutral, Friendly, __WorldContext) end
---@param DamageType FGameplayTag
---@param __WorldContext UObject
---@param Color FSlateColor
function UGameplayFunctionLibrary_C:GetDamageColor(DamageType, __WorldContext, Color) end
---@param PrayerTag FGameplayTag
---@param __WorldContext UObject
---@param Icon TSoftObjectPtr<UTexture2D>
function UGameplayFunctionLibrary_C:GetDeityInfo(PrayerTag, __WorldContext, Icon) end
---@param Value double
---@param Multiplier double
---@param NumPlayers int32
---@param __WorldContext UObject
UGameplayFunctionLibrary_C['Scale Value by Num Players'] = function(self, Value, Multiplier, NumPlayers, __WorldContext) end
---@param Rarity EItemRarity
---@param __WorldContext UObject
---@param Color FSlateColor
function UGameplayFunctionLibrary_C:GetRarityColor(Rarity, __WorldContext, Color) end
---@param AbilityAction UAbilityAsync
---@param __WorldContext UObject
function UGameplayFunctionLibrary_C:EndActionIfValid(AbilityAction, __WorldContext) end
---@param GameplayTask UGameplayTask
---@param __WorldContext UObject
function UGameplayFunctionLibrary_C:EndTaskIfValid(GameplayTask, __WorldContext) end
---@param AbilitySystem UNG_AbilitySystemComponent
---@param HitResult FHitResult
---@param BaseDamageMultiplier double
---@param BaseFatigueDamageMultiplier double
---@param AdditionalBaseFatigueDamage double
---@param AbilityType Enum_AbilityType::Type
---@param DamageTags FGameplayTagContainer
---@param RegisterAsHit boolean
---@param PhysicalDamage double
---@param BlightDamage double
---@param DoomDamage double
---@param BleedDamage double
---@param FireDamage double
---@param LightningDamage double
---@param TransientExecutionModifiers TArray<FGameplayEffectExecutionScopedModifierInfo>
---@param __WorldContext UObject
---@param EffectSpecHandle FGameplayEffectSpecHandle
function UGameplayFunctionLibrary_C:ConstructSystemDamage(AbilitySystem, HitResult, BaseDamageMultiplier, BaseFatigueDamageMultiplier, AdditionalBaseFatigueDamage, AbilityType, DamageTags, RegisterAsHit, PhysicalDamage, BlightDamage, DoomDamage, BleedDamage, FireDamage, LightningDamage, TransientExecutionModifiers, __WorldContext, EffectSpecHandle) end
---@param Ability UGameplayAbility
---@param BaseDamageMultiplier double
---@param BaseFatigueDamageMultiplier double
---@param AdditionalBaseFatigueDamage double
---@param AbilityType Enum_AbilityType::Type
---@param DamageTags FGameplayTagContainer
---@param RegisterAsHit boolean
---@param Instigator AActor
---@param LevelOverride int32
---@param PhysicalDamage double
---@param BlightDamage double
---@param SoulDamage double
---@param SanguineDamage double
---@param FireDamage double
---@param LightningDamage double
---@param TransientExecutionModifiers TArray<FGameplayEffectExecutionScopedModifierInfo>
---@param __WorldContext UObject
---@param EffectSpecHandle FGameplayEffectSpecHandle
function UGameplayFunctionLibrary_C:ConstructAbilityDamage(Ability, BaseDamageMultiplier, BaseFatigueDamageMultiplier, AdditionalBaseFatigueDamage, AbilityType, DamageTags, RegisterAsHit, Instigator, LevelOverride, PhysicalDamage, BlightDamage, SoulDamage, SanguineDamage, FireDamage, LightningDamage, TransientExecutionModifiers, __WorldContext, EffectSpecHandle) end
---@param EffectSpecHandle FGameplayEffectSpecHandle
---@param AbilityType Enum_AbilityType::Type
---@param DamageTags FGameplayTagContainer
---@param RegisterAsHit boolean
---@param __WorldContext UObject
function UGameplayFunctionLibrary_C:SetupEffectAssetTags(EffectSpecHandle, AbilityType, DamageTags, RegisterAsHit, __WorldContext) end
---@param Instigator AActor
---@param Target AActor
---@param __WorldContext UObject
---@param WillBeShielded boolean
function UGameplayFunctionLibrary_C:WillHitBeShielded(Instigator, Target, __WorldContext, WillBeShielded) end


