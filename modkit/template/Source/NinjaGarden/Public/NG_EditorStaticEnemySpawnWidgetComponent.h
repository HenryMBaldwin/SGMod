#pragma once
#include "CoreMinimal.h"
#include "Components/WidgetComponent.h"
#include "NG_EditorStaticEnemySpawnWidgetComponent.generated.h"

UCLASS(Blueprintable, EditInlineNew, ClassGroup=Custom, meta=(BlueprintSpawnableComponent))
class NINJAGARDEN_API UNG_EditorStaticEnemySpawnWidgetComponent : public UWidgetComponent {
    GENERATED_BODY()
public:
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    int32 PlayerActivationCount;
    
    UNG_EditorStaticEnemySpawnWidgetComponent(const FObjectInitializer& ObjectInitializer);

};

