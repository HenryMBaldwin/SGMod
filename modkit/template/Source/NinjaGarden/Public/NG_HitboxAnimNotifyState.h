#pragma once
#include "CoreMinimal.h"
#include "Animation/AnimNotifies/AnimNotifyState.h"
#include "CapsuleData.h"
#include "NG_HitboxAnimNotifyState.generated.h"

class UMeshComponent;
class UNG_HitboxComponent;

UCLASS(Blueprintable, CollapseCategories, EditInlineNew, HideDropdown)
class NINJAGARDEN_API UNG_HitboxAnimNotifyState : public UAnimNotifyState {
    GENERATED_BODY()
public:
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    bool DrawDebug;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    TArray<FCapsuleData> Capsules;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    float OverlapCooldown;
    
    UNG_HitboxAnimNotifyState();

    UFUNCTION(BlueprintCallable, BlueprintPure=false)
    static void RemoveAllCollidersWithTag(const UMeshComponent* MeshComp, const FName Tag);
    
    UFUNCTION(BlueprintCallable, BlueprintPure=false)
    void GetSpawnedColliders(const UMeshComponent* MeshComp, TArray<UNG_HitboxComponent*>& MeshComps) const;
    
    UFUNCTION(BlueprintCallable, BlueprintPure=false)
    static void GetCollidersWithTag(const UMeshComponent* MeshComp, FName Tag, TArray<UNG_HitboxComponent*>& MeshComps);
    
};

