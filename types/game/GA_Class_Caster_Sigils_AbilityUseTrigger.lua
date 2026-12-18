---@meta

---@class UGA_Class_Caster_Sigils_AbilityUseTrigger_C : UBP_PassiveGameplayAbility_C
---@field UberGraphFrame FPointerToUberGraphFrame
---@field ['Tag One'] TMap<FGameplayTag, TSubclassOf<UGameplayEffect>>
---@field AssetTags TArray<FGameplayTagContainer>
---@field SigilOffset TArray<FVector>
---@field BeamCues TArray<FGameplayTag>
---@field AvailableSigils TMap<TSubclassOf<UGameplayEffect>, int32>
---@field SelectedSigil TSubclassOf<UGameplayEffect>
---@field MaxRange double
local UGA_Class_Caster_Sigils_AbilityUseTrigger_C = {}

---@param NGCharacter ANG_Character
---@param Index int32
---@param Location FVector
function UGA_Class_Caster_Sigils_AbilityUseTrigger_C:GetSigilStartLocation(NGCharacter, Index, Location) end
---@param Array_Element2 FGameplayTag
---@param Blight double
---@param Fire double
---@param Lightning double
---@param Sanguine double
---@param Soul double
function UGA_Class_Caster_Sigils_AbilityUseTrigger_C:GetDamage(Array_Element2, Blight, Fire, Lightning, Sanguine, Soul) end
---@param SpawnLocation FVector
---@param HomingTarget AActor
function UGA_Class_Caster_Sigils_AbilityUseTrigger_C:GetTargetFromAoe(SpawnLocation, HomingTarget) end
---@param Character APawn
---@param Target AActor
function UGA_Class_Caster_Sigils_AbilityUseTrigger_C:GetTarget(Character, Target) end
---@param bWasCancelled boolean
function UGA_Class_Caster_Sigils_AbilityUseTrigger_C:K2_OnEndAbility(bWasCancelled) end
---@param EventData FGameplayEventData
function UGA_Class_Caster_Sigils_AbilityUseTrigger_C:K2_ActivateAbilityFromEvent(EventData) end
---@param EntryPoint int32
function UGA_Class_Caster_Sigils_AbilityUseTrigger_C:ExecuteUbergraph_GA_Class_Caster_Sigils_AbilityUseTrigger(EntryPoint) end


