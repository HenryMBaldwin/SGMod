#pragma once
#include "CoreMinimal.h"
#include "UObject/Interface.h"
#include "GameplayTagContainer.h"
#include "GameSettingActionInterface.generated.h"

class UGameSetting;

UINTERFACE(Blueprintable)
class GAMESETTINGS_API UGameSettingActionInterface : public UInterface {
    GENERATED_BODY()
};

class GAMESETTINGS_API IGameSettingActionInterface : public IInterface {
    GENERATED_BODY()
public:
    UFUNCTION(BlueprintCallable, BlueprintNativeEvent)
    bool ExecuteActionForSetting(FGameplayTag ActionTag, UGameSetting* InSetting);
    
};

