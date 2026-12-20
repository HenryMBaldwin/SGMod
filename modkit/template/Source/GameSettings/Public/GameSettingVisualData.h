#pragma once
#include "CoreMinimal.h"
#include "Engine/DataAsset.h"
#include "GameSettingClassExtensions.h"
#include "GameSettingNameExtensions.h"
#include "Templates/SubclassOf.h"
#include "GameSettingVisualData.generated.h"

class UGameSetting;
class UGameSettingListEntryBase;

UCLASS(Blueprintable)
class GAMESETTINGS_API UGameSettingVisualData : public UDataAsset {
    GENERATED_BODY()
public:
protected:
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    TMap<TSubclassOf<UGameSetting>, TSubclassOf<UGameSettingListEntryBase>> EntryWidgetForClass;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    TMap<FName, TSubclassOf<UGameSettingListEntryBase>> EntryWidgetForName;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    TMap<TSubclassOf<UGameSetting>, FGameSettingClassExtensions> ExtensionsForClasses;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    TMap<FName, FGameSettingNameExtensions> ExtensionsForName;
    
public:
    UGameSettingVisualData();

};

