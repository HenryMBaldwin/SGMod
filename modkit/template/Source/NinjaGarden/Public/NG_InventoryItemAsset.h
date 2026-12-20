#pragma once
#include "CoreMinimal.h"
#include "GameplayTagContainer.h"
#include "NG_BaseItemAsset.h"
#include "NG_InventoryItemAsset.generated.h"

UCLASS(Blueprintable)
class NINJAGARDEN_API UNG_InventoryItemAsset : public UNG_BaseItemAsset {
    GENERATED_BODY()
public:
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    FGameplayTag IdentifierTag;
    
    UNG_InventoryItemAsset();

};

