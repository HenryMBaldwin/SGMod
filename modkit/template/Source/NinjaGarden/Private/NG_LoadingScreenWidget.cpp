#include "NG_LoadingScreenWidget.h"
#include "Blueprint/UserWidget.h"

UNG_LoadingScreenWidget::UNG_LoadingScreenWidget() : UUserWidget(FObjectInitializer::Get()) {
    this->CompilingShadersText = NULL;
    this->NumShadersText = NULL;
    this->TotalNumShaders = -1;
    this->NormalizedShaderProgress = 1.00f;
}




