#include "NG_AwarenessSubsystem.h"
#include "NG_AwarenessAsset.h"
#include "UObject/Object.h"

UNG_AwarenessSubsystem::UNG_AwarenessSubsystem() {
    this->Awareness_ExtraCurse = NULL;
}

bool UNG_AwarenessSubsystem::AwarenessIsActive(const UObject* WorldContextObject, UNG_AwarenessAsset* Awareness) {
    return false;
}


