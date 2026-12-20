#pragma once
#include "CoreMinimal.h"
#include "AttributeSet.h"
#include "NG_AttributeSet.h"
#include "NG_PlayerAttributeSet.generated.h"

UCLASS(Blueprintable)
class NINJAGARDEN_API UNG_PlayerAttributeSet : public UNG_AttributeSet {
    GENERATED_BODY()
public:
    UPROPERTY(BlueprintReadWrite, EditAnywhere, ReplicatedUsing=OnRep_PrimaryAttackComboOffset, meta=(AllowPrivateAccess=true))
    FGameplayAttributeData PrimaryAttackComboOffset;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, ReplicatedUsing=OnRep_SecondaryExtraCharges, meta=(AllowPrivateAccess=true))
    FGameplayAttributeData SecondaryExtraCharges;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, ReplicatedUsing=OnRep_UtilityExtraCharges, meta=(AllowPrivateAccess=true))
    FGameplayAttributeData UtilityExtraCharges;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, ReplicatedUsing=OnRep_SpecialExtraCharges, meta=(AllowPrivateAccess=true))
    FGameplayAttributeData SpecialExtraCharges;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, ReplicatedUsing=OnRep_MovementExtraCharges, meta=(AllowPrivateAccess=true))
    FGameplayAttributeData MovementExtraCharges;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, ReplicatedUsing=OnRep_HealingExtraCharges, meta=(AllowPrivateAccess=true))
    FGameplayAttributeData HealingExtraCharges;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, ReplicatedUsing=OnRep_UtilityBaseLevel, meta=(AllowPrivateAccess=true))
    FGameplayAttributeData UtilityBaseLevel;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, ReplicatedUsing=OnRep_BloodReceivedScalar, meta=(AllowPrivateAccess=true))
    FGameplayAttributeData BloodReceivedScalar;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, ReplicatedUsing=OnRep_DynamicAttribute, meta=(AllowPrivateAccess=true))
    FGameplayAttributeData DynamicAttribute;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, ReplicatedUsing=OnRep_ProcChanceMultiplier, meta=(AllowPrivateAccess=true))
    FGameplayAttributeData ProcChanceMultiplier;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, ReplicatedUsing=OnRep_Strength, meta=(AllowPrivateAccess=true))
    FGameplayAttributeData Strength;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, ReplicatedUsing=OnRep_Faith, meta=(AllowPrivateAccess=true))
    FGameplayAttributeData Faith;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, ReplicatedUsing=OnRep_Intelligence, meta=(AllowPrivateAccess=true))
    FGameplayAttributeData Intelligence;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, ReplicatedUsing=OnRep_Resilience, meta=(AllowPrivateAccess=true))
    FGameplayAttributeData Resilience;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, ReplicatedUsing=OnRep_Stamina, meta=(AllowPrivateAccess=true))
    FGameplayAttributeData Stamina;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, ReplicatedUsing=OnRep_Swiftness, meta=(AllowPrivateAccess=true))
    FGameplayAttributeData Swiftness;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, ReplicatedUsing=OnRep_Finesse, meta=(AllowPrivateAccess=true))
    FGameplayAttributeData Finesse;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, ReplicatedUsing=OnRep_Luck, meta=(AllowPrivateAccess=true))
    FGameplayAttributeData Luck;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, ReplicatedUsing=OnRep_RotationRate, meta=(AllowPrivateAccess=true))
    FGameplayAttributeData RotationRate;
    
    UNG_PlayerAttributeSet();

    virtual void GetLifetimeReplicatedProps(TArray<FLifetimeProperty>& OutLifetimeProps) const override;

protected:
    UFUNCTION(BlueprintCallable)
    void OnRep_UtilityExtraCharges(const FGameplayAttributeData& OldValue);
    
    UFUNCTION(BlueprintCallable)
    void OnRep_UtilityBaseLevel(const FGameplayAttributeData& OldValue);
    
    UFUNCTION(BlueprintCallable)
    void OnRep_Swiftness(const FGameplayAttributeData& OldValue);
    
    UFUNCTION(BlueprintCallable)
    void OnRep_Strength(const FGameplayAttributeData& OldValue);
    
    UFUNCTION(BlueprintCallable)
    void OnRep_Stamina(const FGameplayAttributeData& OldValue);
    
    UFUNCTION(BlueprintCallable)
    void OnRep_SpecialExtraCharges(const FGameplayAttributeData& OldValue);
    
    UFUNCTION(BlueprintCallable)
    void OnRep_SecondaryExtraCharges(const FGameplayAttributeData& OldValue);
    
    UFUNCTION(BlueprintCallable)
    void OnRep_RotationRate(const FGameplayAttributeData& OldValue);
    
    UFUNCTION(BlueprintCallable)
    void OnRep_Resilience(const FGameplayAttributeData& OldValue);
    
    UFUNCTION(BlueprintCallable)
    void OnRep_ProcChanceMultiplier(const FGameplayAttributeData& OldValue);
    
    UFUNCTION(BlueprintCallable)
    void OnRep_PrimaryAttackComboOffset(const FGameplayAttributeData& OldValue);
    
    UFUNCTION(BlueprintCallable)
    void OnRep_MovementExtraCharges(const FGameplayAttributeData& OldValue);
    
    UFUNCTION(BlueprintCallable)
    void OnRep_Luck(const FGameplayAttributeData& OldValue);
    
    UFUNCTION(BlueprintCallable)
    void OnRep_Intelligence(const FGameplayAttributeData& OldValue);
    
    UFUNCTION(BlueprintCallable)
    void OnRep_HealingExtraCharges(const FGameplayAttributeData& OldValue);
    
    UFUNCTION(BlueprintCallable)
    void OnRep_Finesse(const FGameplayAttributeData& OldValue);
    
    UFUNCTION(BlueprintCallable)
    void OnRep_Faith(const FGameplayAttributeData& OldValue);
    
    UFUNCTION(BlueprintCallable)
    void OnRep_DynamicAttribute(const FGameplayAttributeData& OldValue);
    
    UFUNCTION(BlueprintCallable)
    void OnRep_BloodReceivedScalar(const FGameplayAttributeData& OldValue);
    
};

