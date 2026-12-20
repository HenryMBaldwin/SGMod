#pragma once
#include "CoreMinimal.h"
#include "Templates/SubclassOf.h"
#include "NG_TabDescriptor.generated.h"

class UCommonButtonBase;
class UWidget;

USTRUCT(BlueprintType)
struct NINJAGARDEN_API FNG_TabDescriptor {
    GENERATED_BODY()
public:
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    FName TabId;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    FText TabText;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    bool bHidden;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    TSubclassOf<UCommonButtonBase> TabButtonType;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, Instanced, Transient, meta=(AllowPrivateAccess=true))
    UWidget* CreatedTabContentWidget;
    
    NINJAGARDEN_API FNG_TabDescriptor();
};

