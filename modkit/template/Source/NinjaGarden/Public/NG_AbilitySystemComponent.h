#pragma once
#include "CoreMinimal.h"
#include "AbilitySystemComponent.h"
#include "ActiveGameplayEffectHandle.h"
#include "GameplayAbilitySpecHandle.h"
#include "Abilities/GameplayAbilityTargetTypes.h"
#include "AttributeSet.h"
#include "GameplayEffectTypes.h"
#include "GameplayEffectTypes.h"
#include "Abilities/GameplayAbilityTypes.h"
#include "GameplayTagContainer.h"
#include "GameplayTagContainer.h"
#include "NG_AbilityDamageEvent.h"
#include "NG_DeathStateStruct.h"
#include "NG_OnDeathStateChangedDelegate.h"
#include "NG_ReplicatedGameplayEventData.h"
#include "NG_ReplicatedStackCount.h"
#include "NG_WeaponDamageStruct.h"
#include "Templates/SubclassOf.h"
#include "NG_AbilitySystemComponent.generated.h"

class UGameplayAbility;
class UGameplayEffect;
class UNG_GameplayAbility;
class USkeletalMeshComponent;

UCLASS(Blueprintable, EditInlineNew, ClassGroup=Custom, meta=(BlueprintSpawnableComponent))
class NINJAGARDEN_API UNG_AbilitySystemComponent : public UAbilitySystemComponent {
    GENERATED_BODY()
public:
    UPROPERTY(BlueprintAssignable, BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    FNG_OnDeathStateChanged OnDeathStateChangedDelegate;
    
    UPROPERTY(EditAnywhere, meta=(AllowPrivateAccess=true))
    double AbilityQueueLength;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, Replicated, meta=(AllowPrivateAccess=true))
    TArray<FNG_ReplicatedStackCount> ReplicatedEffectTagMap;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, ReplicatedUsing=OnRep_DeathState, meta=(AllowPrivateAccess=true))
    FNG_DeathStateStruct DeathData;
    
private:
    UPROPERTY(BlueprintReadWrite, EditAnywhere, Instanced, meta=(AllowPrivateAccess=true))
    USkeletalMeshComponent* SkeletalMeshComponent;
    
public:
    UNG_AbilitySystemComponent(const FObjectInitializer& ObjectInitializer);

    virtual void GetLifetimeReplicatedProps(TArray<FLifetimeProperty>& OutLifetimeProps) const override;

    UFUNCTION(BlueprintCallable)
    void TryManuallyTriggerAbilityWithEvent(const FGameplayAbilitySpecHandle& AbilityHandle, FGameplayEventData Event);
    
    UFUNCTION(BlueprintCallable, Reliable, Server)
    void SetActiveGameplayEffectAndGrantedAbilityLevel(FActiveGameplayEffectHandle ActiveHandle, int32 NewLevel);
    
    UFUNCTION(BlueprintCallable, Reliable, Server)
    void ServerApplyClientAuthorativeDamage(FNG_AbilityDamageEvent DamageEvent);
    
    UFUNCTION(BlueprintCallable)
    int32 RemoveNumOfCooldowns(FGameplayTag CooldownTag, int32 NumToRemove);
    
    UFUNCTION(BlueprintCallable)
    void RemoveGameplayCueLocal(const FGameplayTag GameplayCueTag, const FGameplayCueParameters& GameplayCueParameters);
    
    UFUNCTION(BlueprintCallable)
    int32 RemoveActiveEffectsFromInstigatorByTag(FGameplayTag Tag, UAbilitySystemComponent* InstigatorASC, int32 StacksToRemove);
    
    UFUNCTION(BlueprintCallable, Reliable, Server)
    void ReduceAllActiveAbilityCooldownsBy(float Seconds);
    
    UFUNCTION(BlueprintCallable)
    void OnRep_DeathState(const FNG_DeathStateStruct& OldState);
    
    UFUNCTION(BlueprintCallable, Reliable, Server)
    void LevelUpAbility(FGameplayAbilitySpecHandle Handle);
    
    UFUNCTION(BlueprintCallable)
    bool IsGameplayAbilityActive(FGameplayAbilitySpecHandle AbilitySpecHandle);
    
    UFUNCTION(BlueprintCallable)
    bool IsDeadOrDying();
    
    UFUNCTION(BlueprintCallable)
    bool IsBackedByAttributeInEffect(TSubclassOf<UGameplayEffect> EffectClass, FGameplayAttribute Attribute, FGameplayAttribute BackingAttribute, FGameplayTagContainer SourceTags);
    
    UFUNCTION(BlueprintCallable, BlueprintPure)
    bool HasActiveGameplayEffectOfClass(const TSubclassOf<UGameplayEffect> EffectClass);
    
    UFUNCTION(BlueprintCallable)
    FNG_WeaponDamageStruct GetWeaponDamageScaling();
    
    UFUNCTION(BlueprintCallable, BlueprintPure)
    int32 GetTotalStacksOfActiveGameplayEffect(const TSubclassOf<UGameplayEffect> EffectClass);
    
    UFUNCTION(BlueprintCallable)
    UAbilitySystemComponent* GetSourceAbilitySystemComponentOfGrantedAbility(const FGameplayAbilitySpecHandle& AbilityHandle);
    
    UFUNCTION(BlueprintCallable, BlueprintPure)
    int32 GetProcChanceSuccesses(float ProcChance, const FGameplayTagContainer& SourceTags, const FGameplayTagContainer& TargetTags, bool CountForProcGameplayEvent);
    
    UFUNCTION(BlueprintCallable)
    void GetCurrentGameplayTags(FGameplayTagContainer& TagContainer);
    
    UFUNCTION(BlueprintCallable)
    void GetAllAbilitiesOfClass(const TSubclassOf<UGameplayAbility> Class, TArray<FGameplayAbilitySpecHandle>& Abilities);
    
    UFUNCTION(BlueprintCallable, BlueprintPure)
    void GetActiveGameplayEffectsOfClass(const TSubclassOf<UGameplayEffect> EffectClass, TArray<FActiveGameplayEffectHandle>& ActiveEffects) const;
    
    UFUNCTION(BlueprintCallable)
    void GetActiveAbilitiesWithTags(const FGameplayTagContainer& GameplayTagContainer, TArray<UNG_GameplayAbility*>& ActiveAbilities);
    
    UFUNCTION(BlueprintCallable, BlueprintPure)
    FGameplayAbilitySpecHandle GetAbilitySpecHandleFromAbilityObject(const UGameplayAbility* Ability) const;
    
    UFUNCTION(BlueprintCallable, BlueprintPure)
    FGameplayAbilitySpecHandle GetAbilitySpecHandleFromAbilityClass(const TSubclassOf<UNG_GameplayAbility> Ability) const;
    
    UFUNCTION(BlueprintCallable)
    void ExecuteGameplayCueLocal(const FGameplayTag GameplayCueTag, const FGameplayCueParameters& GameplayCueParameters);
    
    UFUNCTION(BlueprintCallable)
    float EvaluateAttributeWithAttributeDelta(FGameplayAttribute AttributeToEvaluate, FGameplayAttribute AttributeThatHasChanged, float Delta, FGameplayTagContainer RequiredModifierSourceTags, bool EvaluateWithBase, float CustomBase);
    
    UFUNCTION(BlueprintCallable, Client, Reliable)
    void ClientHandleReplicatedGameplayEvent(FNG_ReplicatedGameplayEventData Payload);
    
    UFUNCTION(BlueprintCallable)
    void CancelAbilitiesWithTags(const FGameplayTagContainer& WithTags, const FGameplayTagContainer& WithoutTags);
    
    UFUNCTION(BlueprintCallable)
    TArray<FActiveGameplayEffectHandle> BP_ApplyGameplayEffectSpecToTargetData(const FGameplayEffectSpecHandle& SpecHandle, FGameplayAbilityTargetDataHandle TargetData);
    
    UFUNCTION(BlueprintCallable)
    void ApplyClientAuthorativeDamage(const FNG_AbilityDamageEvent& DamageEvent);
    
    UFUNCTION(BlueprintCallable)
    void AddGameplayCueLocal(const FGameplayTag GameplayCueTag, const FGameplayCueParameters& GameplayCueParameters);
    
    UFUNCTION(BlueprintCallable)
    bool ActivateAbilityByClass(TSubclassOf<UGameplayAbility> InAbilityToActivate, FGameplayAbilitySpecHandle& SpecHandle, bool bAllowRemoteActivation);
    
    UFUNCTION(BlueprintCallable)
    void ActivateAbilitiesByTag(const FGameplayTagContainer& GameplayTagContainer, bool bAllowRemoteActivation, TArray<FGameplayAbilitySpecHandle>& ActivatedSpecHandles);
    
};

