#pragma once
#include "CoreMinimal.h"
#include "GameFramework/Actor.h"
#include "NG_LootItem.generated.h"

class UNG_ItemAsset;

UCLASS(Blueprintable)
class NINJAGARDEN_API ANG_LootItem : public AActor {
    GENERATED_BODY()
public:
    UPROPERTY(BlueprintReadWrite, EditAnywhere, Replicated, meta=(AllowPrivateAccess=true))
    UNG_ItemAsset* ItemAsset;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, Replicated, meta=(AllowPrivateAccess=true))
    int32 ItemLevel;
    
    ANG_LootItem(const FObjectInitializer& ObjectInitializer);

    virtual void GetLifetimeReplicatedProps(TArray<FLifetimeProperty>& OutLifetimeProps) const override;

};

