#pragma once
#include "CoreMinimal.h"
#include "CommonTileView.h"
#include "NG_TileView.generated.h"

UCLASS(Blueprintable)
class NINJAGARDEN_API UNG_TileView : public UCommonTileView {
    GENERATED_BODY()
public:
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    bool SelectOnNavigation;
    
    UNG_TileView(const FObjectInitializer& ObjectInitializer);

};

