#pragma once
#include "CoreMinimal.h"
#include "UObject/NoExportTypes.h"
#include "Kismet/BlueprintFunctionLibrary.h"
#include "NG_AIFunctionLibrary.generated.h"

class AAIController;
class AActor;
class APawn;

UCLASS(Blueprintable)
class NINJAGARDEN_API UNG_AIFunctionLibrary : public UBlueprintFunctionLibrary {
    GENERATED_BODY()
public:
    UNG_AIFunctionLibrary();

    UFUNCTION(BlueprintCallable)
    static bool IsSpawnPointNavSafe(APawn* QueryingPawn, FVector Point);
    
    UFUNCTION(BlueprintCallable)
    static float GetRemainingPathLength(AAIController* Controller, AActor* TargetActor);
    
};

