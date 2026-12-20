#include "NG_Breakable_Manager.h"
#include "Net/UnrealNetwork.h"
#include "Engine/NetDriver.h"
#include "NG_PooledFieldSystemActor.h"
#include "UObject/Object.h"

ANG_Breakable_Manager::ANG_Breakable_Manager(const FObjectInitializer& ObjectInitializer) : Super(ObjectInitializer) {
    this->bAlwaysRelevant = true;
    this->bReplicates = true;
    const FProperty* p_RemoteRole = GetClass()->FindPropertyByName("RemoteRole");
    (*p_RemoteRole->ContainerPtrToValuePtr<TEnumAsByte<ENetRole>>(this)) = ROLE_SimulatedProxy;
}

void ANG_Breakable_Manager::TriggerOnceAtLocation(const FVector& Location, float Radius) {
}

void ANG_Breakable_Manager::ReturnCollider(ANG_PooledFieldSystemActor* Collider) {
}

void ANG_Breakable_Manager::OnColliderOwnerDestroyed(AActor* ColliderOwner, TEnumAsByte<EEndPlayReason::Type> EndPlayReason) {
}

ANG_PooledFieldSystemActor* ANG_Breakable_Manager::GetCollider(AActor* ColliderOwner, float ColliderRadius) {
    return NULL;
}

ANG_Breakable_Manager* ANG_Breakable_Manager::GetBreakableManager(const UObject* WorldContextObject) {
    return NULL;
}

void ANG_Breakable_Manager::EmptyTracker() {
}

void ANG_Breakable_Manager::GetLifetimeReplicatedProps(TArray<FLifetimeProperty>& OutLifetimeProps) const {
    Super::GetLifetimeReplicatedProps(OutLifetimeProps);
    
    DOREPLIFETIME(ANG_Breakable_Manager, BreakableTracker);
}


