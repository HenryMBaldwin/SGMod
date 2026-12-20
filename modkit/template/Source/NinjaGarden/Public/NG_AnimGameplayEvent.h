#pragma once
#include "CoreMinimal.h"
#include "Animation/AnimNotifies/AnimNotify.h"
#include "NG_AnimGameplayEvent.generated.h"

UCLASS(Blueprintable, CollapseCategories, EditInlineNew, HideDropdown)
class NINJAGARDEN_API UNG_AnimGameplayEvent : public UAnimNotify {
    GENERATED_BODY()
public:
    UNG_AnimGameplayEvent();

};

