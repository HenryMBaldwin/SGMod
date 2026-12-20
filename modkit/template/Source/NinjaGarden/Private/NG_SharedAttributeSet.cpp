#include "NG_SharedAttributeSet.h"
#include "Net/UnrealNetwork.h"

UNG_SharedAttributeSet::UNG_SharedAttributeSet() {
}

void UNG_SharedAttributeSet::OnRep_TimeDilation(const FGameplayAttributeData& OldValue) {
}

void UNG_SharedAttributeSet::OnRep_SummonLifetimeMultiplier(const FGameplayAttributeData& OldValue) {
}

void UNG_SharedAttributeSet::OnRep_SummonDamage(const FGameplayAttributeData& OldValue) {
}

void UNG_SharedAttributeSet::OnRep_SizeScale(const FGameplayAttributeData& OldValue) {
}

void UNG_SharedAttributeSet::OnRep_MovementSpeedBase(const FGameplayAttributeData& OldValue) {
}

void UNG_SharedAttributeSet::OnRep_MovementSpeed(const FGameplayAttributeData& OldValue) {
}

void UNG_SharedAttributeSet::OnRep_MaxHealth(const FGameplayAttributeData& OldValue) {
}

void UNG_SharedAttributeSet::OnRep_MaxEnergy(const FGameplayAttributeData& OldValue) {
}

void UNG_SharedAttributeSet::OnRep_HealthRecoup(const FGameplayAttributeData& OldValue) {
}

void UNG_SharedAttributeSet::OnRep_Health(const FGameplayAttributeData& OldValue) {
}

void UNG_SharedAttributeSet::OnRep_FatigueArmor(const FGameplayAttributeData& OldValue) {
}

void UNG_SharedAttributeSet::OnRep_EnergyRegen(const FGameplayAttributeData& OldValue) {
}

void UNG_SharedAttributeSet::OnRep_EnergyCostMultiplier(const FGameplayAttributeData& OldValue) {
}

void UNG_SharedAttributeSet::OnRep_Energy(const FGameplayAttributeData& OldValue) {
}

void UNG_SharedAttributeSet::OnRep_DamageResistance(const FGameplayAttributeData& OldValue) {
}

void UNG_SharedAttributeSet::OnRep_DamageOverTimeMultiplier(const FGameplayAttributeData& OldValue) {
}

void UNG_SharedAttributeSet::OnRep_CritMultiplier(const FGameplayAttributeData& OldValue) {
}

void UNG_SharedAttributeSet::OnRep_CritChance(const FGameplayAttributeData& OldValue) {
}

void UNG_SharedAttributeSet::OnRep_CooldownRate(const FGameplayAttributeData& OldValue) {
}

void UNG_SharedAttributeSet::OnRep_Blood(const FGameplayAttributeData& OldValue) {
}

void UNG_SharedAttributeSet::OnRep_BaseSoulDamage(const FGameplayAttributeData& OldValue) {
}

void UNG_SharedAttributeSet::OnRep_BaseSanguineDamage(const FGameplayAttributeData& OldValue) {
}

void UNG_SharedAttributeSet::OnRep_BasePhysicalDamage(const FGameplayAttributeData& OldValue) {
}

void UNG_SharedAttributeSet::OnRep_BaseLightningDamage(const FGameplayAttributeData& OldValue) {
}

void UNG_SharedAttributeSet::OnRep_BaseFireDamage(const FGameplayAttributeData& OldValue) {
}

void UNG_SharedAttributeSet::OnRep_BaseFatigueDamage(const FGameplayAttributeData& OldValue) {
}

void UNG_SharedAttributeSet::OnRep_BaseBlightDamage(const FGameplayAttributeData& OldValue) {
}

void UNG_SharedAttributeSet::OnRep_AttackSpeedMultiplier(const FGameplayAttributeData& OldValue) {
}

void UNG_SharedAttributeSet::GetLifetimeReplicatedProps(TArray<FLifetimeProperty>& OutLifetimeProps) const {
    Super::GetLifetimeReplicatedProps(OutLifetimeProps);
    
    DOREPLIFETIME(UNG_SharedAttributeSet, Health);
    DOREPLIFETIME(UNG_SharedAttributeSet, MaxHealth);
    DOREPLIFETIME(UNG_SharedAttributeSet, HealthRecoup);
    DOREPLIFETIME(UNG_SharedAttributeSet, CritChance);
    DOREPLIFETIME(UNG_SharedAttributeSet, CritMultiplier);
    DOREPLIFETIME(UNG_SharedAttributeSet, DamageOverTimeMultiplier);
    DOREPLIFETIME(UNG_SharedAttributeSet, AttackSpeedMultiplier);
    DOREPLIFETIME(UNG_SharedAttributeSet, MovementSpeedBase);
    DOREPLIFETIME(UNG_SharedAttributeSet, MovementSpeed);
    DOREPLIFETIME(UNG_SharedAttributeSet, FatigueArmor);
    DOREPLIFETIME(UNG_SharedAttributeSet, Energy);
    DOREPLIFETIME(UNG_SharedAttributeSet, MaxEnergy);
    DOREPLIFETIME(UNG_SharedAttributeSet, EnergyRegen);
    DOREPLIFETIME(UNG_SharedAttributeSet, EnergyCostMultiplier);
    DOREPLIFETIME(UNG_SharedAttributeSet, CooldownRate);
    DOREPLIFETIME(UNG_SharedAttributeSet, TimeDilation);
    DOREPLIFETIME(UNG_SharedAttributeSet, SizeScale);
    DOREPLIFETIME(UNG_SharedAttributeSet, Blood);
    DOREPLIFETIME(UNG_SharedAttributeSet, SummonLifetimeMultiplier);
    DOREPLIFETIME(UNG_SharedAttributeSet, SummonDamage);
    DOREPLIFETIME(UNG_SharedAttributeSet, DamageResistance);
    DOREPLIFETIME(UNG_SharedAttributeSet, BasePhysicalDamage);
    DOREPLIFETIME(UNG_SharedAttributeSet, BaseBlightDamage);
    DOREPLIFETIME(UNG_SharedAttributeSet, BaseSoulDamage);
    DOREPLIFETIME(UNG_SharedAttributeSet, BaseSanguineDamage);
    DOREPLIFETIME(UNG_SharedAttributeSet, BaseFireDamage);
    DOREPLIFETIME(UNG_SharedAttributeSet, BaseLightningDamage);
    DOREPLIFETIME(UNG_SharedAttributeSet, BaseFatigueDamage);
}


