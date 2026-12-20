#pragma once
#include "CoreMinimal.h"
#include "EnvironmentQuery/EnvQueryTypes.h"
#include "UObject/NoExportTypes.h"
#include "Engine/CancellableAsyncAction.h"
#include "NG_RunEQSAtLocation_FailedDelegate.h"
#include "NG_RunEQSAtLocation_SuccessDelegate.h"
#include "NG_AsyncAction_RunEQSAtLocation.generated.h"

class UEnvQuery;
class UNG_AsyncAction_RunEQSAtLocation;
class UObject;

UCLASS(Blueprintable)
class NINJAGARDEN_API UNG_AsyncAction_RunEQSAtLocation : public UCancellableAsyncAction {
    GENERATED_BODY()
public:
    UPROPERTY(BlueprintAssignable, BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    FNG_RunEQSAtLocation_Success OnQuerySuccess;
    
    UPROPERTY(BlueprintAssignable, BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    FNG_RunEQSAtLocation_Failed OnQueryFailed;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    UEnvQuery* QueryTemplate;
    
    UNG_AsyncAction_RunEQSAtLocation();

    UFUNCTION(BlueprintCallable, BlueprintCosmetic, meta=(WorldContext="InWorldContextObject"))
    static UNG_AsyncAction_RunEQSAtLocation* RunEQSAtLocation(UObject* InWorldContextObject, UEnvQuery* NewQueryTemplate, const FVector& Location, TEnumAsByte<EEnvQueryRunMode::Type> RunMode);
    
};

