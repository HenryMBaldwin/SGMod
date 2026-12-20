#pragma once
#include "CoreMinimal.h"
#include "UObject/NoExportTypes.h"
#include "Engine/CancellableAsyncAction.h"
#include "NG_OnGetRandomReachablePointFinishedDelegate.h"
#include "NG_AsyncAction_GetRandomReachablePoint.generated.h"

class ANG_NavigationInvokerActor;
class UNG_AsyncAction_GetRandomReachablePoint;
class UObject;

UCLASS(Blueprintable)
class NINJAGARDEN_API UNG_AsyncAction_GetRandomReachablePoint : public UCancellableAsyncAction {
    GENERATED_BODY()
public:
    UPROPERTY(BlueprintAssignable, BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    FNG_OnGetRandomReachablePointFinished Finished;
    
private:
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    ANG_NavigationInvokerActor* InvokerActor;
    
public:
    UNG_AsyncAction_GetRandomReachablePoint();

    UFUNCTION(BlueprintCallable, BlueprintCosmetic, meta=(WorldContext="InWorldContextObject"))
    static UNG_AsyncAction_GetRandomReachablePoint* GetRandomReachablePointWithAutoNav(UObject* InWorldContextObject, const FVector& Origin, float Radius, float Delay);
    
};

