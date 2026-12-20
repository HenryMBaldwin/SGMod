#pragma once
#include "CoreMinimal.h"
#include "UObject/NoExportTypes.h"
#include "UObject/NoExportTypes.h"
#include "Kismet/BlueprintFunctionLibrary.h"
#include "ENG_CardinalDirection.h"
#include "ENG_NumericCompare.h"
#include "NG_MovementSpeedOverrides.h"
#include "NG_MathBlueprintLibrary.generated.h"

class AActor;
class UCurveTable;

UCLASS(Blueprintable)
class NINJAGARDEN_API UNG_MathBlueprintLibrary : public UBlueprintFunctionLibrary {
    GENERATED_BODY()
public:
    UNG_MathBlueprintLibrary();

private:
    UFUNCTION(BlueprintCallable, BlueprintPure)
    static void SumOfFloatArray(const TArray<float>& FloatArray, float& Sum, int32 EntriesToSum);
    
    UFUNCTION(BlueprintCallable, BlueprintPure)
    static void GetWeightedRandomIndex(const TArray<float>& FloatArray, int32& Index);
    
    UFUNCTION(BlueprintCallable, BlueprintPure)
    static void GetWeightedIndexOfFloatArray(const TArray<float>& FloatArray, int32& Index, const float Value);
    
    UFUNCTION(BlueprintCallable)
    static FNG_MovementSpeedOverrides GetRandomIndexOfMovementSpeedOverride(const TArray<FNG_MovementSpeedOverrides>& Structs, int32& Index);
    
    UFUNCTION(BlueprintCallable, BlueprintPure)
    static ENG_CardinalDirection Get2DCardinalDirection(FRotator BaseRotation, FVector Direction);
    
    UFUNCTION(BlueprintCallable)
    static FText FormatMathText(const FText& Text, AActor* Player, int32 Level, UCurveTable* CurveTable);
    
    UFUNCTION(BlueprintCallable, BlueprintPure)
    static bool CompareInt(int32 A, int32 B, ENG_NumericCompare Operator);
    
};

