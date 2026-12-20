#pragma once
#include "CoreMinimal.h"
#include "ConversationTypes.h"
#include "ConversationContext.h"
#include "Kismet/BlueprintFunctionLibrary.h"
#include "NG_ConversationBlueprintFunctionLibrary.generated.h"

UCLASS(Blueprintable)
class NINJAGARDEN_API UNG_ConversationBlueprintFunctionLibrary : public UBlueprintFunctionLibrary {
    GENERATED_BODY()
public:
    UNG_ConversationBlueprintFunctionLibrary();

private:
    UFUNCTION(BlueprintCallable)
    static TArray<FConversationChoiceReference> GetConversationChoices(FConversationContext Context);
    
};

