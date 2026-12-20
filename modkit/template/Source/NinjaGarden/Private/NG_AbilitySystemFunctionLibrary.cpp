#include "NG_AbilitySystemFunctionLibrary.h"
#include "Engine/NetDriver.h"
#include "NG_AbilitySystemComponent.h"

UNG_AbilitySystemFunctionLibrary::UNG_AbilitySystemFunctionLibrary() {
}

bool UNG_AbilitySystemFunctionLibrary::ValidateAttributeForTransientModifier(FGameplayAttribute Attribute, EGameplayEffectAttributeCaptureSource CaptureSource) {
    return false;
}

void UNG_AbilitySystemFunctionLibrary::SetTransientExecutionModifiersOnContext(FGameplayEffectContextHandle ContextHandle, TArray<FGameplayEffectExecutionScopedModifierInfo>& TransientExecutionModifiers) {
}

bool UNG_AbilitySystemFunctionLibrary::SetLooseGameplayTagCount(AActor* Actor, const FGameplayTag& GameplayTag, int32 NewCount) {
    return false;
}

void UNG_AbilitySystemFunctionLibrary::SendReplicatedGameplayEventToActor(AActor* Actor, const FNG_ReplicatedGameplayEventData& Payload) {
}

float UNG_AbilitySystemFunctionLibrary::GetTotalCalculatedDamage(TMap<FGameplayTag, float>& DamagePerTagMap, bool ExcludeFatigue) {
    return 0.0f;
}

float UNG_AbilitySystemFunctionLibrary::GetPeriod(FGameplayEffectSpecHandle SpecHandle, bool& HasPeriod) {
    return 0.0f;
}

UNG_AbilitySystemComponent* UNG_AbilitySystemFunctionLibrary::GetNGAbilitySystemComponent(AActor* Actor, bool& IsValid) {
    return NULL;
}

TMap<FGameplayTag, float> UNG_AbilitySystemFunctionLibrary::GetCalculatedDamageOutputsWithoutCrit(FGameplayEffectContextHandle ContextHandle) {
    return TMap<FGameplayTag, float>();
}

TMap<FGameplayTag, float> UNG_AbilitySystemFunctionLibrary::GetCalculatedDamageOutputs(FGameplayEffectContextHandle ContextHandle) {
    return TMap<FGameplayTag, float>();
}

bool UNG_AbilitySystemFunctionLibrary::GameplayEffectContextsAreEqual(const FGameplayEffectContextHandle& A, const FGameplayEffectContextHandle& B) {
    return false;
}

FGameplayTagContainer UNG_AbilitySystemFunctionLibrary::FilterByTagRequirements(const FGameplayTagContainer& GameplayTags, const FGameplayTagRequirements& TagRequirements) {
    return FGameplayTagContainer{};
}

FGameplayTagContainer UNG_AbilitySystemFunctionLibrary::FilterByQuery(const FGameplayTagContainer& GameplayTags, const FGameplayTagQuery& Query) {
    return FGameplayTagContainer{};
}

FGameplayEffectExecutionScopedModifierInfo UNG_AbilitySystemFunctionLibrary::CreateScalableFloatTransientModifier(FGameplayAttribute Attribute, EGameplayEffectAttributeCaptureSource CaptureSource, bool Snapshot, TEnumAsByte<EGameplayModOp::Type> ModifierType, float Value, FGameplayTagRequirements SourceTags, FGameplayTagRequirements TargetTags) {
    return FGameplayEffectExecutionScopedModifierInfo{};
}

void UNG_AbilitySystemFunctionLibrary::AddTransientExecutionModifierToContext(FGameplayEffectContextHandle ContextHandle, FGameplayEffectExecutionScopedModifierInfo& TransientExecutionModifier) {
}

void UNG_AbilitySystemFunctionLibrary::AddTransientExecutionModifiersToContext(FGameplayEffectContextHandle ContextHandle, TArray<FGameplayEffectExecutionScopedModifierInfo>& TransientExecutionModifiers) {
}


