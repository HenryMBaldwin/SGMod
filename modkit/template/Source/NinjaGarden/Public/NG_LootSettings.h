#pragma once
#include "CoreMinimal.h"
#include "Engine/DeveloperSettingsBackedByCVars.h"
#include "EItemRarity.h"
#include "NG_LootSettings.generated.h"

UCLASS(Blueprintable, DefaultConfig, Config=Game)
class NINJAGARDEN_API UNG_LootSettings : public UDeveloperSettingsBackedByCVars {
    GENERATED_BODY()
public:
    UPROPERTY(BlueprintReadWrite, Config, EditAnywhere, meta=(AllowPrivateAccess=true))
    float Common;
    
    UPROPERTY(BlueprintReadWrite, Config, EditAnywhere, meta=(AllowPrivateAccess=true))
    float Rare;
    
    UPROPERTY(BlueprintReadWrite, Config, EditAnywhere, meta=(AllowPrivateAccess=true))
    float Legendary;
    
    UNG_LootSettings();

    UFUNCTION(BlueprintCallable)
    static TEnumAsByte<EItemRarity> GetRandomRarityOfSubset(const TSet<TEnumAsByte<EItemRarity>>& Rarities);
    
    UFUNCTION(BlueprintCallable)
    static TEnumAsByte<EItemRarity> GetRandomRarity();
    
};

