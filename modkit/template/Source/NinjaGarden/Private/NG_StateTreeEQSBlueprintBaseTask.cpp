#include "NG_StateTreeEQSBlueprintBaseTask.h"

UNG_StateTreeEQSBlueprintBaseTask::UNG_StateTreeEQSBlueprintBaseTask(const FObjectInitializer& ObjectInitializer) : Super(ObjectInitializer) {
    this->QueryTemplate = NULL;
    this->RunMode = EEnvQueryRunMode::RandomBest5Pct;
    this->bHasFinished = false;
    this->bScaleQueryConfigs = true;
}


