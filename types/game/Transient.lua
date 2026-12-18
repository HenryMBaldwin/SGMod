---@meta

---@class FChaosDestructionEvent_SWC
---@field position FVector3f
---@field Normal FVector3f
---@field Velocity FVector3f
---@field AngularVelocity FVector3f
---@field ExtentMin float
---@field ExtentMax float
---@field ParticleID int32
---@field Time float
---@field Type int32
local FChaosDestructionEvent_SWC = {}



---@class FPropertyBag_1019a0cdab9d3e9f
---@field RHIFeatureLevelOutputs TArray<FName>
---@field CookedFeatureLevel int32
local FPropertyBag_1019a0cdab9d3e9f = {}



---@class FPropertyBag_14a7e9284233ad88
---@field InputSource1 FPCGAttributePropertyInputSelector
---@field InputSource2 FPCGAttributePropertyInputSelector
---@field InputSource3 FPCGAttributePropertyInputSelector
---@field Operation EPCGMetadataMakeRotatorOp
---@field OutputTarget FPCGAttributePropertyOutputSelector
---@field OutputDataFromPin FName
---@field DefaultValues FPCGDefaultValueContainer
local FPropertyBag_14a7e9284233ad88 = {}



---@class FPropertyBag_16697d4fab0fd61a
---@field bUseClassAttribute boolean
---@field ClassAttribute FPCGAttributePropertyInputSelector
---@field TemplateComponentClass TSubclassOf<UActorComponent>
---@field bAllowTemplateComponentEditing boolean
---@field TemplateComponent UActorComponent
---@field ActorReferenceAttribute FPCGAttributePropertyInputSelector
---@field ComponentReferenceAttribute FPCGAttributePropertyOutputNoSourceSelector
---@field PropertyOverrideDescriptions TArray<FPCGObjectPropertyOverrideDescription>
local FPropertyBag_16697d4fab0fd61a = {}



---@class FPropertyBag_17278575b4f3b831
---@field Operation EPCGPolygonOperation
---@field MetadataMode EPCGPolygonOperationMetadataMode
---@field SplineMaxDiscretizationError double
---@field bQuiet boolean
local FPropertyBag_17278575b4f3b831 = {}



---@class FPropertyBag_192bca49e4ead48
---@field InputSource FPCGAttributePropertyInputSelector
---@field TargetType EPCGMetadataTypes
---@field OutputTarget FPCGAttributePropertyOutputSelector
---@field OutputDataFromPin FName
---@field DefaultValues FPCGDefaultValueContainer
local FPropertyBag_192bca49e4ead48 = {}



---@class FPropertyBag_19549880ad846d78
---@field Declaration UPCGNamedRerouteDeclarationSettings
local FPropertyBag_19549880ad846d78 = {}



---@class FPropertyBag_19d73870e909edbc
---@field ActorReferenceAttribute FPCGAttributePropertyInputSelector
---@field DataLayerReferenceAttribute FPCGAttributePropertyOutputSelector
---@field IncludedDataLayers FPCGDataLayerReferenceSelector
---@field ExcludedDataLayers FPCGDataLayerReferenceSelector
local FPropertyBag_19d73870e909edbc = {}



---@class FPropertyBag_19db4ca3706f2c6f
---@field ObjectPathsToExtract TArray<FSoftObjectPath>
---@field InputSource FPCGAttributePropertyInputSelector
---@field PropertyName FName
---@field OutputAttributeName FPCGAttributePropertyOutputSelector
---@field bSanitizeOutputAttributeName boolean
---@field bSynchronousLoad boolean
---@field bPersistAllData boolean
---@field bSilenceErrorOnEmptyObjectPath boolean
---@field StructExtractorBehavior EPCGStructExtractorBehavior
---@field ObjectExtractorBehavior EPCGObjectExtractorBehavior
---@field ContainerExtractorBehavior EPCGContainerExtractorBehavior
---@field bForceObjectAndStructExtraction boolean
local FPropertyBag_19db4ca3706f2c6f = {}



---@class FPropertyBag_1a240733b524d937
---@field RotationInheritance EPCGCopyPointsInheritanceMode
---@field bApplyTargetRotationToPositions boolean
---@field ScaleInheritance EPCGCopyPointsInheritanceMode
---@field bApplyTargetScaleToPositions boolean
---@field ColorInheritance EPCGCopyPointsInheritanceMode
---@field SeedInheritance EPCGCopyPointsInheritanceMode
---@field AttributeInheritance EPCGCopyPointsMetadataInheritanceMode
---@field TagInheritance EPCGCopyPointsTagInheritanceMode
---@field bCopyEachSourceOnEveryTarget boolean
---@field bMatchBasedOnAttribute boolean
---@field MatchAttribute FName
local FPropertyBag_1a240733b524d937 = {}



---@class FPropertyBag_1a2a08cc0311b8b3
---@field Pins TArray<FPCGPinProperties>
---@field CustomDataCollectionExporterClass TSubclassOf<UPCGDataCollectionExporter>
---@field Params FPCGAssetExporterParameters
---@field AssetDescription FString
---@field AssetColor FLinearColor
local FPropertyBag_1a2a08cc0311b8b3 = {}



---@class FPropertyBag_1bf24ff1636b9ac0
---@field MergeTagsMode EPCGMergeTagsMode
---@field DynamicInputPinProperties TArray<FPCGPinProperties>
local FPropertyBag_1bf24ff1636b9ac0 = {}



---@class FPropertyBag_1c922a3d83f0c1b8
---@field LowerBound float
---@field UpperBound float
---@field bInvertFilter boolean
---@field bNormalizeOutputDensity boolean
local FPropertyBag_1c922a3d83f0c1b8 = {}



---@class FPropertyBag_1d9a665257958c41
---@field bAcceptIncompleteSubdivision boolean
---@field bModuleHeightAsAttribute boolean
---@field ModuleHeight double
---@field ModuleHeightAttribute FPCGAttributePropertyInputSelector
---@field bOutputModuleIndexAttribute boolean
---@field ModuleIndexAttributeName FName
---@field bOutputExtremityAttributes boolean
---@field IsFirstAttributeName FName
---@field IsFinalAttributeName FName
---@field bSilenceGrammarDoesNotFitErrors boolean
---@field bCenterBounds boolean
---@field ModulePlacementTolerance double
---@field bModuleInfoAsInput boolean
---@field ModulesInfo TArray<FPCGSubdivisionSubmodule>
---@field ModulesInfoAttributeNames FPCGSubdivisionModuleAttributeNames
---@field GrammarSelection FPCGGrammarSelection
---@field bUseSeedAttribute boolean
---@field SeedAttribute FPCGAttributePropertyInputSelector
---@field bForwardAttributesFromModulesInfo boolean
---@field SymbolAttributeName FName
---@field bOutputSizeAttribute boolean
---@field SizeAttributeName FName
---@field bOutputScalableAttribute boolean
---@field ScalableAttributeName FName
---@field bOutputDebugColorAttribute boolean
---@field DebugColorAttributeName FName
local FPropertyBag_1d9a665257958c41 = {}



---@class FPropertyBag_1de8e140ad8a79cf
---@field AssetListSource EPCGAssetListSource
---@field Directory FDirectoryPath
---@field Collection FName
---@field bGetClassPath boolean
---@field bQuiet boolean
local FPropertyBag_1de8e140ad8a79cf = {}



---@class FPropertyBag_1fb35aeb159e1dfb
---@field RigVMModel___GetTransform_2_Transform FTransform
---@field RigVMModel___GetTransform_2_CachedIndex TArray<FCachedRigElement>
---@field RigVMModel___SetTranslation_Value FVector
---@field RigVMModel___SetTranslation_CachedIndex TArray<FCachedRigElement>
---@field RigVMModel___SetRotation_Value FQuat
---@field RigVMModel___SetRotation_CachedIndex TArray<FCachedRigElement>
---@field RigVMModel___GetTransform_2_1_Transform FTransform
---@field RigVMModel___GetTransform_2_1_CachedIndex TArray<FCachedRigElement>
---@field RigVMModel___SetTranslation_1_Value FVector
---@field RigVMModel___SetTranslation_1_CachedIndex TArray<FCachedRigElement>
---@field RigVMModel___SetRotation_1_Value FQuat
---@field RigVMModel___SetRotation_1_CachedIndex TArray<FCachedRigElement>
---@field RigVMModel___FootTrace_Offset FVector
---@field Hash4279761338____FootTrace_GetTransform_Transform FTransform
---@field Hash4279761338____FootTrace_GetTransform_CachedIndex TArray<FCachedRigElement>
---@field Hash4279761338____FootTrace_MathVectorAdd_A__IO FVector
---@field Hash4279761338____FootTrace_MathFloatAdd_A float
---@field Hash4279761338____FootTrace_MathFloatAdd_Result float
---@field Hash4279761338____FootTrace_GetTransform_1_Transform FTransform
---@field Hash4279761338____FootTrace_GetTransform_1_CachedIndex TArray<FCachedRigElement>
---@field Hash4279761338____FootTrace_MathVectorAdd_Result FVector
---@field Hash4279761338____FootTrace_MathVectorSub_A__IO FVector
---@field Hash4279761338____FootTrace_MathVectorSub_Result FVector
---@field Hash4279761338____FootTrace_SphereTraceByTraceChannel_bHit boolean
---@field Hash4279761338____FootTrace_SphereTraceByTraceChannel_HitNormal FVector
---@field Hash4279761338____FootTrace_SphereTraceByTraceChannel_WorkData TArray<FRigUnit_SphereTrace_WorkData>
---@field RigVMModel___FootTrace_1_Offset FVector
---@field Hash879454588____FootTrace_GetTransform_Transform FTransform
---@field Hash879454588____FootTrace_GetTransform_CachedIndex TArray<FCachedRigElement>
---@field Hash879454588____FootTrace_MathVectorAdd_A__IO FVector
---@field Hash879454588____FootTrace_MathFloatAdd_A float
---@field Hash879454588____FootTrace_MathFloatAdd_Result float
---@field Hash879454588____FootTrace_GetTransform_1_Transform FTransform
---@field Hash879454588____FootTrace_GetTransform_1_CachedIndex TArray<FCachedRigElement>
---@field Hash879454588____FootTrace_MathVectorAdd_Result FVector
---@field Hash879454588____FootTrace_MathVectorSub_A__IO FVector
---@field Hash879454588____FootTrace_MathVectorSub_Result FVector
---@field Hash879454588____FootTrace_SphereTraceByTraceChannel_bHit boolean
---@field Hash879454588____FootTrace_SphereTraceByTraceChannel_HitNormal FVector
---@field Hash879454588____FootTrace_SphereTraceByTraceChannel_WorkData TArray<FRigUnit_SphereTrace_WorkData>
---@field RigVMModel___Branch_RigVMUnitNode_BlockToRun FName
---@field RigVMModel___AlphaInterp_Result float
---@field RigVMModel___AlphaInterp_Value float
---@field RigVMModel___AlphaInterp_ScaleBiasClamp TArray<FInputScaleBiasClamp>
---@field RigVMModel___AlphaInterp_1_Result float
---@field RigVMModel___AlphaInterp_1_Value float
---@field RigVMModel___AlphaInterp_1_ScaleBiasClamp TArray<FInputScaleBiasClamp>
---@field RigVMModel___If_DISPATCH_RigVMDispatch_If_Result double
---@field RigVMModel___MathFloatLess_Result boolean
---@field RigVMModel___MathFloatLess_A float
---@field RigVMModel___MathFloatLess_B float
---@field RigVMModel___If_DISPATCH_RigVMDispatch_If_Condition boolean
---@field RigVMModel___ModifyTransforms_ItemToModify__IO TArray<FRigUnit_ModifyTransforms_PerItem>
---@field RigVMModel___ModifyTransforms_WorkData TArray<FRigUnit_ModifyTransforms_WorkData>
---@field RigVMModel___ModifyTransforms_1_ItemToModify__IO TArray<FRigUnit_ModifyTransforms_PerItem>
---@field RigVMModel___ModifyTransforms_1_WorkData TArray<FRigUnit_ModifyTransforms_WorkData>
---@field RigVMModel___ModifyTransforms_1_1_ItemToModify__IO TArray<FRigUnit_ModifyTransforms_PerItem>
---@field RigVMModel___ModifyTransforms_1_1_WorkData TArray<FRigUnit_ModifyTransforms_WorkData>
---@field RigVMModel___PBIK_Effectors__IO TArray<FPBIKEffector>
---@field RigVMModel___GetTransform_Transform FTransform
---@field RigVMModel___GetTransform_CachedIndex TArray<FCachedRigElement>
---@field RigVMModel___GetTransform_1_Transform FTransform
---@field RigVMModel___GetTransform_1_CachedIndex TArray<FCachedRigElement>
---@field RigVMModel___PBIK_EffectorSolverIndices TArray<TArray<int32>>
---@field RigVMModel___PBIK_WorkData TArray<FPBIKWorkData>
local FPropertyBag_1fb35aeb159e1dfb = {}



---@class FPropertyBag_21974d3d344f1772
---@field DensityFunction EPCGIntersectionDensityFunction
---@field bKeepZeroDensityPoints boolean
local FPropertyBag_21974d3d344f1772 = {}



---@class FPropertyBag_227d84fbf95771cd
---@field KernelType EPCGKernelType
---@field NumElements int32
---@field NumElementsX int32
---@field NumElementsY int32
---@field NumElementsZ int32
---@field TextureFormat EPCGRenderTargetFormat
---@field TextureFilter EPCGTextureFilter
---@field bOverrideTextureTransform boolean
---@field TextureTransform FTransform
---@field DispatchThreadCount EPCGDispatchThreadCount
---@field ThreadCountMultiplier int32
---@field FixedThreadCount int32
---@field ThreadCountInputPinLabels TArray<FName>
---@field InputPins TArray<FPCGPinProperties>
---@field OutputPins TArray<FPCGPinPropertiesGPU>
---@field bMuteUnwrittenPinDataErrors boolean
---@field bPerPinAttributeCreationSettings boolean
---@field bUseLegacyDataCollectionAPI boolean
local FPropertyBag_227d84fbf95771cd = {}



---@class FPropertyBag_23ce64b458734d6e
---@field DensityFunction EPCGIntersectionDensityFunction
---@field bIgnorePinsWithNoInput boolean
---@field bKeepZeroDensityPoints boolean
---@field DynamicInputPinProperties TArray<FPCGPinProperties>
local FPropertyBag_23ce64b458734d6e = {}



---@class FPropertyBag_257b437cb65ddbb0
---@field PrintString FString
---@field Verbosity EPCGPrintVerbosity
---@field CustomPrefix FString
---@field bDisplayOnNode boolean
---@field bPrintPerComponent boolean
---@field bPrefixWithOwner boolean
---@field bPrefixWithComponent boolean
---@field bPrefixWithGraph boolean
---@field bPrefixWithNode boolean
---@field bEnablePrint boolean
local FPropertyBag_257b437cb65ddbb0 = {}



---@class FPropertyBag_25e2740017325e17
---@field AttributeToRename FPCGAttributePropertyInputSelector
---@field NewAttributeName FName
local FPropertyBag_25e2740017325e17 = {}



---@class FPropertyBag_2694fbc5ee6799e
---@field Operation EPCGAttributeFilterOperation
---@field Operator EPCGStringMatchingOperator
---@field SelectedAttributes FString
---@field bTokenizeOnWhiteSpace boolean
---@field MetadataDomain FName
local FPropertyBag_2694fbc5ee6799e = {}



---@class FPropertyBag_2778859b39548fda
---@field Operation EPCGMetadataTransformOperation
---@field TransformLerpMode EPCGTransformLerpMode
---@field InputSource1 FPCGAttributePropertyInputSelector
---@field InputSource2 FPCGAttributePropertyInputSelector
---@field InputSource3 FPCGAttributePropertyInputSelector
---@field OutputTarget FPCGAttributePropertyOutputSelector
---@field OutputDataFromPin FName
---@field DefaultValues FPCGDefaultValueContainer
local FPropertyBag_2778859b39548fda = {}



---@class FPropertyBag_2862290ed75bdf44
---@field SubdivisionAxis EPCGSplitAxis
---@field bFlipAxisAsAttribute boolean
---@field bShouldFlipAxis boolean
---@field FlipAxisAttribute FPCGAttributePropertyInputSelector
---@field bAcceptIncompleteSubdivision boolean
---@field bOutputModuleIndexAttribute boolean
---@field ModuleIndexAttributeName FName
---@field bOutputExtremityAttributes boolean
---@field IsFirstAttributeName FName
---@field IsFinalAttributeName FName
---@field bOutputExtremityNeighborIndexAttribute boolean
---@field ExtremityNeighborIndexAttributeName FName
---@field bSilenceGrammarDoesNotFitErrors boolean
---@field bModuleInfoAsInput boolean
---@field ModulesInfo TArray<FPCGSubdivisionSubmodule>
---@field ModulesInfoAttributeNames FPCGSubdivisionModuleAttributeNames
---@field GrammarSelection FPCGGrammarSelection
---@field bUseSeedAttribute boolean
---@field SeedAttribute FPCGAttributePropertyInputSelector
---@field bForwardAttributesFromModulesInfo boolean
---@field SymbolAttributeName FName
---@field bOutputSizeAttribute boolean
---@field SizeAttributeName FName
---@field bOutputScalableAttribute boolean
---@field ScalableAttributeName FName
---@field bOutputDebugColorAttribute boolean
---@field DebugColorAttributeName FName
local FPropertyBag_2862290ed75bdf44 = {}



---@class FPropertyBag_2919789932db8a23
---@field StaticMesh TSoftObjectPtr<UStaticMesh>
---@field BakeParams FPCGBakeMeshAttributesParams
---@field bSynchronousLoad boolean
local FPropertyBag_2919789932db8a23 = {}



---@class FPropertyBag_2a39227dd45a1d9b
---@field bCenterPivot boolean
---@field bUseFirstPointTransform boolean
---@field PointTransform FTransform
local FPropertyBag_2a39227dd45a1d9b = {}



---@class FPropertyBag_2b87a669983dcc19
---@field ActorSelector FPCGActorSelectorSettings
---@field ComponentSelector FPCGComponentSelectorSettings
---@field Mode EPCGGetDataFromActorMode
---@field bIgnorePCGGeneratedComponents boolean
---@field bAlsoOutputSinglePointData boolean
---@field bComponentsMustOverlapSelf boolean
---@field bGetDataOnAllGrids boolean
---@field AllowedGrids int32
---@field bMergeSinglePointData boolean
---@field ExpectedPins TArray<FName>
---@field PropertyName FName
---@field bAlwaysRequeryActors boolean
---@field bSilenceSanitizedAttributeNameWarnings boolean
---@field bSilenceReservedAttributeNameWarnings boolean
---@field bDisplayModeSettings boolean
local FPropertyBag_2b87a669983dcc19 = {}



---@class FPropertyBag_2bfc64de0b167676
---@field bExtractTagValues boolean
---@field bExtractFullTagStrings boolean
local FPropertyBag_2bfc64de0b167676 = {}



---@class FPropertyBag_2d06800538d394c2
local FPropertyBag_2d06800538d394c2 = {}


---@class FPropertyBag_2d20090fd7df01db
---@field SplineMeshDescriptor FSoftSplineMeshComponentDescriptor
---@field SplineMeshParams FPCGSplineMeshParams
---@field TargetActor TSoftObjectPtr<AActor>
---@field TagsToAddOnComponents TArray<FName>
---@field PostProcessFunctionNames TArray<FName>
---@field bSynchronousLoad boolean
---@field SplineMeshOverrideDescriptions TArray<FPCGObjectPropertyOverrideDescription>
---@field SplineMeshParamsOverride TArray<FPCGObjectPropertyOverrideDescription>
---@field SplineMeshComponentOverride TArray<FPCGObjectPropertyOverrideDescription>
local FPropertyBag_2d20090fd7df01db = {}



---@class FPropertyBag_30b57a48b6f6d859
---@field ObjectReferenceAttribute FPCGAttributePropertyInputSelector
---@field TransformAttribute FPCGAttributePropertyInputSelector
---@field bSilenceWarningOnUnresolvedPath boolean
local FPropertyBag_30b57a48b6f6d859 = {}



---@class FPropertyBag_3204adafdfba98ad
---@field Mode EPCGSubgraphDepthMode
---@field DistanceRelativeToUpstreamGraph int32
---@field bQuietInvalidDepthQueries boolean
local FPropertyBag_3204adafdfba98ad = {}



---@class FPropertyBag_34c4fca2eaf2e360
---@field SelectionMode EPCGControlFlowSelectionMode
---@field IntegerSelection int32
---@field IntOptions TArray<int32>
---@field StringSelection FString
---@field StringOptions TArray<FString>
---@field EnumSelection FEnumSelector
---@field EnumValueToPinLabelMapping TMap<int64, FName>
---@field CachedPinLabels TArray<FName>
local FPropertyBag_34c4fca2eaf2e360 = {}



---@class FPropertyBag_39d2688c78085d63
---@field TargetActor TSoftObjectPtr<AActor>
local FPropertyBag_39d2688c78085d63 = {}



---@class FPropertyBag_3a3e419fe2e28238
---@field ConsoleVariableName FName
---@field OutputAttributeName FName
local FPropertyBag_3a3e419fe2e28238 = {}



---@class FPropertyBag_3ab3b16c016a5ba3
---@field ProjectionParams FPCGProjectionParams
---@field bForceCollapseToPoint boolean
---@field bKeepZeroDensityPoints boolean
local FPropertyBag_3ab3b16c016a5ba3 = {}



---@class FPropertyBag_3b01341655fcbe36
---@field InputSource FPCGAttributePropertyInputSelector
---@field OutputTarget FPCGAttributePropertyOutputSelector
---@field NumIterations int32
---@field SearchDistance double
---@field BlurMode EPCGBlurElementMode
---@field bUseCustomStandardDeviation boolean
---@field CustomStandardDeviation double
local FPropertyBag_3b01341655fcbe36 = {}



---@class FPropertyBag_3ccba338c01f19a
---@field Parameters FPCGSelfPruningParameters
local FPropertyBag_3ccba338c01f19a = {}



---@class FPropertyBag_3cd1babc9727a24
---@field BoundsExpansion float
---@field Mode EPCGCullPointsMode
local FPropertyBag_3cd1babc9727a24 = {}



---@class FPropertyBag_3e9fe9eef87aa30
---@field bUseInputSegmentData boolean
---@field bUseInputHoleData boolean
---@field bOutputSplineData boolean
---@field SegmentIndexAttribute FPCGAttributePropertyInputSelector
---@field SegmentIndex int32
---@field HoleIndexAttribute FPCGAttributePropertyInputSelector
---@field HoleIndex int32
local FPropertyBag_3e9fe9eef87aa30 = {}



---@class FPropertyBag_3f3fd329b7854733
---@field ObjectReferenceAttribute FPCGAttributePropertyInputSelector
---@field TagsToAddOnActors TArray<FName>
---@field PropertyOverrideDescriptions TArray<FPCGObjectPropertyOverrideDescription>
---@field PostProcessFunctionNames TArray<FName>
---@field bUseOneOverrideDataPerElement boolean
---@field bSilenceErrorOnEmptyObjectPath boolean
---@field bSynchronousLoad boolean
local FPropertyBag_3f3fd329b7854733 = {}



---@class FPropertyBag_405fe5ae0dd1377
---@field Type EPCGUnionType
---@field DensityFunction EPCGUnionDensityFunction
---@field DynamicInputPinProperties TArray<FPCGPinProperties>
local FPropertyBag_405fe5ae0dd1377 = {}



---@class FPropertyBag_40a64eee91d89df3
---@field bDiscardNonParseableAttributeTypes boolean
---@field bDiscardAttributeValue boolean
---@field bTreatStringAttributesAsTags boolean
---@field AttributesTagsMapping TMap<FString, FPCGAttributePropertyOutputSelector>
---@field bDeleteInputsAfterOperation boolean
local FPropertyBag_40a64eee91d89df3 = {}



---@class FPropertyBag_41a696d7dfaaa158
---@field Operation EPCGMetadataArrayOperation
---@field InputSource1 FPCGAttributePropertyInputSelector
---@field InputSource2 FPCGAttributePropertyInputSelector
---@field InputSource3 FPCGAttributePropertyInputSelector
---@field OutputTarget FPCGAttributePropertyOutputSelector
---@field DefaultValues FPCGDefaultValueContainer
local FPropertyBag_41a696d7dfaaa158 = {}



---@class FPropertyBag_439041d9bc04b080
---@field Index int32
local FPropertyBag_439041d9bc04b080 = {}



---@class FPropertyBag_43aa83b66c91a3b3
---@field bExtractTangents boolean
---@field bExtractAngles boolean
---@field bExtractConnectivityInfo boolean
---@field bExtractClockwiseInfo boolean
local FPropertyBag_43aa83b66c91a3b3 = {}



---@class FPropertyBag_448f24bf4ded7bbd
---@field Operation EPCGTagFilterOperation
---@field Operator EPCGStringMatchingOperator
---@field SelectedTags FString
---@field bTokenizeOnWhiteSpace boolean
local FPropertyBag_448f24bf4ded7bbd = {}



---@class FPropertyBag_469e714cd8337c87
---@field bFixedMode boolean
---@field FixedNumber int32
---@field Ratio float
---@field bOutputDiscardedEntries boolean
---@field bHasCustomSeedSource boolean
---@field CustomSeedSource FPCGAttributePropertyInputSelector
---@field bUseFirstAttributeOnly boolean
local FPropertyBag_469e714cd8337c87 = {}



---@class FPropertyBag_49a0d9bc103c47ef
---@field MeshSelectorParameters UPCGSkinnedMeshSelector
---@field InstanceDataPackerType TSubclassOf<UPCGSkinnedMeshInstanceDataPackerBase>
---@field InstanceDataPackerParameters UPCGSkinnedMeshInstanceDataPackerBase
---@field SkinnedMeshComponentPropertyOverrides TArray<FPCGObjectPropertyOverrideDescription>
---@field bApplyMeshBoundsToPoints boolean
---@field TargetActor TSoftObjectPtr<AActor>
---@field PostProcessFunctionNames TArray<FName>
---@field bSynchronousLoad boolean
---@field bSilenceOverrideAttributeNotFoundErrors boolean
---@field bWarnOnIdenticalSpawn boolean
local FPropertyBag_49a0d9bc103c47ef = {}



---@class FPropertyBag_4a51b0bce1686242
---@field DistanceThreshold double
---@field Mode EPCGCollapseMode
---@field ComparisonMode EPCGCollapseComparisonMode
---@field VisitOrder EPCGCollapseVisitOrder
---@field VisitOrderAttribute FPCGAttributePropertyInputSelector
---@field bUseMergeWeightAttribute boolean
---@field MergeWeightAttribute FPCGAttributePropertyInputSelector
---@field AttributesToMerge TArray<FPCGAttributePropertyOutputNoSourceSelector>
local FPropertyBag_4a51b0bce1686242 = {}



---@class FPropertyBag_4b4d6bf6ec057c32
---@field GenerationSource EPCGGenerateSeedSource
---@field SourceString FString
---@field SeedSource FPCGAttributePropertyInputSelector
---@field bResetSeedPerInput boolean
---@field OutputTarget FPCGAttributePropertyOutputSelector
local FPropertyBag_4b4d6bf6ec057c32 = {}



---@class FPropertyBag_4ef11c535100d385
---@field InputSource FPCGAttributePropertyInputSelector
---@field bWriteToDataDomain boolean
---@field OutputAttributeName FName
---@field Operation EPCGAttributeReduceOperation
---@field JoinDelimiter FString
---@field bMergeOutputAttributes boolean
local FPropertyBag_4ef11c535100d385 = {}



---@class FPropertyBag_502eb629e4d1ddd7
---@field ActorReferenceAttribute FPCGAttributePropertyInputSelector
---@field DataLayerReferenceAttribute FPCGAttributePropertyOutputSelector
local FPropertyBag_502eb629e4d1ddd7 = {}



---@class FPropertyBag_51f1042153f92a26
---@field InputSource FPCGAttributePropertyInputSelector
---@field OutputType EPCGMetadataTypes
---@field OutputTarget FPCGAttributePropertyOutputSelector
local FPropertyBag_51f1042153f92a26 = {}



---@class FPropertyBag_5825a8defca6e7b
---@field SubgraphInstance UPCGGraphInstance
---@field SubgraphOverride UPCGGraphInterface
local FPropertyBag_5825a8defca6e7b = {}



---@class FPropertyBag_58c6e2e202fc8f56
---@field ProxyInterfaceMode EPCGProxyInterfaceMode
---@field SettingsClass TSubclassOf<UPCGSettings>
---@field BlueprintElementClass TSubclassOf<UPCGBlueprintBaseElement>
---@field Settings UPCGSettings
---@field bTagOutputsBasedOnOutputPins boolean
local FPropertyBag_58c6e2e202fc8f56 = {}



---@class FPropertyBag_59e3d80c27ef259
---@field Extents FVector
---@field Mode EPCGPointExtentsModifierMode
local FPropertyBag_59e3d80c27ef259 = {}



---@class FPropertyBag_5c3ec2fd54aabe1c
---@field PropertiesToConvert TMap<FPCGAttributePropertyInputSelector, FPCGAttributePropertyOutputSelector>
---@field bOverrideExistingAttributes boolean
local FPropertyBag_5c3ec2fd54aabe1c = {}



---@class FPropertyBag_5ccb05c8e4b3f0f4
---@field Transform FTransform
---@field bUseAbsoluteTransform boolean
---@field TextureArrayIndex int32
---@field bUseDensitySourceChannel boolean
---@field ColorChannel EPCGTextureColorChannel
---@field Filter EPCGTextureFilter
---@field TexelSize float
---@field bUseAdvancedTiling boolean
---@field Tiling FVector2D
---@field CenterOffset FVector2D
---@field Rotation float
---@field bUseTileBounds boolean
---@field TileBoundsMin FVector2D
---@field TileBoundsMax FVector2D
---@field bKeepZeroDensityPoints boolean
---@field bSynchronousLoad boolean
---@field Texture TSoftObjectPtr<UTexture>
---@field bSkipReadbackToCPU boolean
local FPropertyBag_5ccb05c8e4b3f0f4 = {}



---@class FPropertyBag_5d09e5099a48b4dc
---@field Pins TArray<FPCGPinProperties>
---@field PinLabels TSet<FName>
---@field CustomPins TArray<FPCGPinProperties>
---@field bHasAddedDefaultPin boolean
local FPropertyBag_5d09e5099a48b4dc = {}



---@class FPropertyBag_5e3e1ee5b8bd9bf3
---@field HiGenGridSize EPCGHiGenGrid
---@field bShowInputPin boolean
local FPropertyBag_5e3e1ee5b8bd9bf3 = {}



---@class FPropertyBag_5e3fcc54b57d4f15
---@field Mode PCGSpatialNoiseMode
---@field EdgeMask2DMode PCGSpatialNoiseMask2DMode
---@field Iterations int32
---@field bTiling boolean
---@field Brightness float
---@field Contrast float
---@field ValueTarget FPCGAttributePropertyOutputNoSourceSelector
---@field RandomOffset FVector
---@field Transform FTransform
---@field VoronoiCellRandomness double
---@field VoronoiCellIDTarget FPCGAttributePropertyOutputNoSourceSelector
---@field bVoronoiOrientSamplesToCellEdge boolean
---@field TiledVoronoiResolution int32
---@field TiledVoronoiEdgeBlendCellCount int32
---@field EdgeBlendDistance float
---@field EdgeBlendCurveOffset float
---@field EdgeBlendCurveIntensity float
---@field bForceNoUseSeed boolean
local FPropertyBag_5e3fcc54b57d4f15 = {}



---@class FPropertyBag_5fd43abdf13be0a2
---@field PointCenterLocation FVector
local FPropertyBag_5fd43abdf13be0a2 = {}



---@class FPropertyBag_609a85e54b32e2d7
---@field Operation EPCGMetadataStringOperation
---@field SearchCase ESearchCase::Type
---@field InputSource1 FPCGAttributePropertyInputSelector
---@field InputSource2 FPCGAttributePropertyInputSelector
---@field InputSource3 FPCGAttributePropertyInputSelector
---@field OutputTypeAsString boolean
---@field OutputTarget FPCGAttributePropertyOutputSelector
---@field OutputDataFromPin FName
---@field DefaultValues FPCGDefaultValueContainer
local FPropertyBag_609a85e54b32e2d7 = {}



---@class FPropertyBag_62d07b8a96019bc
---@field SortAttributes TArray<FPCGSortAttributeEntry>
---@field bUseStableSort boolean
local FPropertyBag_62d07b8a96019bc = {}



---@class FPropertyBag_6549ad4bedb93df4
---@field Iterations int32
---@field Direction FVector
---@field bDirectionAppliedInRelativeSpace boolean
---@field bOutputSourcePoint boolean
---@field PointTransform FTransform
local FPropertyBag_6549ad4bedb93df4 = {}



---@class FPropertyBag_662c86e68821a48d
---@field PointsPerSquaredMeter float
---@field PointExtents FVector
---@field Looseness float
---@field bUnbounded boolean
---@field bApplyDensityToPoints boolean
---@field PointSteepness float
---@field bUseLegacyGridCreationMethod boolean
local FPropertyBag_662c86e68821a48d = {}



---@class FPropertyBag_669148dd508c331b
---@field Mode EPCGTextureDownsampleMode
---@field bPadResolutionToSquare boolean
---@field bPadResolutionToNextPowerOfTwo boolean
local FPropertyBag_669148dd508c331b = {}



---@class FPropertyBag_66ff6913ca8d2382
---@field DynamicInputPinProperties TArray<FPCGPinProperties>
local FPropertyBag_66ff6913ca8d2382 = {}



---@class FPropertyBag_6a4014243aef4eaf
---@field InputSource1 FPCGAttributePropertyInputSelector
---@field InputSource2 FPCGAttributePropertyInputSelector
---@field InputSource3 FPCGAttributePropertyInputSelector
---@field InputSource4 FPCGAttributePropertyInputSelector
---@field OutputType EPCGMetadataTypes
---@field MakeVector3Op EPCGMetadataMakeVector3
---@field MakeVector4Op EPCGMetadataMakeVector4
---@field OutputTarget FPCGAttributePropertyOutputSelector
---@field OutputDataFromPin FName
---@field DefaultValues FPCGDefaultValueContainer
local FPropertyBag_6a4014243aef4eaf = {}



---@class FPropertyBag_6a4180cbf2ef33e6
---@field AttributeSource FPCGAttributePropertyInputSelector
---@field CustomPrefixString FString
---@field bPrefixWithIndex boolean
---@field bPrefixWithAttributeName boolean
---@field LocalOffset FVector
---@field Color FColor
---@field Duration double
---@field PointLimit int32
---@field bVisualizeEnabled boolean
local FPropertyBag_6a4180cbf2ef33e6 = {}



---@class FPropertyBag_6ad366b8938eae07
---@field Mode EPCGAttributeRemapMode
---@field InputSource FPCGAttributePropertyInputSelector
---@field InRangeMin double
---@field InRangeMax double
---@field OutRangeMin double
---@field OutRangeMax double
---@field bClampToUnitRange boolean
---@field bIgnoreValuesOutsideInputRange boolean
---@field bAllowInverseRange boolean
---@field Curve FRuntimeFloatCurve
---@field OutputTarget FPCGAttributePropertyOutputSelector
---@field OutputDataFromPin FName
---@field DefaultValues FPCGDefaultValueContainer
local FPropertyBag_6ad366b8938eae07 = {}



---@class FPropertyBag_6bac79cf8baf8736
---@field InputSource FPCGAttributePropertyInputSelector
---@field OutputTarget FPCGAttributePropertyOutputSelector
---@field AttributeTypes FPCGMetadataTypesConstantStruct
---@field bCopyAllAttributes boolean
---@field bCopyAllDomains boolean
---@field MetadataDomainsMapping TMap<FName, FName>
local FPropertyBag_6bac79cf8baf8736 = {}



---@class FPropertyBag_6ce87d177df6cd41
---@field bWarnIfCalledOutsideOfLoop boolean
local FPropertyBag_6ce87d177df6cd41 = {}



---@class FPropertyBag_6da5cec487f65421
---@field VoxelSize FVector
---@field bUnbounded boolean
---@field PointSteepness float
local FPropertyBag_6da5cec487f65421 = {}



---@class FPropertyBag_6e435bed9e9e78b
---@field Format EPCGExportAttributesFormat
---@field Layout EPCGExportAttributesLayout
---@field Path FDirectoryPath
---@field Filename FString
---@field bExportAllAttributes boolean
---@field AttributeSelectors TArray<FPCGAttributePropertyInputSelector>
---@field bAddCustomDataVersion boolean
---@field CustomVersion int32
local FPropertyBag_6e435bed9e9e78b = {}



---@class FPropertyBag_6e7f3875fd7f2981
---@field InputSource FPCGAttributePropertyInputSelector
---@field Index int32
---@field OutputAttributeName FPCGAttributePropertyOutputSelector
---@field bForceOutputAttributeToBeInElementsDomain boolean
local FPropertyBag_6e7f3875fd7f2981 = {}



---@class FPropertyBag_6f11fbd12caf19d8
---@field ActorReferenceAttribute FPCGAttributePropertyInputSelector
---@field bSilenceActorNotFoundWarnings boolean
local FPropertyBag_6f11fbd12caf19d8 = {}



---@class FPropertyBag_7128afdbb7629d54
---@field QueryResults TArray<FVector>
local FPropertyBag_7128afdbb7629d54 = {}



---@class FPropertyBag_7209778ec9958bb3
---@field InputSource FPCGAttributePropertyInputSelector
---@field OutputTarget FPCGAttributePropertyOutputSelector
---@field Mode EPCGAttributeNoiseMode
---@field NoiseMin float
---@field NoiseMax float
---@field bInvertSource boolean
---@field bClampResult boolean
---@field bHasCustomSeedSource boolean
---@field CustomSeedSource FPCGAttributePropertyInputSelector
---@field bHasSpatialToPointDeprecation boolean
local FPropertyBag_7209778ec9958bb3 = {}



---@class FPropertyBag_75dc4c7952150ada
---@field ComputeGraphIndex int32
local FPropertyBag_75dc4c7952150ada = {}



---@class FPropertyBag_75fbe985ab27f86
---@field PartitionAttributeSelectors TArray<FPCGAttributePropertyInputSelector>
---@field PartitionAttributeNames FString
---@field bTokenizeOnWhiteSpace boolean
---@field bAssignIndexPartition boolean
---@field bDoNotPartition boolean
---@field PartitionIndexAttributeName FName
local FPropertyBag_75fbe985ab27f86 = {}



---@class FPropertyBag_762bc488dcfff023
---@field PlatformOutputs TArray<FName>
---@field CookedPlatform FName
---@field CookedPlatformGroup FName
local FPropertyBag_762bc488dcfff023 = {}



---@class FPropertyBag_76f648205b47dc1e
---@field bUseGraphDefaultPinUsage boolean
---@field LoopPins FString
---@field FeedbackPins FString
---@field bTokenizeOnWhiteSpace boolean
---@field SubgraphInstance UPCGGraphInstance
---@field SubgraphOverride UPCGGraphInterface
local FPropertyBag_76f648205b47dc1e = {}



---@class FPropertyBag_78e442c4d418ce90
---@field AttributeSelectors TArray<FPCGAttributePropertyInputSelector>
---@field AttributeNamesToRemoveDuplicates FString
local FPropertyBag_78e442c4d418ce90 = {}



---@class FPropertyBag_79f6ba0d6fdc289c
---@field DataTable TSoftObjectPtr<UDataTable>
---@field OutputType EPCGExclusiveDataType
---@field bSynchronousLoad boolean
---@field AttributeMapping TMap<FString, FPCGAttributePropertyInputSelector>
local FPropertyBag_79f6ba0d6fdc289c = {}



---@class FPropertyBag_7a0de48d73d37fa0
---@field AttributeMapping TMap<FString, FPCGAttributePropertyInputSelector>
local FPropertyBag_7a0de48d73d37fa0 = {}



---@class FPropertyBag_7b0fbf8f75957016
---@field TargetType FPCGDataTypeIdentifier
---@field bShowOutsideFilter boolean
local FPropertyBag_7b0fbf8f75957016 = {}



---@class FPropertyBag_7d9c3550daa759b8
---@field bMergeMetadata boolean
---@field MergeTagsMode EPCGMergeTagsMode
---@field DynamicInputPinProperties TArray<FPCGPinProperties>
local FPropertyBag_7d9c3550daa759b8 = {}



---@class FPropertyBag_7db69689b8d248fc
---@field InputSource1 FPCGAttributePropertyInputSelector
---@field InputSource2 FPCGAttributePropertyInputSelector
---@field InputSource3 FPCGAttributePropertyInputSelector
---@field OutputTarget FPCGAttributePropertyOutputSelector
---@field OutputDataFromPin FName
---@field DefaultValues FPCGDefaultValueContainer
local FPropertyBag_7db69689b8d248fc = {}



---@class FPropertyBag_7f4b276184d6041
---@field ExporterParams FPCGAssetExporterParameters
local FPropertyBag_7f4b276184d6041 = {}



---@class FPropertyBag_7fc6e02c6e7b69be
---@field Operation EPCGMetadataCompareOperation
---@field InputSource1 FPCGAttributePropertyInputSelector
---@field InputSource2 FPCGAttributePropertyInputSelector
---@field Tolerance double
---@field OutputTarget FPCGAttributePropertyOutputSelector
---@field OutputDataFromPin FName
---@field DefaultValues FPCGDefaultValueContainer
local FPropertyBag_7fc6e02c6e7b69be = {}



---@class FPropertyBag_855fb8175aec2cff
---@field BlueprintElementType TSubclassOf<UPCGBlueprintBaseElement>
---@field BlueprintElementInstance UPCGBlueprintBaseElement
local FPropertyBag_855fb8175aec2cff = {}



---@class FPropertyBag_85baf8da413e5c01
---@field ComponentReferenceAttribute FPCGAttributePropertyInputSelector
---@field bSilenceWarningOnUnresolvedPath boolean
local FPropertyBag_85baf8da413e5c01 = {}



---@class FPropertyBag_86638ecab871209c
---@field OutputTarget FPCGAttributePropertyOutputSelector
---@field OutputDataFromPin FName
---@field DefaultValues FPCGDefaultValueContainer
local FPropertyBag_86638ecab871209c = {}



---@class FPropertyBag_8858afbdf3657508
---@field bMatchAttributes boolean
---@field InputAttribute FPCGAttributePropertyInputSelector
---@field MatchAttribute FPCGAttributePropertyInputSelector
---@field bKeepUnmatched boolean
---@field bFindNearest boolean
---@field MaxDistanceMode EPCGMatchMaxDistanceMode
---@field MaxDistanceForNearestMatch FPCGMetadataTypesConstantStruct
---@field MaxDistanceInputAttribute FPCGAttributePropertyInputSelector
---@field bUseInputWeightAttribute boolean
---@field InputWeightAttribute FPCGAttributePropertyInputSelector
---@field bUseWeightAttribute boolean
---@field WeightAttribute FPCGAttributePropertyInputSelector
---@field bWarnIfNoMatchData boolean
---@field bWarnOnAttributeCast boolean
local FPropertyBag_8858afbdf3657508 = {}



---@class FPropertyBag_88b73ffcd5bb38f2
---@field bPassThroughEmptyAttributeSets boolean
local FPropertyBag_88b73ffcd5bb38f2 = {}



---@class FPropertyBag_8985218b5f328991
---@field Operation EPCGMetadataRotatorOperation
---@field InputSource1 FPCGAttributePropertyInputSelector
---@field InputSource2 FPCGAttributePropertyInputSelector
---@field InputSource3 FPCGAttributePropertyInputSelector
---@field OutputTarget FPCGAttributePropertyOutputSelector
---@field OutputDataFromPin FName
---@field DefaultValues FPCGDefaultValueContainer
local FPropertyBag_8985218b5f328991 = {}



---@class FPropertyBag_8d8f70e89866251f
---@field PixelFormat ETextureRenderTargetFormat
---@field CaptureSource ESceneCaptureSource
---@field bOnlyCaptureContentMatchingIncludedTags boolean
---@field IncludedTags TArray<FName>
---@field ExcludedTags TArray<FName>
---@field bExcludePCGContent boolean
---@field OrientationMode EPCGSceneCaptureOrientationMode
---@field CaptureLocation FVector
---@field CaptureRotation FQuat
---@field CaptureHalfExtents FVector
---@field bCaptureFromTopOfExtents boolean
---@field TexelSize float
---@field Filter EPCGTextureFilter
---@field bSkipReadbackToCPU boolean
local FPropertyBag_8d8f70e89866251f = {}



---@class FPropertyBag_8ddc62174e4222ca
---@field InputSource FPCGAttributePropertyInputSelector
---@field bExtractAll boolean
---@field OutputAttributeName FPCGAttributePropertyOutputSelector
---@field bDeleteSourceAttribute boolean
local FPropertyBag_8ddc62174e4222ca = {}



---@class FPropertyBag_8f9952cbc9e36a81
---@field Asset TSoftObjectPtr<UPCGDataAsset>
---@field Pins TArray<FPCGPinProperties>
---@field AssetName FString
---@field bLoadFromInput boolean
---@field AssetReferenceSelector FPCGAttributePropertyInputSelector
---@field InputIndexTag FName
---@field DataIndexTag FName
---@field bSetDefaultAttributeOverridesFromInput boolean
---@field DefaultAttributeOverrides TArray<FString>
---@field CommaSeparatedDefaultAttributeOverrides FString
---@field bWarnIfNoAsset boolean
---@field bTagOutputsBasedOnOutputPins boolean
---@field bSynchronousLoad boolean
local FPropertyBag_8f9952cbc9e36a81 = {}



---@class FPropertyBag_90ea1d9ae4db6bcc
---@field GridExtents FVector
---@field CellSize FVector
---@field PointSteepness float
---@field CoordinateSpace EPCGCoordinateSpace
---@field bSetPointsBounds boolean
---@field bCullPointsOutsideVolume boolean
---@field PointPosition EPCGPointPosition
local FPropertyBag_90ea1d9ae4db6bcc = {}



---@class FPropertyBag_914102fc3e41b589
---@field Operation EPCGReverseSplineOperation
---@field bFlipClockwiseComputationResult boolean
local FPropertyBag_914102fc3e41b589 = {}



---@class FPropertyBag_922732d4e3af768c
---@field DensityFunction EPCGDifferenceDensityFunction
---@field Mode EPCGDifferenceMode
---@field bDiffMetadata boolean
---@field bKeepZeroDensityPoints boolean
local FPropertyBag_922732d4e3af768c = {}



---@class FPropertyBag_933432efed58c950
---@field CollisionAttribute FPCGAttributePropertyInputSelector
---@field CollisionQueryFlag EPCGCollisionQueryFlag
---@field bWarnIfAttributeCouldNotBeUsed boolean
---@field bSynchronousLoad boolean
local FPropertyBag_933432efed58c950 = {}



---@class FPropertyBag_9379c2809790d23e
---@field PropertyPath FString
---@field bSanitizeOutputAttributeName boolean
---@field OutputAttributeName FName
---@field Source EPCGUserParameterSource
---@field bQuiet boolean
---@field StructExtractorBehavior EPCGStructExtractorBehavior
---@field ObjectExtractorBehavior EPCGObjectExtractorBehavior
---@field ContainerExtractorBehavior EPCGContainerExtractorBehavior
---@field bForceObjectAndStructExtraction boolean
local FPropertyBag_9379c2809790d23e = {}



---@class FPropertyBag_93c9cdcbb013d9eb
---@field bModuleInfoAsInput boolean
---@field ModulesInfo TArray<FPCGSubdivisionSubmodule>
---@field ModulesInfoAttributeNames FPCGSubdivisionModuleAttributeNames
---@field GrammarSelection FPCGGrammarSelection
---@field bUseSeedAttribute boolean
---@field SeedAttribute FPCGAttributePropertyInputSelector
---@field bForwardAttributesFromModulesInfo boolean
---@field SymbolAttributeName FName
---@field bOutputSizeAttribute boolean
---@field SizeAttributeName FName
---@field bOutputScalableAttribute boolean
---@field ScalableAttributeName FName
---@field bOutputDebugColorAttribute boolean
---@field DebugColorAttributeName FName
local FPropertyBag_93c9cdcbb013d9eb = {}



---@class FPropertyBag_93e06cf83cfd4061
---@field Operation EPCGMetadataMathsOperation
---@field bForceRoundingOpToInt boolean
---@field bForceOpToDouble boolean
---@field InputSource1 FPCGAttributePropertyInputSelector
---@field InputSource2 FPCGAttributePropertyInputSelector
---@field InputSource3 FPCGAttributePropertyInputSelector
---@field OutputTarget FPCGAttributePropertyOutputSelector
---@field OutputDataFromPin FName
---@field DefaultValues FPCGDefaultValueContainer
local FPropertyBag_93e06cf83cfd4061 = {}



---@class FPropertyBag_9697978624e92518
---@field PointKeyAttributes TArray<FPCGAttributePropertyInputSelector>
---@field ParentKeyAttributes TArray<FPCGAttributePropertyInputSelector>
---@field HierarchyDepthAttribute FPCGAttributePropertyInputSelector
---@field RelativeTransformAttribute FPCGAttributePropertyInputSelector
---@field ApplyParentRotation EPCGApplyHierarchyOption
---@field ApplyParentRotationAttribute FPCGAttributePropertyInputSelector
---@field ApplyParentScale EPCGApplyHierarchyOption
---@field ApplyParentScaleAttribute FPCGAttributePropertyInputSelector
---@field ApplyHierarchy EPCGApplyHierarchyOption
---@field ApplyHierarchyAttribute FPCGAttributePropertyInputSelector
---@field bWarnOnPointsWithInvalidParent boolean
local FPropertyBag_9697978624e92518 = {}



---@class FPropertyBag_98c73ebae2fd1763
---@field TextureMappingMethod EPCGTextureMappingMethod
---@field UVCoordinatesAttribute FPCGAttributePropertyInputSelector
---@field TilingMode EPCGTextureAddressMode
---@field DensityMergeFunction EPCGDensityMergeOperation
---@field bClampOutputDensity boolean
local FPropertyBag_98c73ebae2fd1763 = {}



---@class FPropertyBag_9a55e90d5547046a
---@field MoveSpeed double
---@field CombatSpeed double
local FPropertyBag_9a55e90d5547046a = {}



---@class FPropertyBag_9b954df607b826a2
---@field MeshSelectorType TSubclassOf<UPCGMeshSelectorBase>
---@field MeshSelectorParameters UPCGMeshSelectorBase
---@field bAllowDescriptorChanges boolean
---@field InstanceDataPackerType TSubclassOf<UPCGInstanceDataPackerBase>
---@field InstanceDataPackerParameters UPCGInstanceDataPackerBase
---@field StaticMeshComponentPropertyOverrides TArray<FPCGObjectPropertyOverrideDescription>
---@field OutAttributeName FName
---@field bApplyMeshBoundsToPoints boolean
---@field TargetActor TSoftObjectPtr<AActor>
---@field PostProcessFunctionNames TArray<FName>
---@field bSynchronousLoad boolean
---@field bAllowMergeDifferentDataInSameInstancedComponents boolean
---@field bSilenceOverrideAttributeNotFoundErrors boolean
---@field bWarnOnIdenticalSpawn boolean
---@field bSetupCullingCells boolean
---@field CullingCellSize int32
local FPropertyBag_9b954df607b826a2 = {}



---@class FPropertyBag_9dc78755ad20cfe0
---@field ConverterClass TSubclassOf<UPCGDataViewConverterBase>
---@field ConverterParameters FInstancedStruct
---@field FilePath FFilePath
---@field bOverwriteExistingFile boolean
local FPropertyBag_9dc78755ad20cfe0 = {}



---@class FPropertyBag_9e4400328946e1a3
---@field TagsToAdd FString
---@field Prefix FString
---@field Suffix FString
---@field bIgnoreTagValueParsing boolean
---@field bTokenizeOnWhiteSpace boolean
local FPropertyBag_9e4400328946e1a3 = {}



---@class FPropertyBag_9f8ff637ef5513b
---@field RowName FName
---@field DataTable TSoftObjectPtr<UDataTable>
---@field bSynchronousLoad boolean
local FPropertyBag_9f8ff637ef5513b = {}



---@class FPropertyBag_9ffb189d4b8eed19
---@field InputSource1 FPCGAttributePropertyInputSelector
---@field OutputTarget FPCGAttributePropertyOutputSelector
---@field OutputDataFromPin FName
---@field DefaultValues FPCGDefaultValueContainer
local FPropertyBag_9ffb189d4b8eed19 = {}



---@class FPropertyBag_a1f169d31a10adb6
---@field Tag FName
---@field SortMethod EPCGSortMethod
local FPropertyBag_a1f169d31a10adb6 = {}



---@class FPropertyBag_a3e083017af516d6
---@field InRangeMin float
---@field InRangeMax float
---@field OutRangeMin float
---@field OutRangeMax float
---@field bExcludeValuesOutsideInputRange boolean
local FPropertyBag_a3e083017af516d6 = {}



---@class FPropertyBag_a3eef82052234cb0
---@field MinPointCount int32
---@field MaxPointCount int32
local FPropertyBag_a3eef82052234cb0 = {}



---@class FPropertyBag_a3ff5f195931872c
---@field bGetType boolean
---@field bGetDefaultValue boolean
local FPropertyBag_a3ff5f195931872c = {}



---@class FPropertyBag_a4580146f0ca4985
---@field SamplerParams FPCGSplineSamplerParams
local FPropertyBag_a4580146f0ca4985 = {}



---@class FPropertyBag_a61403fead887de
---@field bInvertFilter boolean
---@field SelectedIndices FString
local FPropertyBag_a61403fead887de = {}



---@class FPropertyBag_a63f10b5abba25ae
---@field InputType EPCGCreatePolygonInputType
---@field bUseHoleAttribute boolean
---@field HoleIndexAttribute FPCGAttributePropertyInputSelector
---@field bUsePolygonWidthAttribute boolean
---@field PolygonWidthAttribute FPCGAttributePropertyInputSelector
---@field OpenPolygonWidth double
---@field SplineMaxDiscretizationError double
---@field DefaultPolygonNormal FVector
---@field DefaultPolygonNormalBehavior EPCGCreatePolygonDefaultNormalBehavior
---@field JoinType EPCGPolygonJoinType
---@field EndType EPCGPolygonEndType
local FPropertyBag_a63f10b5abba25ae = {}



---@class FPropertyBag_a6cd48531f53af86
---@field bUseLowPin boolean
---@field bUseMediumPin boolean
---@field bUseHighPin boolean
---@field bUseEpicPin boolean
---@field bUseCinematicPin boolean
local FPropertyBag_a6cd48531f53af86 = {}



---@class FPropertyBag_a7b02e4e37c65218
---@field Operation EPCGMetadataBooleanOperation
---@field InputSource1 FPCGAttributePropertyInputSelector
---@field InputSource2 FPCGAttributePropertyInputSelector
---@field OutputTarget FPCGAttributePropertyOutputSelector
---@field OutputDataFromPin FName
---@field DefaultValues FPCGDefaultValueContainer
local FPropertyBag_a7b02e4e37c65218 = {}



---@class FPropertyBag_a85cd4e66cf760d4
---@field FromGrid uint32
---@field ToGrid uint32
---@field GenerationGrid uint32
---@field ResourceKey FString
---@field UpstreamPin TSoftObjectPtr<UPCGPin>
local FPropertyBag_a85cd4e66cf760d4 = {}



---@class FPropertyBag_a95dcc98d903cd76
---@field bSelectIndicesByInput boolean
---@field IndexSelectionAttribute FPCGAttributePropertyInputSelector
---@field SelectedIndices FString
---@field bOutputDiscardedElements boolean
---@field bInvertFilter boolean
local FPropertyBag_a95dcc98d903cd76 = {}



---@class FPropertyBag_a968015f31007080
---@field Tags TArray<FString>
local FPropertyBag_a968015f31007080 = {}



---@class FPropertyBag_a98ddf1b842b02a0
---@field bKeyAsAttribute boolean
---@field Key FName
---@field KeyAttribute FPCGAttributePropertyInputSelector
---@field ComparedValueAttribute FPCGAttributePropertyInputSelector
---@field bCriteriaAsInput boolean
---@field Criteria TArray<FPCGSelectGrammarCriterion>
---@field bCopyKeyForUnselectedGrammar boolean
---@field bRemapCriteriaAttributeNames boolean
---@field CriteriaAttributeNames FPCGSelectGrammarCriteriaAttributeNames
---@field OutputGrammarAttribute FPCGAttributePropertyOutputSelector
local FPropertyBag_a98ddf1b842b02a0 = {}



---@class FPropertyBag_aab150e43d27fe6e
---@field SelectedGrassTypes TArray<FName>
---@field bOverrideFromInput boolean
---@field GrassTypesAttribute FPCGAttributePropertyInputSelector
---@field bExcludeSelectedGrassTypes boolean
---@field bOutputDataForEachSelectedGrassType boolean
---@field bGenerateHeightMap boolean
---@field bOutputTextureArray boolean
---@field NumLandscapeComponentsGeneratedPerFrame int32
---@field bTagDataWithLandscapeGrassTypeAssetNames boolean
---@field bSkipReadbackToCPU boolean
local FPropertyBag_aab150e43d27fe6e = {}



---@class FPropertyBag_aae26e870b47492e
---@field Operation EPCGPolygonOffsetOperation
---@field bInheritMetadata boolean
---@field bUseOffsetFromInput boolean
---@field OffsetAttribute FPCGAttributePropertyInputSelector
---@field Offset double
---@field JoinType EPCGPolygonJoinType
local FPropertyBag_aae26e870b47492e = {}



---@class FPropertyBag_aae74d35e7e8858e
---@field MatchAndSetType TSubclassOf<UPCGMatchAndSetBase>
---@field MatchAndSetInstance UPCGMatchAndSetBase
---@field SetTarget FPCGAttributePropertyOutputSelector
---@field SetTargetType EPCGMetadataTypes
local FPropertyBag_aae74d35e7e8858e = {}



---@class FPropertyBag_ae69b44e0d6181d2
---@field Operation EPCGFilterByTagOperation
---@field Operator EPCGStringMatchingOperator
---@field SelectedTags FString
---@field bTokenizeOnWhiteSpace boolean
local FPropertyBag_ae69b44e0d6181d2 = {}



---@class FPropertyBag_aecfbc8ee222eb90
---@field PostSpawnFunctionNames TArray<FName>
---@field Option EPCGSpawnActorOption
---@field bForceDisableActorParsing boolean
---@field GenerationTrigger EPCGSpawnActorGenerationTrigger
---@field bInheritActorTags boolean
---@field TagsToAddOnActors TArray<FName>
---@field ActorLabel FString
---@field TemplateActor AActor
---@field SpawnedActorPropertyOverrideDescriptions TArray<FPCGObjectPropertyOverrideDescription>
---@field RootActor TSoftObjectPtr<AActor>
---@field AttachOptions EPCGAttachOptions
---@field bSpawnByAttribute boolean
---@field SpawnAttribute FName
---@field bWarnOnIdenticalSpawn boolean
---@field bDeleteActorsBeforeGeneration boolean
---@field DataLayerSettings FPCGDataLayerSettings
---@field HLODSettings FPCGHLODSettings
---@field TemplateActorClass TSubclassOf<AActor>
---@field bAllowTemplateActorEditing boolean
local FPropertyBag_aecfbc8ee222eb90 = {}



---@class FPropertyBag_aed0cf9f86ed619d
---@field Operation EPCGMetadataTrigOperation
---@field InputSource1 FPCGAttributePropertyInputSelector
---@field InputSource2 FPCGAttributePropertyInputSelector
---@field OutputTarget FPCGAttributePropertyOutputSelector
---@field OutputDataFromPin FName
---@field DefaultValues FPCGDefaultValueContainer
local FPropertyBag_aed0cf9f86ed619d = {}



---@class FPropertyBag_afde1709ee7e434f
---@field CollisionShape FPCGCollisionShape
---@field QueryParams FPCGWorldRayHitQueryParams
local FPropertyBag_afde1709ee7e434f = {}



---@class FPropertyBag_afe4441031e2c39e
---@field QueryParams FPCGWorldVolumetricQueryParams
local FPropertyBag_afe4441031e2c39e = {}



---@class FPropertyBag_b09c28924e6a1f8d
---@field Mode EPCGAttractMode
---@field AttractorIndexAttribute FPCGAttributePropertyInputSelector
---@field Distance double
---@field bRemoveUnattractedPoints boolean
---@field TargetAttribute FPCGAttributePropertyInputSelector
---@field bUseSourceWeight boolean
---@field SourceWeightAttribute FPCGAttributePropertyInputSelector
---@field bUseTargetWeight boolean
---@field TargetWeightAttribute FPCGAttributePropertyInputSelector
---@field Weight double
---@field SourceAndTargetAttributeMapping TMap<FPCGAttributePropertyInputSelector, FPCGAttributePropertyInputSelector>
---@field bOutputAttractIndex boolean
---@field OutputAttractIndexAttribute FPCGAttributePropertyOutputNoSourceSelector
local FPropertyBag_b09c28924e6a1f8d = {}



---@class FPropertyBag_b24e9abed0adac07
---@field bFuseColocatedControlPoints boolean
---@field ColocationDistanceThreshold double
---@field bUseSplineLocalSpace boolean
---@field FuseMode EPCGControlPointFuseMode
---@field bRemoveCollinearControlPoints boolean
---@field CollinearAngleThreshold double
---@field bUseRadians boolean
local FPropertyBag_b24e9abed0adac07 = {}



---@class FPropertyBag_b36a2ce3380ba1e
---@field SphereGeneration EPCGSphereGeneration
---@field CoordinateSpace EPCGCoordinateSpace
---@field PointOrientation EPCGSpherePointOrientation
---@field Origin FVector
---@field Radius double
---@field GeodesicSubdivisions int32
---@field Theta double
---@field Phi double
---@field LatitudinalSegments int32
---@field LongitudinalSegments int32
---@field SampleCount int32
---@field PoissonDistance double
---@field PoissonMaxAttempts int32
---@field LatitudinalStartAngle double
---@field LatitudinalEndAngle double
---@field LongitudinalStartAngle double
---@field LongitudinalEndAngle double
---@field Jitter double
---@field PointSteepness float
---@field bCullPointsOutsideVolume boolean
---@field PointLimit int32
local FPropertyBag_b36a2ce3380ba1e = {}



---@class FPropertyBag_b38dbf06a63b661a
---@field InputSource FPCGAttributePropertyInputSelector
---@field OutputTarget FPCGAttributePropertyOutputSelector
---@field OutputDataFromPin FName
---@field DefaultValues FPCGDefaultValueContainer
local FPropertyBag_b38dbf06a63b661a = {}



---@class FPropertyBag_b39a4f0ac399caf
---@field StaticMeshes TArray<TSoftObjectPtr<UStaticMesh>>
---@field bOverrideFromInput boolean
---@field MeshAttribute FPCGAttributePropertyInputSelector
local FPropertyBag_b39a4f0ac399caf = {}



---@class FPropertyBag_b3e1190dc871e406
---@field InputSource FPCGAttributePropertyInputSelector
---@field OutputTarget FPCGAttributePropertyOutputSelector
---@field bAlsoOutputClassPath boolean
---@field ClassPathOutputTarget FPCGAttributePropertyOutputSelector
---@field bSilenceClassNotFoundWarnings boolean
local FPropertyBag_b3e1190dc871e406 = {}



---@class FPropertyBag_b4156d0a21905ee1
---@field Mode EPCGGetExecutionContextMode
local FPropertyBag_b4156d0a21905ee1 = {}



---@class FPropertyBag_b48d97de84d126a9
---@field DirectionAttribute FPCGAttributePropertyInputSelector
---@field MagnitudeAttribute FPCGAttributePropertyInputSelector
local FPropertyBag_b48d97de84d126a9 = {}



---@class FPropertyBag_b557c01d3e8eb16b
---@field Mode EPCGSplitSplineMode
---@field CutDataBehavior EPCGSplitSplineDataBehavior
---@field bUseConstant boolean
---@field Constant double
---@field Attribute FPCGAttributePropertyInputSelector
---@field bShouldOutputOriginatingSplineIndex boolean
---@field OutputOriginatingSplineIndex FPCGAttributePropertyOutputSelector
local FPropertyBag_b557c01d3e8eb16b = {}



---@class FPropertyBag_b5961e51fcab90c3
---@field bAddTag boolean
---@field IndexTag FString
---@field bAddAttribute boolean
---@field IndexAttribute FPCGAttributePropertyOutputSelector
local FPropertyBag_b5961e51fcab90c3 = {}



---@class FPropertyBag_b632fd0b41731167
---@field PointsToCreate TArray<FPCGPoint>
---@field CoordinateSpace EPCGCoordinateSpace
---@field bCullPointsOutsideVolume boolean
local FPropertyBag_b632fd0b41731167 = {}



---@class FPropertyBag_b70b78351b4f9af
---@field SplineComponent TSubclassOf<USplineComponent>
---@field bSpawnComponentFromAttribute boolean
---@field SpawnComponentFromAttributeName FPCGAttributePropertyInputSelector
---@field TargetActor TSoftObjectPtr<AActor>
---@field TagsToAddOnComponents TArray<FName>
---@field PostProcessFunctionNames TArray<FName>
---@field PropertyOverrideDescriptions TArray<FPCGObjectPropertyOverrideDescription>
---@field bOutputSplineComponentReference boolean
---@field ComponentReferenceAttributeName FName
local FPropertyBag_b70b78351b4f9af = {}



---@class FPropertyBag_b7de9438dc05f9ef
---@field WaitTimeInSeconds double
---@field WaitTimeInEngineFrames int64
---@field WaitTimeInRenderFrames int64
---@field bEndWaitWhenAllConditionsAreMet boolean
local FPropertyBag_b7de9438dc05f9ef = {}



---@class FPropertyBag_ba9c6997f3e8022d
---@field AttributesTagsMapping TMap<FString, FPCGAttributePropertyOutputSelector>
---@field bDeleteInputsAfterOperation boolean
local FPropertyBag_ba9c6997f3e8022d = {}



---@class FPropertyBag_beefc4f8f9358076
---@field TemplateActor AActor
---@field AttachOptions EPCGAttachOptions
---@field RootActor TSoftObjectPtr<AActor>
---@field ActorLabel FString
---@field ActorPivot FTransform
---@field CommaSeparatedActorTags FString
---@field TagsToAddOnActor TArray<FName>
---@field PropertyOverrideDescriptions TArray<FPCGObjectPropertyOverrideDescription>
---@field PostProcessFunctionNames TArray<FName>
---@field DataLayerSettings FPCGDataLayerSettings
---@field HLODSettings FPCGHLODSettings
---@field bDeleteActorsBeforeGeneration boolean
---@field OverrideTemplateActorClass TSubclassOf<AActor>
---@field TemplateActorClass TSubclassOf<AActor>
---@field bAllowTemplateActorEditing boolean
local FPropertyBag_beefc4f8f9358076 = {}



---@class FPropertyBag_bfbe9ffc80588ac4
---@field OutputAttributeName FName
local FPropertyBag_bfbe9ffc80588ac4 = {}



---@class FPropertyBag_c0ad62c8bcda329f
---@field SearchDistance double
---@field bSetDistanceToAttribute boolean
---@field DistanceAttribute FName
---@field bSetAveragePositionToAttribute boolean
---@field AveragePositionAttribute FName
---@field SetDensity EPCGPointNeighborhoodDensityMode
---@field bSetAveragePosition boolean
---@field bSetAverageColor boolean
---@field bWeightedAverage boolean
local FPropertyBag_c0ad62c8bcda329f = {}



---@class FPropertyBag_c2bcf438e85a343e
---@field bSilenceSanitizedAttributeNameWarnings boolean
local FPropertyBag_c2bcf438e85a343e = {}



---@class FPropertyBag_c32b4faec253007b
---@field Properties FInstancedPropertyBag
---@field TargetMetadataDomain FName
local FPropertyBag_c32b4faec253007b = {}



---@class FPropertyBag_c398a72fbcd141f9
---@field AttributeTypes FPCGMetadataTypesConstantStruct
---@field OutputTarget FPCGAttributePropertyOutputNoSourceSelector
local FPropertyBag_c398a72fbcd141f9 = {}



---@class FPropertyBag_c62098a0608f9b28
---@field MeshAttribute FPCGAttributePropertyInputSelector
---@field bSilenceAttributeNotFoundErrors boolean
---@field bSynchronousLoad boolean
local FPropertyBag_c62098a0608f9b28 = {}



---@class FPropertyBag_c806f501e95423b1
---@field bMatchAttributeNamesWithPropertyNames boolean
---@field AttributeToConvert TMap<FPCGAttributePropertyInputSelector, FPCGAttributePropertyOutputSelector>
---@field bDeleteOriginalRemappedAttribute boolean
---@field bPassThroughEmptyAttributeSets boolean
local FPropertyBag_c806f501e95423b1 = {}



---@class FPropertyBag_cb45d19f9feda932
---@field ConverterClass TSubclassOf<UPCGDataViewConverterBase>
---@field ConverterParameters FInstancedStruct
local FPropertyBag_cb45d19f9feda932 = {}



---@class FPropertyBag_cc082b8b15b4cd34
---@field bOverrideFromInput boolean
---@field RenderTargets TArray<TSoftObjectPtr<UTextureRenderTarget2D>>
---@field RenderTargetAttribute FPCGAttributePropertyInputSelector
---@field bSynchronousLoad boolean
local FPropertyBag_cc082b8b15b4cd34 = {}



---@class FPropertyBag_d07743d61a7f97a3
---@field PropertyGuid FGuid
---@field PropertyName FName
---@field bSanitizeOutputAttributeName boolean
---@field StructExtractorBehavior EPCGStructExtractorBehavior
---@field ObjectExtractorBehavior EPCGObjectExtractorBehavior
---@field ContainerExtractorBehavior EPCGContainerExtractorBehavior
---@field bForceObjectAndStructExtraction boolean
local FPropertyBag_d07743d61a7f97a3 = {}



---@class FPropertyBag_d1153a48b5a41b7f
---@field bOutputToB boolean
local FPropertyBag_d1153a48b5a41b7f = {}



---@class FPropertyBag_d1acca68342fb4c0
---@field TargetAttribute FPCGAttributePropertyInputSelector
---@field MinThreshold FPCGAttributeFilterThresholdSettings
---@field MaxThreshold FPCGAttributeFilterThresholdSettings
---@field bWarnOnDataMissingAttribute boolean
---@field bGenerateOutputDataEvenIfEmpty boolean
---@field bHasSpatialToPointDeprecation boolean
local FPropertyBag_d1acca68342fb4c0 = {}



---@class FPropertyBag_d25d3983c6be9e33
---@field Mode EPCGBoundsModifierMode
---@field BoundsMin FVector
---@field BoundsMax FVector
---@field bAffectSteepness boolean
---@field Steepness float
local FPropertyBag_d25d3983c6be9e33 = {}



---@class FPropertyBag_d40c865579964553
---@field ElevationStart double
---@field ElevationEnd double
---@field ElevationIncrement double
---@field Resolution double
---@field bAddTagOnOutputForSameElevation boolean
---@field bProjectSurfaceNormal boolean
---@field bOutputAsSpline boolean
---@field bLinearSpline boolean
local FPropertyBag_d40c865579964553 = {}



---@class FPropertyBag_d56e68e3001c180b
---@field bExtrudeVectorAsAttribute boolean
---@field ExtrudeVector FVector
---@field ExtrudeVectorAttribute FPCGAttributePropertyInputSelector
---@field bExtraOutputAttributesOnDataDomain boolean
---@field bOutputSplineIndexAttribute boolean
---@field SplineIndexAttributeName FName
---@field bSilenceGrammarDoesNotFitErrors boolean
---@field bModuleInfoAsInput boolean
---@field ModulesInfo TArray<FPCGSubdivisionSubmodule>
---@field ModulesInfoAttributeNames FPCGSubdivisionModuleAttributeNames
---@field GrammarSelection FPCGGrammarSelection
---@field bUseSeedAttribute boolean
---@field SeedAttribute FPCGAttributePropertyInputSelector
---@field bForwardAttributesFromModulesInfo boolean
---@field SymbolAttributeName FName
---@field bOutputSizeAttribute boolean
---@field SizeAttributeName FName
---@field bOutputScalableAttribute boolean
---@field ScalableAttributeName FName
---@field bOutputDebugColorAttribute boolean
---@field DebugColorAttributeName FName
local FPropertyBag_d56e68e3001c180b = {}



---@class FPropertyBag_d7284ce990bdd56a
---@field Operation EPCGMetadataBitwiseOperation
---@field InputSource1 FPCGAttributePropertyInputSelector
---@field InputSource2 FPCGAttributePropertyInputSelector
---@field OutputTarget FPCGAttributePropertyOutputSelector
---@field OutputDataFromPin FName
---@field DefaultValues FPCGDefaultValueContainer
local FPropertyBag_d7284ce990bdd56a = {}



---@class FPropertyBag_d78d2021fcfd7d9b
---@field Texture TSoftObjectPtr<UTexture>
---@field Filter EPCGTextureFilter
---@field bSynchronousLoad boolean
local FPropertyBag_d78d2021fcfd7d9b = {}



---@class FPropertyBag_d93e93e6a03622d1
---@field SplitPosition float
---@field SplitAxis EPCGSplitAxis
local FPropertyBag_d93e93e6a03622d1 = {}



---@class FPropertyBag_d9ab2807ff1c79f6
---@field Ratio float
local FPropertyBag_d9ab2807ff1c79f6 = {}



---@class FPropertyBag_db2e12a25954f9c8
---@field Mesh TSoftObjectPtr<UObject>
---@field MeshPathAttributeName FName
---@field bSynchronousLoad boolean
local FPropertyBag_db2e12a25954f9c8 = {}



---@class FPropertyBag_dd29c83bf9a3a2b1
---@field bOutputWidth boolean
---@field WidthAttributeName FName
---@field bOutputHeight boolean
---@field HeightAttributeName FName
---@field bOutputNumMips boolean
---@field NumMipsAttributeName FName
---@field bOutputArraySize boolean
---@field ArraySizeAttributeName FName
---@field bOutputFormat boolean
---@field FormatAttributeName FName
---@field bOutputFormatIndex boolean
---@field FormatIndexAttributeName FName
---@field bOutputComputeFormat boolean
---@field ComputeFormatAttributeName FName
---@field bOutputComputeFormatIndex boolean
---@field ComputeFormatIndexAttributeName FName
local FPropertyBag_dd29c83bf9a3a2b1 = {}



---@class FPropertyBag_de6d241096c5fdb9
---@field RunSpeed double
---@field WalkSpeed double
local FPropertyBag_de6d241096c5fdb9 = {}



---@class FPropertyBag_de986d09ed7b8af2
---@field ToolTag FName
---@field DataInstance FName
local FPropertyBag_de986d09ed7b8af2 = {}



---@class FPropertyBag_df1d44e19769199b
---@field ArriveTangentAttributeName FName
---@field LeaveTangentAttributeName FName
---@field InterpTypeAttributeName FName
local FPropertyBag_df1d44e19769199b = {}



---@class FPropertyBag_e07cf61776f27fbb
---@field RigVMModel___SetTranslation_Item__Const FRigElementKey
---@field RigVMModel___SetTranslation_Space__Const ERigVMTransformSpace
---@field RigVMModel___SetTranslation_bInitial__Const boolean
---@field RigVMModel___GetTransform_2_Item__Const FRigElementKey
---@field RigVMModel___SetTranslation_Weight__Const float
---@field RigVMModel___SetTranslation_bPropagateToChildren__Const boolean
---@field RigVMModel___SetTranslation_1_Item__Const FRigElementKey
---@field RigVMModel___GetTransform_2_1_Item__Const FRigElementKey
---@field Hash4279761338____FootTrace_GetTransform_bInitial__Const boolean
---@field Hash4279761338____FootTrace_MathFloatAdd_B__Const float
---@field Hash4279761338____FootTrace_GetTransform_1_Item__Const FRigElementKey
---@field Hash4279761338____FootTrace_MathVectorAdd_B__Const FVector
---@field Hash4279761338____FootTrace_RigUnit_VisualDebugVectorItemSpace_1_Mode__Const ERigUnitVisualDebugPointMode
---@field Hash4279761338____FootTrace_RigUnit_VisualDebugVectorItemSpace_1_Color__Const FLinearColor
---@field Hash4279761338____FootTrace_RigUnit_VisualDebugVectorItemSpace_1_Thickness__Const float
---@field Hash4279761338____FootTrace_RigUnit_VisualDebugVectorItemSpace_1_Space__Const FRigElementKey
---@field Hash4279761338____FootTrace_RigUnit_VisualDebugVectorItemSpace_DebugDrawSettings__Const FRigVMDebugDrawSettings
---@field Hash4279761338____FootTrace_MathVectorSub_B__Const FVector
---@field Hash4279761338____FootTrace_SphereTraceByTraceChannel_TraceChannel__Const ETraceTypeQuery
---@field Hash4279761338____FootTrace_SphereTraceByTraceChannel_Radius__Const float
---@field RigVMModel___VariableNode_9_Value__Const double
---@field RigVMModel___AlphaInterp_Bias__Const float
---@field RigVMModel___AlphaInterp_InRange__Const FInputRange
---@field RigVMModel___AlphaInterp_InterpSpeedIncreasing__Const float
---@field RigVMModel___ModifyTransforms_ItemToModify__Const TArray<FRigUnit_ModifyTransforms_PerItem>
---@field RigVMModel___ModifyTransforms_Mode__Const EControlRigModifyBoneMode
---@field RigVMModel___ModifyTransforms_1_ItemToModify__Const TArray<FRigUnit_ModifyTransforms_PerItem>
---@field RigVMModel___ModifyTransforms_1_1_ItemToModify__Const TArray<FRigUnit_ModifyTransforms_PerItem>
---@field RigVMModel___PBIK_Root__Const FName
---@field RigVMModel___PBIK_Effectors__Const TArray<FPBIKEffector>
---@field RigVMModel___PBIK_BoneSettings__Const TArray<FPBIKBoneSetting>
---@field RigVMModel___PBIK_ExcludedBones__Const TArray<FName>
---@field RigVMModel___PBIK_Settings__Const FPBIKSolverSettings
---@field RigVMModel___PBIK_Debug__Const FPBIKDebug
local FPropertyBag_e07cf61776f27fbb = {}



---@class FPropertyBag_e2742f334930f269
---@field bSelectionAsInput boolean
---@field SelectionSources FString
---@field Selection FPCGDataViewSelection
local FPropertyBag_e2742f334930f269 = {}



---@class FPropertyBag_e4f9906d641a123e
---@field SearchDistance double
---@field bStartLocationsAsInput boolean
---@field StartLocationAttribute FPCGAttributePropertyInputSelector
---@field Start FVector
---@field bGoalLocationsAsInput boolean
---@field GoalLocationAttribute FPCGAttributePropertyInputSelector
---@field Goal FVector
---@field GoalMappingMode EPCGPathfindingGoalMappingMode
---@field HeuristicWeight double
---@field CostFunctionMode EPCGPathfindingCostFunctionMode
---@field CostAttribute FPCGAttributePropertyInputSelector
---@field MaximumFitnessPenaltyFactor double
---@field bUsePathTraces boolean
---@field PathTraceParams FPCGWorldRaycastQueryParams
---@field bAcceptPartialPath boolean
---@field bOutputAsSpline boolean
---@field SplineMode EPCGPathfindingSplineMode
---@field bCopyOriginatingPoints boolean
local FPropertyBag_e4f9906d641a123e = {}



---@class FPropertyBag_e635e0d71a89febd
---@field SpatialReferential EPCGAlignPointsSpatialReferential
---@field XAxis FPCGAlignPointsAxisSettings
---@field YAxis FPCGAlignPointsAxisSettings
---@field ZAxis FPCGAlignPointsAxisSettings
local FPropertyBag_e635e0d71a89febd = {}



---@class FPropertyBag_e6b63bb579f6c233
---@field Location FVector
local FPropertyBag_e6b63bb579f6c233 = {}



---@class FPropertyBag_e74ed5222fb2a7d0
---@field Operation EPCGClipPathOperation
---@field SplineMaxDiscretizationError double
local FPropertyBag_e74ed5222fb2a7d0 = {}



---@class FPropertyBag_e8094bb1a5522179
---@field bApplyToAttribute boolean
---@field AttributeName FName
---@field OffsetMin FVector
---@field OffsetMax FVector
---@field bAbsoluteOffset boolean
---@field RotationMin FRotator
---@field RotationMax FRotator
---@field bAbsoluteRotation boolean
---@field ScaleMin FVector
---@field ScaleMax FVector
---@field bAbsoluteScale boolean
---@field bUniformScale boolean
---@field bRecomputeSeed boolean
local FPropertyBag_e8094bb1a5522179 = {}



---@class FPropertyBag_e939df1307eba07
---@field Type EPCGSplineIntersectionType
---@field Output EPCGSplineIntersectionOutput
---@field bOutputSplineIndices boolean
---@field OriginatingSplineIndexAttribute FPCGAttributePropertyOutputNoSourceSelector
---@field IntersectingSplineIndexAttribute FPCGAttributePropertyOutputNoSourceSelector
---@field bOutputComplexIntersections boolean
---@field bOutputIntersectionType boolean
---@field IntersectionTypeAttribute FPCGAttributePropertyOutputNoSourceSelector
---@field DistanceThreshold double
---@field bUseBestFitBox boolean
local FPropertyBag_e939df1307eba07 = {}



---@class FPropertyBag_e9568734c49904bd
---@field Grammar FString
local FPropertyBag_e9568734c49904bd = {}



---@class FPropertyBag_eefd42f16e58fe4c
---@field Operation EPCGCopyAttributesOperation
---@field bCopyAllAttributes boolean
---@field bCopyAllDomains boolean
---@field MetadataDomainsMapping TMap<FName, FName>
---@field InputSource FPCGAttributePropertyInputSelector
---@field OutputTarget FPCGAttributePropertyOutputSelector
local FPropertyBag_eefd42f16e58fe4c = {}



---@class FPropertyBag_ef468a2140e0aaf7
---@field Mode EPCGCreateSplineMode
---@field bClosedLoop boolean
---@field bLinear boolean
---@field bApplyCustomTangents boolean
---@field ArriveTangentAttribute FName
---@field LeaveTangentAttribute FName
---@field bUseInterpTypeAttribute boolean
---@field InterpTypeAttribute FName
---@field TagsToAddOnComponents TArray<FName>
---@field TargetActor TSoftObjectPtr<AActor>
---@field PostProcessFunctionNames TArray<FName>
local FPropertyBag_ef468a2140e0aaf7 = {}



---@class FPropertyBag_f1270e388d51e240
---@field bOutputToAttribute boolean
---@field OutputAttribute FPCGAttributePropertySelector
---@field bOutputDistanceVector boolean
---@field bSetDensity boolean
---@field MaximumDistance double
---@field SourceShape PCGDistanceShape
---@field TargetShape PCGDistanceShape
---@field bCheckSourceAgainstRespectiveTarget boolean
local FPropertyBag_f1270e388d51e240 = {}



---@class FPropertyBag_f3500e9b892cc1a5
---@field InputSource FPCGAttributePropertyInputSelector
---@field OutputAttributeName FName
---@field Operation EPCGAttributeSelectOperation
---@field Axis EPCGAttributeSelectAxis
---@field CustomAxis FVector4
local FPropertyBag_f3500e9b892cc1a5 = {}



---@class FPropertyBag_f4a0b614a78584f
---@field Normal FVector
---@field Offset double
---@field Strength double
---@field DensityMode PCGNormalToDensityMode
local FPropertyBag_f4a0b614a78584f = {}



---@class FPropertyBag_f5e80300f2203a0d
---@field CollisionShape FPCGCollisionShape
---@field RaycastMode EPCGWorldRaycastMode
---@field OriginInputAttribute FPCGAttributePropertyInputSelector
---@field bOverrideRayDirections boolean
---@field RayDirection FVector
---@field RayDirectionAttribute FPCGAttributePropertyInputSelector
---@field EndPointAttribute FPCGAttributePropertyInputSelector
---@field bOverrideRayLengths boolean
---@field RayLength double
---@field RayLengthAttribute FPCGAttributePropertyInputSelector
---@field WorldQueryParams FPCGWorldRaycastQueryParams
---@field bKeepOriginalPointOnMiss boolean
---@field bUnbounded boolean
---@field bGetTextureCoordinates boolean
---@field TextureCoordinatesChannelIndex int32
---@field bGetNormals boolean
local FPropertyBag_f5e80300f2203a0d = {}



---@class FPropertyBag_f7f76fdda5186fb0
---@field SelectedTags FString
---@field ReplacedTags FString
---@field bTokenizeOnWhiteSpace boolean
local FPropertyBag_f7f76fdda5186fb0 = {}



---@class FPropertyBag_f8083bc55adab13d
---@field SamplingProperties FPCGLandscapeDataProps
---@field ActorSelector FPCGActorSelectorSettings
---@field ComponentSelector FPCGComponentSelectorSettings
---@field Mode EPCGGetDataFromActorMode
---@field bIgnorePCGGeneratedComponents boolean
---@field bAlsoOutputSinglePointData boolean
---@field bComponentsMustOverlapSelf boolean
---@field bGetDataOnAllGrids boolean
---@field AllowedGrids int32
---@field bMergeSinglePointData boolean
---@field ExpectedPins TArray<FName>
---@field PropertyName FName
---@field bAlwaysRequeryActors boolean
---@field bSilenceSanitizedAttributeNameWarnings boolean
---@field bSilenceReservedAttributeNameWarnings boolean
---@field bDisplayModeSettings boolean
local FPropertyBag_f8083bc55adab13d = {}



---@class FPropertyBag_f85dd706373c5330
---@field bUseInputB boolean
local FPropertyBag_f85dd706373c5330 = {}



---@class FPropertyBag_f922f1f1bcdcd51b
---@field ActorSelector FPCGActorSelectorSettings
---@field bSelectComponent boolean
---@field ComponentClass TSubclassOf<UActorComponent>
---@field bProcessAllComponents boolean
---@field bOutputComponentReference boolean
---@field PropertyName FName
---@field OutputAttributeName FPCGAttributePropertyOutputSelector
---@field bSanitizeOutputAttributeName boolean
---@field bOutputActorReference boolean
---@field bAlwaysRequeryActors boolean
---@field StructExtractorBehavior EPCGStructExtractorBehavior
---@field ObjectExtractorBehavior EPCGObjectExtractorBehavior
---@field ContainerExtractorBehavior EPCGContainerExtractorBehavior
---@field bForceObjectAndStructExtraction boolean
local FPropertyBag_f922f1f1bcdcd51b = {}



---@class FPropertyBag_f99e434daf64d4f4
---@field Algorithm EPCGClusterAlgorithm
---@field NumClusters int32
---@field ClusterAttribute FPCGAttributePropertyOutputNoSourceSelector
---@field MaxIterations int32
---@field Tolerance double
---@field bOutputFinalCentroids boolean
---@field bOutputFinalCentroidElementCount boolean
---@field FinalCentroidElementCountAttribute FPCGAttributePropertyOutputNoSourceSelector
local FPropertyBag_f99e434daf64d4f4 = {}



---@class FPropertyBag_f9e67a146339abb3
---@field Operation EPCGMetadataVectorOperation
---@field InputSource1 FPCGAttributePropertyInputSelector
---@field InputSource2 FPCGAttributePropertyInputSelector
---@field InputSource3 FPCGAttributePropertyInputSelector
---@field OutputTarget FPCGAttributePropertyOutputSelector
---@field OutputDataFromPin FName
---@field DefaultValues FPCGDefaultValueContainer
local FPropertyBag_f9e67a146339abb3 = {}



---@class FPropertyBag_fad6a9f63cec5b90
---@field Operator EPCGAttributeFilterOperator
---@field TargetAttribute FPCGAttributePropertyInputSelector
---@field bUseConstantThreshold boolean
---@field ThresholdAttribute FPCGAttributePropertyInputSelector
---@field bUseSpatialQuery boolean
---@field bFilterEachInputWithEachFilterDataRespectively boolean
---@field AttributeTypes FPCGMetadataTypesConstantStruct
---@field bWarnOnDataMissingAttribute boolean
---@field bGenerateOutputDataEvenIfEmpty boolean
---@field bHasSpatialToPointDeprecation boolean
local FPropertyBag_fad6a9f63cec5b90 = {}



---@class FPropertyBag_fcfa315df0499489
---@field FilterMode EPCGFilterByAttributeMode
---@field Attribute FName
---@field MetadataDomain FName
---@field Operator EPCGStringMatchingOperator
---@field bIgnoreProperties boolean
---@field FilterByValueMode EPCGFilterByAttributeValueMode
---@field TargetAttribute FPCGAttributePropertyInputSelector
---@field FilterOperator EPCGAttributeFilterOperator
---@field Threshold FPCGFilterByAttributeThresholdSettings
---@field MinThreshold FPCGFilterByAttributeThresholdSettingsRange
---@field MaxThreshold FPCGFilterByAttributeThresholdSettingsRange
local FPropertyBag_fcfa315df0499489 = {}



