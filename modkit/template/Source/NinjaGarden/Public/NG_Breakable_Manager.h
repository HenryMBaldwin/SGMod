#pragma once
#include "CoreMinimal.h"
#include "UObject/NoExportTypes.h"
#include "GameFramework/Actor.h"
#include "Engine/EngineTypes.h"
#include "BreakableContainer.h"
#include "NG_Breakable_Manager.generated.h"

class ANG_Breakable_Manager;
class ANG_PooledFieldSystemActor;
class UObject;

UCLASS(Blueprintable)
class NINJAGARDEN_API ANG_Breakable_Manager : public AActor {
    GENERATED_BODY()
public:
    UPROPERTY(BlueprintReadWrite, EditAnywhere, Replicated, meta=(AllowPrivateAccess=true))
    FBreakableContainer BreakableTracker;
    
private:
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    TArray<ANG_PooledFieldSystemActor*> ColliderPool;
    
public:
    ANG_Breakable_Manager(const FObjectInitializer& ObjectInitializer);

    virtual void GetLifetimeReplicatedProps(TArray<FLifetimeProperty>& OutLifetimeProps) const override;

    UFUNCTION(BlueprintCallable)
    void TriggerOnceAtLocation(const FVector& Location, float Radius);
    
    UFUNCTION(BlueprintCallable)
    void ReturnCollider(ANG_PooledFieldSystemActor* Collider);
    
private:
    UFUNCTION(BlueprintCallable)
    void OnColliderOwnerDestroyed(AActor* ColliderOwner, TEnumAsByte<EEndPlayReason::Type> EndPlayReason);
    
public:
    UFUNCTION(BlueprintCallable)
    ANG_PooledFieldSystemActor* GetCollider(AActor* ColliderOwner, float ColliderRadius);
    
    UFUNCTION(BlueprintCallable, BlueprintPure, meta=(WorldContext="WorldContextObject"))
    static ANG_Breakable_Manager* GetBreakableManager(const UObject* WorldContextObject);
    
    UFUNCTION(BlueprintCallable)
    void EmptyTracker();
    
};

