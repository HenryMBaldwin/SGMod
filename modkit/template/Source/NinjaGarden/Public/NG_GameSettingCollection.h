#pragma once
#include "CoreMinimal.h"
#include "GameSettingCollection.h"
#include "NG_GameSettingCollection.generated.h"

UCLASS(Blueprintable)
class NINJAGARDEN_API UNG_GameSettingCollection : public UGameSettingCollection {
    GENERATED_BODY()
public:
    UNG_GameSettingCollection();

    UFUNCTION(BlueprintCallable)
    void ResetToDefaults();
    
};

