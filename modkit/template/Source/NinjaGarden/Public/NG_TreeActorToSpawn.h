#pragma once
#include "CoreMinimal.h"
#include "UObject/NoExportTypes.h"
#include "Templates/SubclassOf.h"
#include "NG_TreeActorToSpawn.generated.h"

class ANG_TreeWeaponActor;

USTRUCT(BlueprintType)
struct NINJAGARDEN_API FNG_TreeActorToSpawn {
    GENERATED_BODY()
public:
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    TSubclassOf<ANG_TreeWeaponActor> ActorToSpawn;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    FName AttachSocket;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    FTransform AttachTransform;
    
    NINJAGARDEN_API FNG_TreeActorToSpawn();
};

