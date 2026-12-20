#pragma once
#include "CoreMinimal.h"
#include "EnvironmentQuery/EnvQueryTypes.h"
#include "NG_AIDynamicParam.h"
#include "StateTreeEQSQueryLocations.h"
#include "NG_StateTreeRunEQSQueryTaskInstanceData.generated.h"

class UEnvQuery;

USTRUCT(BlueprintType)
struct NINJAGARDEN_API FNG_StateTreeRunEQSQueryTaskInstanceData {
    GENERATED_BODY()
public:
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    UEnvQuery* QueryTemplate;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    TArray<FNG_AIDynamicParam> QueryConfig;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    TEnumAsByte<EEnvQueryRunMode::Type> RunMode;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    bool bHasFinished;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    FStateTreeEQSQueryLocations QueryLocations;
    
    FNG_StateTreeRunEQSQueryTaskInstanceData();
};

