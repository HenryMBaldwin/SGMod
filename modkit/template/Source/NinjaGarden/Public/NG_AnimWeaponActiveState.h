#pragma once
#include "CoreMinimal.h"
#include "Animation/AnimNotifies/AnimNotifyState.h"
#include "NG_AnimWeaponActiveState.generated.h"

UCLASS(Blueprintable, CollapseCategories, EditInlineNew, HideDropdown)
class NINJAGARDEN_API UNG_AnimWeaponActiveState : public UAnimNotifyState {
    GENERATED_BODY()
public:
    UNG_AnimWeaponActiveState();

};

