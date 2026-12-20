#include "NG_SubtitlesDisplay.h"

UNG_SubtitlesDisplay::UNG_SubtitlesDisplay() {
    this->PreviewText = FText::FromString(TEXT("Subtitles will go here"));
}

bool UNG_SubtitlesDisplay::HasSubtitles() const {
    return false;
}


