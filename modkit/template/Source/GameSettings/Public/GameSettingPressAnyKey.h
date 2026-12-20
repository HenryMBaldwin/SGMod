#pragma once
#include "CoreMinimal.h"
#include "CommonActivatableWidget.h"
#include "GameSettingPressAnyKey.generated.h"

UCLASS(Abstract, Blueprintable, EditInlineNew)
class GAMESETTINGS_API UGameSettingPressAnyKey : public UCommonActivatableWidget {
    GENERATED_BODY()
public:
    UGameSettingPressAnyKey();

};

