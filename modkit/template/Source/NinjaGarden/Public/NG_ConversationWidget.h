#pragma once
#include "CoreMinimal.h"
#include "ConversationTypes.h"
#include "NG_CommonActivatableWidget.h"
#include "NG_ConversationWidget.generated.h"

UCLASS(Blueprintable, EditInlineNew)
class NINJAGARDEN_API UNG_ConversationWidget : public UNG_CommonActivatableWidget {
    GENERATED_BODY()
public:
    UNG_ConversationWidget();

    UFUNCTION(BlueprintCallable, BlueprintImplementableEvent)
    void OnConversationUpdated(const FClientConversationMessagePayload& Message);
    
    UFUNCTION(BlueprintCallable)
    void OnConversationStatusChanged(bool Started);
    
    UFUNCTION(BlueprintCallable, BlueprintImplementableEvent)
    void OnConversationEnded();
    
};

