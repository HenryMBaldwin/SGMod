#pragma once
#include "CoreMinimal.h"
#include "Components/ListView.h"
#include "GameSettingListView.generated.h"

class UGameSettingVisualData;

UCLASS(Blueprintable)
class GAMESETTINGS_API UGameSettingListView : public UListView {
    GENERATED_BODY()
public:
protected:
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    UGameSettingVisualData* VisualData;
    
public:
    UGameSettingListView();

};

