#include "NG_LootItem.h"
#include "Net/UnrealNetwork.h"

ANG_LootItem::ANG_LootItem(const FObjectInitializer& ObjectInitializer) : Super(ObjectInitializer) {
    this->bReplicates = true;
    const FProperty* p_RemoteRole = GetClass()->FindPropertyByName("RemoteRole");
    (*p_RemoteRole->ContainerPtrToValuePtr<TEnumAsByte<ENetRole>>(this)) = ROLE_SimulatedProxy;
    this->ItemAsset = NULL;
    this->ItemLevel = 0;
}

void ANG_LootItem::GetLifetimeReplicatedProps(TArray<FLifetimeProperty>& OutLifetimeProps) const {
    Super::GetLifetimeReplicatedProps(OutLifetimeProps);
    
    DOREPLIFETIME(ANG_LootItem, ItemAsset);
    DOREPLIFETIME(ANG_LootItem, ItemLevel);
}


