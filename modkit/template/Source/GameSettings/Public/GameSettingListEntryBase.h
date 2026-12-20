#pragma once
#include "CoreMinimal.h"
#include "CommonUserWidget.h"
#include "Blueprint/IUserObjectListEntry.h"
#include "GameSettingListEntryBase.generated.h"

class UGameSetting;
class UUserWidget;
class UWidget;

UCLASS(Abstract, Blueprintable, EditInlineNew)
class GAMESETTINGS_API UGameSettingListEntryBase : public UCommonUserWidget, public IUserObjectListEntry {
    GENERATED_BODY()
public:
protected:
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    UGameSetting* Setting;
    
private:
    UPROPERTY(BlueprintReadWrite, EditAnywhere, Instanced, meta=(AllowPrivateAccess=true))
    UUserWidget* Background;
    
public:
    UGameSettingListEntryBase();

protected:
    UFUNCTION(BlueprintCallable, BlueprintImplementableEvent)
    UWidget* GetPrimaryGamepadFocusWidget();
    

    // Fix for true pure virtual functions not being implemented
};

