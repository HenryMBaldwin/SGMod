#include "NG_EventManager.h"
#include "Engine/NetDriver.h"
#include "NG_PortalSpawner.h"

ANG_EventManager::ANG_EventManager(const FObjectInitializer& ObjectInitializer) : Super(ObjectInitializer) {
    this->EventActorOwner = NULL;
    this->EventPortalSpawner = NULL;
    this->CachedEventData = NULL;
    this->QuestEventConditions = NULL;
}

void ANG_EventManager::SpawnEventActorFromName(const FName& EventName, AActor* InEventActorOwner, FTransform Transform, ANG_PortalSpawner* PortalSpawner) {
}

void ANG_EventManager::OnEventActorClassLoaded() {
}


