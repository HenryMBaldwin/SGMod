#pragma once
#include "CoreMinimal.h"
#include "UObject/PrimaryAssetId.h"
#include "GameplayTagContainer.h"
#include "NG_PlayerBloodPouch.h"
#include "NG_SaveFormat_Base.h"
#include "NG_SaveFormat_3.generated.h"

UCLASS(Blueprintable)
class NINJAGARDEN_API UNG_SaveFormat_3 : public UNG_SaveFormat_Base {
    GENERATED_BODY()
public:
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    TMap<FGameplayTag, int32> TagMap;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    FNG_PlayerBloodPouch DroppedBloodPouch;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    FPrimaryAssetId Class;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    FPrimaryAssetId Weapon;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    FPrimaryAssetId Mushroom;
    
    UNG_SaveFormat_3();

};

