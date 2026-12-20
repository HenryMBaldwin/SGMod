#pragma once
#include "CoreMinimal.h"
#include "Blueprint/UserWidget.h"
#include "NG_EditorStaticEnemySpawnWidget.generated.h"

UCLASS(Abstract, Blueprintable, EditInlineNew)
class NINJAGARDEN_API UNG_EditorStaticEnemySpawnWidget : public UUserWidget {
    GENERATED_BODY()
public:
    UNG_EditorStaticEnemySpawnWidget();

    UFUNCTION(BlueprintCallable, BlueprintImplementableEvent)
    void SetPlayerActivationCount(int32 NewPlayerActivationCount);
    
};

