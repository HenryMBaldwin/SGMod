#pragma once
#include "CoreMinimal.h"
#include "Kismet/BlueprintFunctionLibrary.h"
#include "GameplayEffectAttributeCaptureDefinition.h"
#include "GameplayEffectTypes.h"
#include "AttributeSet.h"
#include "GameplayEffectTypes.h"
#include "GameplayEffect.h"
#include "GameplayEffectTypes.h"
#include "GameplayEffectTypes.h"
#include "GameplayTagContainer.h"
#include "GameplayTagContainer.h"
#include "GameplayTagContainer.h"
#include "NG_ReplicatedGameplayEventData.h"
#include "NG_AbilitySystemFunctionLibrary.generated.h"

class AActor;
class UNG_AbilitySystemComponent;

UCLASS(Blueprintable)
class NINJAGARDEN_API UNG_AbilitySystemFunctionLibrary : public UBlueprintFunctionLibrary {
    GENERATED_BODY()
public:
    UNG_AbilitySystemFunctionLibrary();

    UFUNCTION(BlueprintCallable)
    static bool ValidateAttributeForTransientModifier(FGameplayAttribute Attribute, EGameplayEffectAttributeCaptureSource CaptureSource);
    
    UFUNCTION(BlueprintCallable)
    static void SetTransientExecutionModifiersOnContext(FGameplayEffectContextHandle ContextHandle, UPARAM(Ref) TArray<FGameplayEffectExecutionScopedModifierInfo>& TransientExecutionModifiers);
    
    UFUNCTION(BlueprintCallable)
    static bool SetLooseGameplayTagCount(AActor* Actor, const FGameplayTag& GameplayTag, int32 NewCount);
    
    UFUNCTION(BlueprintCallable)
    static void SendReplicatedGameplayEventToActor(AActor* Actor, const FNG_ReplicatedGameplayEventData& Payload);
    
    UFUNCTION(BlueprintCallable)
    static float GetTotalCalculatedDamage(UPARAM(Ref) TMap<FGameplayTag, float>& DamagePerTagMap, bool ExcludeFatigue);
    
    UFUNCTION(BlueprintCallable, BlueprintPure)
    static float GetPeriod(FGameplayEffectSpecHandle SpecHandle, bool& HasPeriod);
    
    UFUNCTION(BlueprintCallable)
    static UNG_AbilitySystemComponent* GetNGAbilitySystemComponent(AActor* Actor, bool& IsValid);
    
    UFUNCTION(BlueprintCallable)
    static TMap<FGameplayTag, float> GetCalculatedDamageOutputsWithoutCrit(FGameplayEffectContextHandle ContextHandle);
    
    UFUNCTION(BlueprintCallable)
    static TMap<FGameplayTag, float> GetCalculatedDamageOutputs(FGameplayEffectContextHandle ContextHandle);
    
    UFUNCTION(BlueprintCallable, BlueprintPure)
    static bool GameplayEffectContextsAreEqual(const FGameplayEffectContextHandle& A, const FGameplayEffectContextHandle& B);
    
    UFUNCTION(BlueprintCallable)
    static FGameplayTagContainer FilterByTagRequirements(const FGameplayTagContainer& GameplayTags, const FGameplayTagRequirements& TagRequirements);
    
    UFUNCTION(BlueprintCallable)
    static FGameplayTagContainer FilterByQuery(const FGameplayTagContainer& GameplayTags, const FGameplayTagQuery& Query);
    
    UFUNCTION(BlueprintCallable)
    static FGameplayEffectExecutionScopedModifierInfo CreateScalableFloatTransientModifier(FGameplayAttribute Attribute, EGameplayEffectAttributeCaptureSource CaptureSource, bool Snapshot, TEnumAsByte<EGameplayModOp::Type> ModifierType, float Value, FGameplayTagRequirements SourceTags, FGameplayTagRequirements TargetTags);
    
    UFUNCTION(BlueprintCallable)
    static void AddTransientExecutionModifierToContext(FGameplayEffectContextHandle ContextHandle, UPARAM(Ref) FGameplayEffectExecutionScopedModifierInfo& TransientExecutionModifier);
    
    UFUNCTION(BlueprintCallable)
    static void AddTransientExecutionModifiersToContext(FGameplayEffectContextHandle ContextHandle, UPARAM(Ref) TArray<FGameplayEffectExecutionScopedModifierInfo>& TransientExecutionModifiers);
    
};

