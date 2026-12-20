#include "NG_AIFunctionLibrary.h"
#include "AIController.h"
#include "Engine/NetDriver.h"
#include "GameFramework/Pawn.h"

UNG_AIFunctionLibrary::UNG_AIFunctionLibrary() {
}

bool UNG_AIFunctionLibrary::IsSpawnPointNavSafe(APawn* QueryingPawn, FVector Point) {
    return false;
}

float UNG_AIFunctionLibrary::GetRemainingPathLength(AAIController* Controller, AActor* TargetActor) {
    return 0.0f;
}


