#pragma once
#include "CoreMinimal.h"
#include "PlayerMappableKeySettings.h"
#include "ENG_InputCategory.h"
#include "ENG_InputDisplayName.h"
#include "NG_PlayerMappableKeyProfile.generated.h"

UCLASS(Blueprintable, EditInlineNew)
class NINJAGARDEN_API UNG_PlayerMappableKeyProfile : public UPlayerMappableKeySettings {
    GENERATED_BODY()
public:
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    ENG_InputDisplayName InputDisplayName;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    ENG_InputCategory InputCategory;
    
    UNG_PlayerMappableKeyProfile();

};

