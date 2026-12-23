#pragma once

#include "Kismet/BlueprintFunctionLibrary.h"
#include "SGModKitLibrary.generated.h"

class UPhysicsAsset;
class UWidget;
class UWidgetBlueprint;
class USkeletalMesh;

USTRUCT(BlueprintType)
struct FSGModKitPhysicsSettings
{
	GENERATED_BODY()

	/** Bones whose bodies follow the mesh instead of simulating. */
	UPROPERTY(EditAnywhere, BlueprintReadWrite, Category = "SGMod Kit")
	TArray<FName> KinematicBones;

	UPROPERTY(EditAnywhere, BlueprintReadWrite, Category = "SGMod Kit")
	float SwingLimitDegrees = 30.f;

	UPROPERTY(EditAnywhere, BlueprintReadWrite, Category = "SGMod Kit")
	float TwistLimitDegrees = 5.f;

	UPROPERTY(EditAnywhere, BlueprintReadWrite, Category = "SGMod Kit")
	float LinearDamping = 0.1f;

	UPROPERTY(EditAnywhere, BlueprintReadWrite, Category = "SGMod Kit")
	float AngularDamping = 0.5f;

	/** Acceleration-mode spring pulling each joint back to its reference pose; 0 turns the drive off. */
	UPROPERTY(EditAnywhere, BlueprintReadWrite, Category = "SGMod Kit")
	float DriveStiffness = 0.f;

	UPROPERTY(EditAnywhere, BlueprintReadWrite, Category = "SGMod Kit")
	float DriveDamping = 0.f;

	/** Bone whose body becomes a collision sphere that every other body collides with; None for no sphere. */
	UPROPERTY(EditAnywhere, BlueprintReadWrite, Category = "SGMod Kit")
	FName CollisionBone;

	/** Sphere centre in the mesh's component space, in cm. */
	UPROPERTY(EditAnywhere, BlueprintReadWrite, Category = "SGMod Kit")
	FVector CollisionCenter = FVector::ZeroVector;

	UPROPERTY(EditAnywhere, BlueprintReadWrite, Category = "SGMod Kit")
	float CollisionRadius = 0.f;
};

UCLASS()
class USGModKitLibrary : public UBlueprintFunctionLibrary
{
	GENERATED_BODY()

public:
	/** Builds a physics asset with a capsule on every bone and limited constraints between them, and assigns it to the mesh. */
	UFUNCTION(BlueprintCallable, Category = "SGMod Kit")
	static UPhysicsAsset* CreatePhysicsAsset(USkeletalMesh* Mesh, const FString& AssetPath, const FSGModKitPhysicsSettings& Settings);

	/** A class's own properties in the order the game stores them, then its functions, for checking a stand-in against the game's types. */
	UFUNCTION(BlueprintCallable, Category = "SGMod Kit")
	static FString DescribeClass(UClass* Class);

	/**
	 * Makes the stand-in for one of the game's Blueprints, such as "BP_TreeWeaponActorBase", at the game's path, with the game's parent, components and variables.
	 * Returns an empty string, or why it could not.
	 */
	UFUNCTION(BlueprintCallable, Category = "SGMod Kit")
	static FString MakeStandIn(const FString& Blueprint);

	/**
	 * Adds a widget to a widget Blueprint's tree, as a variable, and returns it for its properties to be set.
	 * Parent names a panel already in the tree. With no parent the widget becomes the root.
	 */
	UFUNCTION(BlueprintCallable, Category = "SGMod Kit")
	static UWidget* AddWidget(UWidgetBlueprint* Blueprint, TSubclassOf<UWidget> Class, FName Name, FName Parent);

	/** Adds an event node for one of the parent class's Blueprint events, such as OnLevelStarted, so the Blueprint has that function. */
	UFUNCTION(BlueprintCallable, Category = "SGMod Kit")
	static bool AddEvent(UBlueprint* Blueprint, FName Event);

	/**
	 * Makes a screen give focus to Target when it opens, which a controller needs to move around it.
	 * Target names a widget in the tree, or a new widget variable for a script to set before the screen is shown.
	 */
	UFUNCTION(BlueprintCallable, Category = "SGMod Kit")
	static bool SetFocusTarget(UWidgetBlueprint* Blueprint, FName Target);
};
