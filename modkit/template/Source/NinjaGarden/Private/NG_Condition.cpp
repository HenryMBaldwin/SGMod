#include "NG_Condition.h"
#include "Engine/NetDriver.h"
#include "UObject/Object.h"

UNG_Condition::UNG_Condition() {
    this->IsEnabled = true;
}

void UNG_Condition::Tick_Implementation(float DeltaTime) {
}

void UNG_Condition::SetFulfilled(bool bFulfilled) {
}

bool UNG_Condition::RequiresTick_Implementation() const {
    return false;
}

bool UNG_Condition::IsFulfilled() const {
    return false;
}

void UNG_Condition::Initialize_Implementation(AActor* OptionalActor, UObject* OptionalObject) {
}


