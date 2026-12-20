#include "NG_UIBlueprintLibrary.h"
#include "Templates/SubclassOf.h"
#include "GameFramework/PlayerController.h"
#include "CommonActivatableWidget.h"
#include "Engine/LocalPlayer.h"
#include "NG_CommonActivatableWidget.h"
#include "UObject/Object.h"
#include "Components/RichTextBlock.h"

UNG_UIBlueprintLibrary::UNG_UIBlueprintLibrary() {
}

FName UNG_UIBlueprintLibrary::SuspendInputForPlayer(APlayerController* PlayerController, FName SuspendReason) {
    return NAME_None;
}

void UNG_UIBlueprintLibrary::ResumeInputForPlayer(APlayerController* PlayerController, FName SuspendToken) {
}

UCommonActivatableWidget* UNG_UIBlueprintLibrary::PushUniqueContentToLayer_ForPlayer(const ULocalPlayer* LocalPlayer, FGameplayTag LayerName, TSubclassOf<UCommonActivatableWidget> WidgetClass) {
    return NULL;
}

void UNG_UIBlueprintLibrary::PushStreamedContentToLayerWithTags_ForPlayer(const ULocalPlayer* LocalPlayer, FGameplayTag LayerName, TSoftClassPtr<UNG_CommonActivatableWidget> WidgetClass, FGameplayTagContainer InitWithTags) {
}

void UNG_UIBlueprintLibrary::PushStreamedContentToLayer_ForPlayer(const ULocalPlayer* LocalPlayer, FGameplayTag LayerName, TSoftClassPtr<UCommonActivatableWidget> WidgetClass) {
}

UCommonActivatableWidget* UNG_UIBlueprintLibrary::PushContentToLayer_ForPlayer(const ULocalPlayer* LocalPlayer, FGameplayTag LayerName, TSubclassOf<UCommonActivatableWidget> WidgetClass) {
    return NULL;
}

FString UNG_UIBlueprintLibrary::GetProjectVersion() {
    return TEXT("");
}

int32 UNG_UIBlueprintLibrary::GetNumWidgetsInLayer(const APlayerController* PlayerController, FGameplayTag LayerName) {
    return 0;
}

TArray<FVector2D> UNG_UIBlueprintLibrary::GetHighlightedMathExpressionsViewportPositions(UObject* InWorldContextObject, URichTextBlock* RichTextBlock) {
    return TArray<FVector2D>();
}

UCommonActivatableWidget* UNG_UIBlueprintLibrary::GetFirstWidgetOfClassInLayer(APlayerController* PlayerController, FGameplayTag LayerName, TSubclassOf<UCommonActivatableWidget> WidgetClass) {
    return NULL;
}

void UNG_UIBlueprintLibrary::ClearLayer(APlayerController* PlayerController, FGameplayTag LayerName) {
}


