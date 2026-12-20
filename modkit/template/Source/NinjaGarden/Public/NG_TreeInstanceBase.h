#pragma once
#include "CoreMinimal.h"
#include "UObject/Object.h"
#include "NG_TreeActorToSpawn.h"
#include "Templates/SubclassOf.h"
#include "NG_TreeInstanceBase.generated.h"

class ANG_Player_Character;
class ANG_TreeWeaponActor;
class APawn;
class UAnimInstance;
class UAnimMontage;
class UNG_ItemAsset;
class UNG_TreeItemAsset;

UCLASS(Blueprintable)
class NINJAGARDEN_API UNG_TreeInstanceBase : public UObject {
    GENERATED_BODY()
public:
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    TArray<ANG_TreeWeaponActor*> SpawnedWeapons;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    UNG_ItemAsset* Item;
    
private:
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    ANG_Player_Character* OwningPlayer;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    TArray<FNG_TreeActorToSpawn> ActorsToSpawn;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    UAnimMontage* TreeEquipMontage;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    UAnimMontage* TreeUnequipMontage;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    UAnimMontage* HeavyLandingMontage;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    TSubclassOf<UAnimInstance> TreeEquippedAnimLayer;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    TSubclassOf<UAnimInstance> DefaultAnimLayer;
    
public:
    UNG_TreeInstanceBase();

protected:
    UFUNCTION(BlueprintCallable, BlueprintImplementableEvent)
    void K2_OnUnequipped();
    
    UFUNCTION(BlueprintCallable, BlueprintImplementableEvent)
    void K2_OnEquipped(ANG_Player_Character* ByCharacter, const UNG_TreeItemAsset* ItemAsset);
    
public:
    UFUNCTION(BlueprintCallable, BlueprintPure)
    APawn* GetTypedPawn(TSubclassOf<APawn> PawnType) const;
    
    UFUNCTION(BlueprintCallable, BlueprintPure)
    APawn* GetPawn() const;
    
};

