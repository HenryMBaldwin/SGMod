#include "NG_PostProcessEffect.h"

FNG_PostProcessEffect::FNG_PostProcessEffect() {
    this->Duration = 0.00f;
    this->AlphaFunc = EAlphaBlendOption::Linear;
    this->AlphaCurve = NULL;
    this->Blur = 0.00f;
    this->Bloom = 0.00f;
    this->Chromatic_Intensity = 0.00f;
    this->Chromatic_StartOffset = 0.00f;
}

