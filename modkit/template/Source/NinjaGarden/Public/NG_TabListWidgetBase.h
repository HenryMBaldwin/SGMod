#pragma once
#include "CoreMinimal.h"
#include "CommonTabListWidgetBase.h"
#include "NG_TabDescriptor.h"
#include "NG_TabListWidgetBase.generated.h"

UCLASS(Abstract, Blueprintable, EditInlineNew)
class NINJAGARDEN_API UNG_TabListWidgetBase : public UCommonTabListWidgetBase {
    GENERATED_BODY()
public:
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    TMap<FName, FNG_TabDescriptor> PendingTabLabelInfoMap;
    
    UNG_TabListWidgetBase();

    UFUNCTION(BlueprintCallable)
    bool RegisterDynamicTab(const FNG_TabDescriptor& TabDescriptor);
    
    UFUNCTION(BlueprintCallable)
    void PreviousTab(bool SuppressClickFeedback);
    
    UFUNCTION(BlueprintCallable)
    void NextTab(bool SuppressClickFeedback);
    
};

