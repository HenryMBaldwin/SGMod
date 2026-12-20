#pragma once
#include "CoreMinimal.h"
#include "Components/ActorComponent.h"
#include "NG_DeathStateStruct.h"
#include "NG_SharedAttributeChangedDelegate.h"
#include "NG_SharedDeathEventDelegate.h"
#include "NG_SharedAttributeComponent.generated.h"

class AActor;
class UNG_AbilitySystemComponent;
class UNG_SharedAttributeComponent;
class UNG_SharedAttributeSet;

UCLASS(Blueprintable, ClassGroup=Custom, meta=(BlueprintSpawnableComponent))
class NINJAGARDEN_API UNG_SharedAttributeComponent : public UActorComponent {
    GENERATED_BODY()
public:
    UPROPERTY(BlueprintAssignable, BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    FNG_SharedDeathEvent OnDeathStarted;
    
    UPROPERTY(BlueprintAssignable, BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    FNG_SharedDeathEvent OnDeathFinished;
    
    UPROPERTY(BlueprintAssignable, BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    FNG_SharedAttributeChanged OnHealthChanged;
    
    UPROPERTY(BlueprintAssignable, BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    FNG_SharedAttributeChanged OnMaxHealthChanged;
    
    UPROPERTY(BlueprintAssignable, BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    FNG_SharedAttributeChanged OnFatigueChanged;
    
    UPROPERTY(BlueprintAssignable, BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    FNG_SharedAttributeChanged OnFatigueArmorChanged;
    
    UPROPERTY(BlueprintAssignable, BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    FNG_SharedAttributeChanged OnEnergyChanged;
    
    UPROPERTY(BlueprintAssignable, BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    FNG_SharedAttributeChanged OnMaxEnergyChanged;
    
    UPROPERTY(BlueprintAssignable, BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    FNG_SharedAttributeChanged OnHealthRecoupChanged;
    
    UPROPERTY(BlueprintAssignable, BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    FNG_SharedAttributeChanged OnMovementSpeedBaseChanged;
    
    UPROPERTY(BlueprintAssignable, BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    FNG_SharedAttributeChanged OnMovementSpeedChanged;
    
    UPROPERTY(BlueprintAssignable, BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    FNG_SharedAttributeChanged OnTimeDilationChanged;
    
    UPROPERTY(BlueprintAssignable, BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    FNG_SharedAttributeChanged OnSizeScaleChanged;
    
    UPROPERTY(BlueprintAssignable, BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    FNG_SharedAttributeChanged OnBloodChanged;
    
protected:
    UPROPERTY(BlueprintReadWrite, EditAnywhere, Instanced, meta=(AllowPrivateAccess=true))
    UNG_AbilitySystemComponent* AbilitySystemComponent;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, Instanced, meta=(AllowPrivateAccess=true))
    UNG_SharedAttributeSet* SharedAttributeSet;
    
public:
    UNG_SharedAttributeComponent(const FObjectInitializer& ObjectInitializer);

    UFUNCTION(BlueprintCallable, BlueprintPure=false)
    bool IsDeadOrDying() const;
    
    UFUNCTION(BlueprintCallable)
    void HandleDeathStateChanged(FNG_DeathStateStruct OldState, FNG_DeathStateStruct NewState);
    
    UFUNCTION(BlueprintCallable, BlueprintPure)
    float GetTimeDilation() const;
    
    UFUNCTION(BlueprintCallable, BlueprintPure)
    float GetSummonLifetimeMultiplier() const;
    
    UFUNCTION(BlueprintCallable, BlueprintPure)
    float GetSizeScale() const;
    
    UFUNCTION(BlueprintCallable, BlueprintPure)
    float GetMovementSpeed() const;
    
    UFUNCTION(BlueprintCallable, BlueprintPure)
    float GetMaxHealth() const;
    
    UFUNCTION(BlueprintCallable, BlueprintPure)
    float GetMaxFatigue() const;
    
    UFUNCTION(BlueprintCallable, BlueprintPure)
    float GetMaxEnergy() const;
    
    UFUNCTION(BlueprintCallable, BlueprintPure)
    float GetHealthRecoup() const;
    
    UFUNCTION(BlueprintCallable, BlueprintPure)
    float GetHealthNormalized() const;
    
    UFUNCTION(BlueprintCallable, BlueprintPure)
    float GetHealth() const;
    
    UFUNCTION(BlueprintCallable, BlueprintPure)
    float GetFatigueNormalized() const;
    
    UFUNCTION(BlueprintCallable, BlueprintPure)
    float GetFatigueArmor() const;
    
    UFUNCTION(BlueprintCallable, BlueprintPure)
    float GetFatigue() const;
    
    UFUNCTION(BlueprintCallable, BlueprintPure)
    float GetEnergyNormalized() const;
    
    UFUNCTION(BlueprintCallable, BlueprintPure)
    float GetEnergy() const;
    
    UFUNCTION(BlueprintCallable, BlueprintPure)
    float GetCooldownRate() const;
    
    UFUNCTION(BlueprintCallable, BlueprintPure)
    float GetBlood() const;
    
    UFUNCTION(BlueprintCallable, BlueprintPure)
    static UNG_SharedAttributeComponent* FindSharedAttributeComponent(const AActor* Actor);
    
    UFUNCTION(BlueprintCallable)
    void DamageSelfDestruct();
    
    UFUNCTION(BlueprintCallable)
    void ApplyDamage(float Damage);
    
};

