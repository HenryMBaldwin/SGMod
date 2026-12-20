#include "NG_StateTreeComponent.h"

UNG_StateTreeComponent::UNG_StateTreeComponent(const FObjectInitializer& ObjectInitializer) : Super(ObjectInitializer) {
    this->bStartLogicAutomatically = false;
}

EStateTreeRunStatus UNG_StateTreeComponent::SetStateTreeRef(FStateTreeReference NewStateTree, bool bStartAutomatically) {
    return EStateTreeRunStatus::Running;
}


