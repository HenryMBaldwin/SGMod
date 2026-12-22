using UnrealBuildTool;

public class SGModKitEditor : ModuleRules
{
	public SGModKitEditor(ReadOnlyTargetRules Target) : base(Target)
	{
		PCHUsage = PCHUsageMode.UseExplicitOrSharedPCHs;
		PublicDependencyModuleNames.AddRange(new[] { "Core", "CoreUObject", "Engine" });
		PrivateDependencyModuleNames.AddRange(new[] { "UnrealEd", "BlueprintGraph", "Kismet", "PhysicsUtilities", "PhysicsCore", "AssetRegistry", "Json", "Projects", "UMG", "UMGEditor" });
	}
}
