#include "NG_AbilityActor.h"
#include "NG_AbilitySystemComponent.h"
#include "NG_SharedAttributeComponent.h"
#include "NG_SharedAttributeSet.h"

ANG_AbilityActor::ANG_AbilityActor(const FObjectInitializer& ObjectInitializer) : Super(ObjectInitializer) {
    this->bReplicates = true;
    const FProperty* p_RemoteRole = GetClass()->FindPropertyByName("RemoteRole");
    (*p_RemoteRole->ContainerPtrToValuePtr<TEnumAsByte<ENetRole>>(this)) = ROLE_SimulatedProxy;
    this->DeathDuration = 30.00f;
    this->EDefaultTeamId = ENG_TeamId::NoTeamId;
    this->MaxHealth = 100.00f;
    this->AbilitySystemComponent = CreateDefaultSubobject<UNG_AbilitySystemComponent>(TEXT("AbilitySystemComponent"));
    this->AbilitySet = NULL;
    this->AttributeComponent = CreateDefaultSubobject<UNG_SharedAttributeComponent>(TEXT("SharedAttributeComponent"));
    this->SharedAttributeSet = CreateDefaultSubobject<UNG_SharedAttributeSet>(TEXT("SharedAttributeSet"));
}

void ANG_AbilityActor::RemoveAfterDeath() {
}




