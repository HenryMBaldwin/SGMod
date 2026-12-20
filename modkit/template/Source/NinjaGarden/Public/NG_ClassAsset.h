#pragma once
#include "CoreMinimal.h"
#include "AttributeSet.h"
#include "NG_ItemAsset.h"
#include "NG_PlayerStats.h"
#include "NG_ClassAsset.generated.h"

UCLASS(Blueprintable)
class NINJAGARDEN_API UNG_ClassAsset : public UNG_ItemAsset {
    GENERATED_BODY()
public:
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    UNG_ItemAsset* UtilityItem;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    FText PassiveText;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    int32 Strength;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    int32 Faith;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    int32 Intelligence;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    int32 Resilience;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    int32 Stamina;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    int32 Swiftness;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    int32 Finesse;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    int32 Luck;
    
    UNG_ClassAsset();

    UFUNCTION(BlueprintCallable, BlueprintPure)
    FNG_PlayerStats GetClassStats() const;
    
    UFUNCTION(BlueprintCallable, BlueprintPure)
    int32 GetAttributeValue(const FGameplayAttribute& Attribute) const;
    
};

