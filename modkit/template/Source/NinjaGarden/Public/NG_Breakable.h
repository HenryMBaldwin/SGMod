#pragma once
#include "CoreMinimal.h"
#include "Physics/Experimental/ChaosEventType.h"
#include "GeometryCollection/GeometryCollectionActor.h"
#include "NG_Breakable.generated.h"

class UStaticMeshComponent;

UCLASS(Blueprintable)
class NINJAGARDEN_API ANG_Breakable : public AGeometryCollectionActor {
    GENERATED_BODY()
public:
    UPROPERTY(BlueprintReadWrite, EditAnywhere, Instanced, meta=(AllowPrivateAccess=true))
    UStaticMeshComponent* StaticMesh;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    float MaxLifeSpanAfterBreak;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    bool CanDissolve;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    float Dissolve_TimeOffset;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    float Dissolve_FadeOutTime;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    float MeshShrinkDuration;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    float MeshShrinkDurationLeft;
    
    ANG_Breakable(const FObjectInitializer& ObjectInitializer);

    UFUNCTION(BlueprintCallable, BlueprintImplementableEvent)
    void OnBreakEvent(bool WasBroken);
    
    UFUNCTION(BlueprintCallable, BlueprintImplementableEvent)
    void K2_OnBreak();
    
    UFUNCTION(BlueprintCallable)
    void HandleOnBreakEvent(const FChaosBreakEvent& BreakEvent);
    
};

