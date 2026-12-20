#include "NG_AsyncAction_RunEQSAtLocation.h"
#include "EnvironmentQuery/EnvQuery.h"
#include "UObject/Object.h"

UNG_AsyncAction_RunEQSAtLocation::UNG_AsyncAction_RunEQSAtLocation() {
    this->QueryTemplate = NULL;
}

UNG_AsyncAction_RunEQSAtLocation* UNG_AsyncAction_RunEQSAtLocation::RunEQSAtLocation(UObject* InWorldContextObject, UEnvQuery* NewQueryTemplate, const FVector& Location, TEnumAsByte<EEnvQueryRunMode::Type> RunMode) {
    return NULL;
}


