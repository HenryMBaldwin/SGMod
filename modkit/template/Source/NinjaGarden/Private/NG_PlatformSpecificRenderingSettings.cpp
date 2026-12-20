#include "NG_PlatformSpecificRenderingSettings.h"

UNG_PlatformSpecificRenderingSettings::UNG_PlatformSpecificRenderingSettings() {
    this->FramePacingMode = ENG_FramePacingMode::DesktopStyle;
    this->bSupportsGranularVideoQualitySettings = true;
}


