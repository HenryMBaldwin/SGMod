#pragma once
#include "CoreMinimal.h"
#include "Kismet/BlueprintFunctionLibrary.h"
#include "ENG_PlayerColor.h"
#include "NG_DLCFunctionLibrary.generated.h"

UCLASS(Blueprintable)
class NINJAGARDEN_API UNG_DLCFunctionLibrary : public UBlueprintFunctionLibrary {
    GENERATED_BODY()
public:
    UNG_DLCFunctionLibrary();

    UFUNCTION(BlueprintCallable)
    static bool IsPlayerColorAllowedLocally(ENG_PlayerColor Color);
    
    UFUNCTION(BlueprintCallable)
    static bool IsDLCColor(ENG_PlayerColor Color);
    
    UFUNCTION(BlueprintCallable)
    static bool HasDay1SupporterPack();
    
};

