#include "NG_CurseManager.h"
#include "NG_AbilitySystemComponent.h"
#include "Net/UnrealNetwork.h"
#include "AbilitySystemComponent.h"
#include "NG_CurseAsset.h"
#include "UObject/Object.h"

ANG_CurseManager::ANG_CurseManager(const FObjectInitializer& ObjectInitializer) : Super(ObjectInitializer) {
    this->AbilitySystemComponent = CreateDefaultSubobject<UNG_AbilitySystemComponent>(TEXT("AbilitySystemComponent"));
}

void ANG_CurseManager::OnRep_ActiveCurses(const TArray<UNG_CurseAsset*>& OldCurses) {
}

ANG_CurseManager* ANG_CurseManager::GetCurseManager(const UObject* WorldContextObject) {
    return NULL;
}

UNG_CurseAsset* ANG_CurseManager::GetCurseByProgressionTag(const UObject* WorldContextObject, const FGameplayTag& ProgressionTag) {
    return NULL;
}

TArray<UNG_CurseAsset*> ANG_CurseManager::GetActiveCurses() {
    return TArray<UNG_CurseAsset*>();
}

UAbilitySystemComponent* ANG_CurseManager::GetAbilitySystemComponent() const {
    return NULL;
}

void ANG_CurseManager::GetLifetimeReplicatedProps(TArray<FLifetimeProperty>& OutLifetimeProps) const {
    Super::GetLifetimeReplicatedProps(OutLifetimeProps);
    
    DOREPLIFETIME(ANG_CurseManager, ReplicatedActiveCurses);
}


