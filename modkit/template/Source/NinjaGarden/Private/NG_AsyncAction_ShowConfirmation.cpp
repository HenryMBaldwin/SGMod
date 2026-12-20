#include "NG_AsyncAction_ShowConfirmation.h"
#include "UObject/Object.h"

UNG_AsyncAction_ShowConfirmation::UNG_AsyncAction_ShowConfirmation() {
    this->WorldContextObject = NULL;
    this->TargetLocalPlayer = NULL;
    this->Descriptor = NULL;
}

UNG_AsyncAction_ShowConfirmation* UNG_AsyncAction_ShowConfirmation::ShowConfirmationConfirmCancel(UObject* InWorldContextObject, FText Title, FText Message) {
    return NULL;
}


