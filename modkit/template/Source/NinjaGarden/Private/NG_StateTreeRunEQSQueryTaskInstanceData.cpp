#include "NG_StateTreeRunEQSQueryTaskInstanceData.h"

FNG_StateTreeRunEQSQueryTaskInstanceData::FNG_StateTreeRunEQSQueryTaskInstanceData() {
    this->QueryTemplate = NULL;
    this->RunMode = EEnvQueryRunMode::SingleResult;
    this->bHasFinished = false;
}

