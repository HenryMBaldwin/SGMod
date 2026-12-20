#include "NG_AsyncAction_SpawnActor.h"
#include "Templates/SubclassOf.h"
#include "Engine/NetDriver.h"
#include "GameFramework/Pawn.h"
#include "UObject/Object.h"

UNG_AsyncAction_SpawnActor::UNG_AsyncAction_SpawnActor() {
    this->Instigator = NULL;
}

UNG_AsyncAction_SpawnActor* UNG_AsyncAction_SpawnActor::SpawnActorAsync(UObject* InWorldContextObject, const FVector& Location, FRotator Rotation, TSubclassOf<AActor> Class, APawn* NewInstigator) {
    return NULL;
}


