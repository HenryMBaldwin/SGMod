#pragma once
#include "CoreMinimal.h"
#include "Components/PanelWidget.h"
#include "GameResponsivePanel.generated.h"

class UGameResponsivePanelSlot;
class UWidget;

UCLASS(Blueprintable)
class GAMESETTINGS_API UGameResponsivePanel : public UPanelWidget {
    GENERATED_BODY()
public:
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    bool bCanStackVertically;
    
    UGameResponsivePanel();

    UFUNCTION(BlueprintCallable)
    UGameResponsivePanelSlot* AddChildToGameResponsivePanel(UWidget* Content);
    
};

