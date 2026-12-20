#pragma once
#include "CoreMinimal.h"
#include "UObject/NoExportTypes.h"
#include "UObject/NoExportTypes.h"
#include "Engine/CancellableAsyncAction.h"
#include "NG_SpawnedActorAsyncDelegateDelegate.h"
#include "Templates/SubclassOf.h"
#include "NG_AsyncAction_SpawnActor.generated.h"

class AActor;
class APawn;
class UNG_AsyncAction_SpawnActor;
class UObject;

UCLASS(Blueprintable)
class NINJAGARDEN_API UNG_AsyncAction_SpawnActor : public UCancellableAsyncAction {
    GENERATED_BODY()
public:
    UPROPERTY(BlueprintAssignable, BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    FNG_SpawnedActorAsyncDelegate Success;
    
    UPROPERTY(BlueprintAssignable, BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    FNG_SpawnedActorAsyncDelegate DidNotSpawn;
    
private:
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    APawn* Instigator;
    
public:
    UNG_AsyncAction_SpawnActor();

    UFUNCTION(BlueprintCallable, BlueprintCosmetic, meta=(WorldContext="InWorldContextObject"))
    static UNG_AsyncAction_SpawnActor* SpawnActorAsync(UObject* InWorldContextObject, const FVector& Location, FRotator Rotation, TSubclassOf<AActor> Class, APawn* NewInstigator);
    
};

