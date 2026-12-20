#pragma once
#include "CoreMinimal.h"
#include "NG_RootViewportLayoutInfo.generated.h"

class ULocalPlayer;
class UNG_PrimaryUILayout;

USTRUCT(BlueprintType)
struct NINJAGARDEN_API FNG_RootViewportLayoutInfo {
    GENERATED_BODY()
public:
    UPROPERTY(BlueprintReadWrite, EditAnywhere, Transient, meta=(AllowPrivateAccess=true))
    ULocalPlayer* LocalPlayer;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, Instanced, Transient, meta=(AllowPrivateAccess=true))
    UNG_PrimaryUILayout* RootLayout;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, Transient, meta=(AllowPrivateAccess=true))
    bool bAddedToViewport;
    
    NINJAGARDEN_API FNG_RootViewportLayoutInfo();
};

