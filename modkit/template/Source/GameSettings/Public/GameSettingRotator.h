#pragma once
#include "CoreMinimal.h"
#include "CommonRotator.h"
#include "GameSettingRotator.generated.h"

UCLASS(Abstract, Blueprintable, EditInlineNew)
class GAMESETTINGS_API UGameSettingRotator : public UCommonRotator {
    GENERATED_BODY()
public:
    UGameSettingRotator();

protected:
    UFUNCTION(BlueprintCallable, BlueprintImplementableEvent)
    void BP_OnDefaultOptionSpecified(int32 DefaultOptionIndex);
    
};

