#pragma once
#include "CoreMinimal.h"
#include "UObject/NoExportTypes.h"
#include "Kismet/BlueprintFunctionLibrary.h"
#include "GameplayTagContainer.h"
#include "GameplayTagContainer.h"
#include "Templates/SubclassOf.h"
#include "NG_UIBlueprintLibrary.generated.h"

class APlayerController;
class UCommonActivatableWidget;
class ULocalPlayer;
class UNG_CommonActivatableWidget;
class UObject;
class URichTextBlock;

UCLASS(Blueprintable)
class NINJAGARDEN_API UNG_UIBlueprintLibrary : public UBlueprintFunctionLibrary {
    GENERATED_BODY()
public:
    UNG_UIBlueprintLibrary();

    UFUNCTION(BlueprintCallable, BlueprintCosmetic)
    static FName SuspendInputForPlayer(APlayerController* PlayerController, FName SuspendReason);
    
    UFUNCTION(BlueprintCallable, BlueprintCosmetic)
    static void ResumeInputForPlayer(APlayerController* PlayerController, FName SuspendToken);
    
    UFUNCTION(BlueprintCallable, BlueprintCosmetic)
    static UCommonActivatableWidget* PushUniqueContentToLayer_ForPlayer(const ULocalPlayer* LocalPlayer, FGameplayTag LayerName, TSubclassOf<UCommonActivatableWidget> WidgetClass);
    
    UFUNCTION(BlueprintCallable, BlueprintCosmetic)
    static void PushStreamedContentToLayerWithTags_ForPlayer(const ULocalPlayer* LocalPlayer, FGameplayTag LayerName, TSoftClassPtr<UNG_CommonActivatableWidget> WidgetClass, FGameplayTagContainer InitWithTags);
    
    UFUNCTION(BlueprintCallable, BlueprintCosmetic)
    static void PushStreamedContentToLayer_ForPlayer(const ULocalPlayer* LocalPlayer, FGameplayTag LayerName, TSoftClassPtr<UCommonActivatableWidget> WidgetClass);
    
    UFUNCTION(BlueprintCallable, BlueprintCosmetic)
    static UCommonActivatableWidget* PushContentToLayer_ForPlayer(const ULocalPlayer* LocalPlayer, FGameplayTag LayerName, TSubclassOf<UCommonActivatableWidget> WidgetClass);
    
    UFUNCTION(BlueprintCallable, BlueprintPure)
    static FString GetProjectVersion();
    
    UFUNCTION(BlueprintCallable, BlueprintCosmetic)
    static int32 GetNumWidgetsInLayer(const APlayerController* PlayerController, FGameplayTag LayerName);
    
    UFUNCTION(BlueprintCallable, BlueprintCosmetic, meta=(WorldContext="InWorldContextObject"))
    static TArray<FVector2D> GetHighlightedMathExpressionsViewportPositions(UObject* InWorldContextObject, URichTextBlock* RichTextBlock);
    
    UFUNCTION(BlueprintCallable, BlueprintCosmetic)
    static UCommonActivatableWidget* GetFirstWidgetOfClassInLayer(APlayerController* PlayerController, FGameplayTag LayerName, TSubclassOf<UCommonActivatableWidget> WidgetClass);
    
    UFUNCTION(BlueprintCallable, BlueprintCosmetic)
    static void ClearLayer(APlayerController* PlayerController, FGameplayTag LayerName);
    
};

