using UnrealBuildTool;

public class NinjaGarden : ModuleRules {
    public NinjaGarden(ReadOnlyTargetRules Target) : base(Target) {
        PCHUsage = PCHUsageMode.UseExplicitOrSharedPCHs;
        bLegacyPublicIncludePaths = false;
        ShadowVariableWarningLevel = WarningLevel.Warning;
        
        PublicDependencyModuleNames.AddRange(new string[] {
            "AIModule",
            "AnimationBudgetAllocator",
            "AudioExtensions",
            "AudioModulation",
            "BinkMediaPlayer",
            "CinematicCamera",
            "CommonConversationRuntime",
            "CommonInput",
            "CommonUI",
            "Core",
            "CoreUObject",
            "DeveloperSettings",
            "Engine",
            "EnhancedInput",
            "FieldSystemEngine",
            "GameSettings",
            "GameplayAbilities",
            "GameplayStateTreeModule",
            "GameplayTags",
            "GameplayTasks",
            "GeometryCollectionEngine",
            "InputCore",
            "Landscape",
            "MotionWarping",
            "NavigationSystem",
            "NetCore",
            "Niagara",
            "OnlineSubsystemUtils",
            "PhysicsCore",
            "SlateCore",
            "StateTreeModule",
            "UMG",
            "OnlineSubsystem",
            "Slate",
        });
    }
}
