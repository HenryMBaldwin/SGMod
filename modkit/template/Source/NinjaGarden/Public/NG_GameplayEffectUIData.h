#pragma once
#include "CoreMinimal.h"
#include "GameplayEffectUIData.h"
#include "NG_GameplayEffectUIData.generated.h"

class UTexture2D;

UCLASS(Blueprintable, CollapseCategories, EditInlineNew)
class NINJAGARDEN_API UNG_GameplayEffectUIData : public UGameplayEffectUIData {
    GENERATED_BODY()
public:
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    FText Description;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    TSoftObjectPtr<UTexture2D> SoftIconPtr;
    
    UNG_GameplayEffectUIData();

};

