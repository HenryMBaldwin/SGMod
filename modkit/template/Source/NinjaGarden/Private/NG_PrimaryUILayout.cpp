#include "NG_PrimaryUILayout.h"
#include "CommonActivatableWidget.h"
#include "Widgets/CommonActivatableWidgetContainer.h"

UNG_PrimaryUILayout::UNG_PrimaryUILayout() {
    this->HUD = NULL;
}

void UNG_PrimaryUILayout::RemoveAllWidgetsFromLayer(FGameplayTag LayerName) {
}

void UNG_PrimaryUILayout::RegisterLayer(FGameplayTag LayerTag, UCommonActivatableWidgetContainerBase* LayerWidget) {
}

void UNG_PrimaryUILayout::FindAndRemoveWidgetFromLayer(UCommonActivatableWidget* ActivatableWidget) {
}


