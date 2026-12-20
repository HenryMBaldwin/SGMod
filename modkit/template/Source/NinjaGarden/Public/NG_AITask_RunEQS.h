#pragma once
#include "CoreMinimal.h"
#include "Tasks/AITask.h"
#include "EnvironmentQuery/EnvQueryTypes.h"
#include "NG_RunEQSTaskCompletedSignatureDelegate.h"
#include "NG_AITask_RunEQS.generated.h"

class AAIController;
class UEnvQuery;
class UNG_AITask_RunEQS;

UCLASS(Blueprintable)
class NINJAGARDEN_API UNG_AITask_RunEQS : public UAITask {
    GENERATED_BODY()
public:
    UPROPERTY(BlueprintAssignable, BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    FNG_RunEQSTaskCompletedSignature OnEQSFinished;
    
    UNG_AITask_RunEQS();

    UFUNCTION(BlueprintCallable)
    static UNG_AITask_RunEQS* RunEQS(AAIController* Controller, UEnvQuery* QueryTemplate, TEnumAsByte<EEnvQueryRunMode::Type> RunMode);
    
};

