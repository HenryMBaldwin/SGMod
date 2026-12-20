#pragma once
#include "CoreMinimal.h"
#include "NG_PlayerStats.h"
#include "NG_PlayerStatsChangedDelegate.h"
#include "NG_SharedAttributeChangedDelegate.h"
#include "NG_SharedAttributeComponent.h"
#include "NG_PlayerAttributeComponent.generated.h"

class AActor;
class UNG_PlayerAttributeComponent;
class UNG_PlayerAttributeSet;

UCLASS(Blueprintable, ClassGroup=Custom, meta=(BlueprintSpawnableComponent))
class NINJAGARDEN_API UNG_PlayerAttributeComponent : public UNG_SharedAttributeComponent {
    GENERATED_BODY()
public:
    UPROPERTY(BlueprintAssignable, BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    FNG_PlayerStatsChanged OnStatsChanged;
    
    UPROPERTY(BlueprintAssignable, BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    FNG_SharedAttributeChanged OnRotationRateChanged;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, Instanced, meta=(AllowPrivateAccess=true))
    UNG_PlayerAttributeSet* PlayerAttributeSet;
    
    UNG_PlayerAttributeComponent(const FObjectInitializer& ObjectInitializer);

    UFUNCTION(BlueprintCallable, BlueprintPure)
    float GetUtilityExtraCharges() const;
    
    UFUNCTION(BlueprintCallable, BlueprintPure)
    int32 GetUtilityBaseLevel() const;
    
    UFUNCTION(BlueprintCallable, BlueprintPure)
    float GetSwiftness() const;
    
    UFUNCTION(BlueprintCallable, BlueprintPure)
    float GetStrength() const;
    
    UFUNCTION(BlueprintCallable, BlueprintPure)
    float GetStamina() const;
    
    UFUNCTION(BlueprintCallable, BlueprintPure)
    float GetSpecialExtraCharges() const;
    
    UFUNCTION(BlueprintCallable, BlueprintPure)
    float GetSecondaryExtraCharges() const;
    
    UFUNCTION(BlueprintCallable, BlueprintPure)
    float GetRotationRate() const;
    
    UFUNCTION(BlueprintCallable, BlueprintPure)
    float GetResilience() const;
    
    UFUNCTION(BlueprintCallable, BlueprintPure)
    int32 GetPrimaryAttackComboOffset() const;
    
    UFUNCTION(BlueprintCallable)
    FNG_PlayerStats GetPlayerStats();
    
    UFUNCTION(BlueprintCallable, BlueprintPure)
    float GetMovementExtraCharges() const;
    
    UFUNCTION(BlueprintCallable, BlueprintPure)
    float GetLuck() const;
    
    UFUNCTION(BlueprintCallable, BlueprintPure)
    float GetIntelligence() const;
    
    UFUNCTION(BlueprintCallable, BlueprintPure)
    float GetHealingExtraCharges() const;
    
    UFUNCTION(BlueprintCallable, BlueprintPure)
    float GetFinesse() const;
    
    UFUNCTION(BlueprintCallable, BlueprintPure)
    float GetFaith() const;
    
    UFUNCTION(BlueprintCallable, BlueprintPure)
    float GetBloodReceivedScalar() const;
    
    UFUNCTION(BlueprintCallable, BlueprintPure)
    static UNG_PlayerAttributeComponent* FindPlayerAttributeComponent(const AActor* Actor);
    
};

