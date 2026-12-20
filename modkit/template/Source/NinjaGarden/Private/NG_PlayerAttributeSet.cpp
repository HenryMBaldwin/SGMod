#include "NG_PlayerAttributeSet.h"
#include "Net/UnrealNetwork.h"

UNG_PlayerAttributeSet::UNG_PlayerAttributeSet() {
}

void UNG_PlayerAttributeSet::OnRep_UtilityExtraCharges(const FGameplayAttributeData& OldValue) {
}

void UNG_PlayerAttributeSet::OnRep_UtilityBaseLevel(const FGameplayAttributeData& OldValue) {
}

void UNG_PlayerAttributeSet::OnRep_Swiftness(const FGameplayAttributeData& OldValue) {
}

void UNG_PlayerAttributeSet::OnRep_Strength(const FGameplayAttributeData& OldValue) {
}

void UNG_PlayerAttributeSet::OnRep_Stamina(const FGameplayAttributeData& OldValue) {
}

void UNG_PlayerAttributeSet::OnRep_SpecialExtraCharges(const FGameplayAttributeData& OldValue) {
}

void UNG_PlayerAttributeSet::OnRep_SecondaryExtraCharges(const FGameplayAttributeData& OldValue) {
}

void UNG_PlayerAttributeSet::OnRep_RotationRate(const FGameplayAttributeData& OldValue) {
}

void UNG_PlayerAttributeSet::OnRep_Resilience(const FGameplayAttributeData& OldValue) {
}

void UNG_PlayerAttributeSet::OnRep_ProcChanceMultiplier(const FGameplayAttributeData& OldValue) {
}

void UNG_PlayerAttributeSet::OnRep_PrimaryAttackComboOffset(const FGameplayAttributeData& OldValue) {
}

void UNG_PlayerAttributeSet::OnRep_MovementExtraCharges(const FGameplayAttributeData& OldValue) {
}

void UNG_PlayerAttributeSet::OnRep_Luck(const FGameplayAttributeData& OldValue) {
}

void UNG_PlayerAttributeSet::OnRep_Intelligence(const FGameplayAttributeData& OldValue) {
}

void UNG_PlayerAttributeSet::OnRep_HealingExtraCharges(const FGameplayAttributeData& OldValue) {
}

void UNG_PlayerAttributeSet::OnRep_Finesse(const FGameplayAttributeData& OldValue) {
}

void UNG_PlayerAttributeSet::OnRep_Faith(const FGameplayAttributeData& OldValue) {
}

void UNG_PlayerAttributeSet::OnRep_DynamicAttribute(const FGameplayAttributeData& OldValue) {
}

void UNG_PlayerAttributeSet::OnRep_BloodReceivedScalar(const FGameplayAttributeData& OldValue) {
}

void UNG_PlayerAttributeSet::GetLifetimeReplicatedProps(TArray<FLifetimeProperty>& OutLifetimeProps) const {
    Super::GetLifetimeReplicatedProps(OutLifetimeProps);
    
    DOREPLIFETIME(UNG_PlayerAttributeSet, PrimaryAttackComboOffset);
    DOREPLIFETIME(UNG_PlayerAttributeSet, SecondaryExtraCharges);
    DOREPLIFETIME(UNG_PlayerAttributeSet, UtilityExtraCharges);
    DOREPLIFETIME(UNG_PlayerAttributeSet, SpecialExtraCharges);
    DOREPLIFETIME(UNG_PlayerAttributeSet, MovementExtraCharges);
    DOREPLIFETIME(UNG_PlayerAttributeSet, HealingExtraCharges);
    DOREPLIFETIME(UNG_PlayerAttributeSet, UtilityBaseLevel);
    DOREPLIFETIME(UNG_PlayerAttributeSet, BloodReceivedScalar);
    DOREPLIFETIME(UNG_PlayerAttributeSet, DynamicAttribute);
    DOREPLIFETIME(UNG_PlayerAttributeSet, ProcChanceMultiplier);
    DOREPLIFETIME(UNG_PlayerAttributeSet, Strength);
    DOREPLIFETIME(UNG_PlayerAttributeSet, Faith);
    DOREPLIFETIME(UNG_PlayerAttributeSet, Intelligence);
    DOREPLIFETIME(UNG_PlayerAttributeSet, Resilience);
    DOREPLIFETIME(UNG_PlayerAttributeSet, Stamina);
    DOREPLIFETIME(UNG_PlayerAttributeSet, Swiftness);
    DOREPLIFETIME(UNG_PlayerAttributeSet, Finesse);
    DOREPLIFETIME(UNG_PlayerAttributeSet, Luck);
    DOREPLIFETIME(UNG_PlayerAttributeSet, RotationRate);
}


