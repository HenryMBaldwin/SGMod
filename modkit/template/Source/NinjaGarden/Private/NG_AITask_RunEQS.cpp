#include "NG_AITask_RunEQS.h"
#include "AIController.h"
#include "Tasks/AITask.h"
#include "EnvironmentQuery/EnvQuery.h"

UNG_AITask_RunEQS::UNG_AITask_RunEQS() : UAITask(FObjectInitializer::Get()) {
}

UNG_AITask_RunEQS* UNG_AITask_RunEQS::RunEQS(AAIController* Controller, UEnvQuery* QueryTemplate, TEnumAsByte<EEnvQueryRunMode::Type> RunMode) {
    return NULL;
}


