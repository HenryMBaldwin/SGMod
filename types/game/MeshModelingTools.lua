---@meta

---@class FBrushToolRadius
---@field SizeType EBrushToolSizeType
---@field AdaptiveSize float
---@field WorldRadius float
---@field bToolSupportsPressureSensitivity boolean
---@field bEnablePressureSensitivity boolean
local FBrushToolRadius = {}



---@class FPerlinLayerProperties
---@field Frequency float
---@field Intensity float
local FPerlinLayerProperties = {}



---@class UAddArrowPrimitiveTool : UAddPrimitiveTool
local UAddArrowPrimitiveTool = {}


---@class UAddBoxPrimitiveTool : UAddPrimitiveTool
local UAddBoxPrimitiveTool = {}


---@class UAddCapsulePrimitiveTool : UAddPrimitiveTool
local UAddCapsulePrimitiveTool = {}


---@class UAddConePrimitiveTool : UAddPrimitiveTool
local UAddConePrimitiveTool = {}


---@class UAddCylinderPrimitiveTool : UAddPrimitiveTool
local UAddCylinderPrimitiveTool = {}


---@class UAddDiscPrimitiveTool : UAddPrimitiveTool
local UAddDiscPrimitiveTool = {}


---@class UAddPrimitiveTool : USingleClickTool
---@field OutputTypeProperties UCreateMeshObjectTypeProperties
---@field ShapeSettings UProceduralShapeToolProperties
---@field MaterialProperties UNewMeshMaterialProperties
---@field PreviewMesh UPreviewMesh
---@field Gizmo UCombinedTransformGizmo
---@field DragAlignmentMechanic UDragAlignmentMechanic
---@field AssetName FString
local UAddPrimitiveTool = {}



---@class UAddPrimitiveToolBuilder : UInteractiveToolBuilder
local UAddPrimitiveToolBuilder = {}


---@class UAddRectanglePrimitiveTool : UAddPrimitiveTool
local UAddRectanglePrimitiveTool = {}


---@class UAddSpherePrimitiveTool : UAddPrimitiveTool
local UAddSpherePrimitiveTool = {}


---@class UAddStairsPrimitiveTool : UAddPrimitiveTool
local UAddStairsPrimitiveTool = {}


---@class UAddTorusPrimitiveTool : UAddPrimitiveTool
local UAddTorusPrimitiveTool = {}


---@class UBaseKelvinletBrushOpProps : UMeshSculptBrushOpProps
---@field Stiffness float
---@field Incompressiblity float
---@field BrushSteps int32
local UBaseKelvinletBrushOpProps = {}



---@class UBasePlaneBrushOpProps : UMeshSculptBrushOpProps
local UBasePlaneBrushOpProps = {}


---@class UBaseSmoothBrushOpProps : UMeshSculptBrushOpProps
local UBaseSmoothBrushOpProps = {}


---@class UBrushRemeshProperties : URemeshProperties
---@field bEnableRemeshing boolean
---@field TriangleSize int32
---@field PreserveDetail int32
---@field Iterations int32
local UBrushRemeshProperties = {}



---@class UCSGMeshesTool : UBaseCreateFromSelectedTool
---@field CSGProperties UCSGMeshesToolProperties
---@field TrimProperties UTrimMeshesToolProperties
---@field OriginalMeshPreviews TArray<UPreviewMesh>
---@field PreviewsGhostMaterial UMaterialInstanceDynamic
---@field DrawnLineSet ULineSetComponent
local UCSGMeshesTool = {}



---@class UCSGMeshesToolBuilder : UBaseCreateFromSelectedToolBuilder
local UCSGMeshesToolBuilder = {}


---@class UCSGMeshesToolProperties : UInteractiveToolPropertySet
---@field Operation ECSGOperation
---@field bTryFixHoles boolean
---@field bTryCollapseEdges boolean
---@field WindingThreshold float
---@field bShowNewBoundaries boolean
---@field bShowSubtractedMesh boolean
---@field SubtractedMeshOpacity float
---@field SubtractedMeshColor FLinearColor
---@field bUseFirstMeshMaterials boolean
local UCSGMeshesToolProperties = {}



---@class UCombineMeshesTool : UMultiSelectionMeshEditingTool
---@field BasicProperties UCombineMeshesToolProperties
---@field OutputTypeProperties UCreateMeshObjectTypeProperties
---@field HandleSourceProperties UOnAcceptHandleSourcesPropertiesBase
local UCombineMeshesTool = {}



---@class UCombineMeshesToolBuilder : UMultiSelectionMeshEditingToolBuilder
local UCombineMeshesToolBuilder = {}


---@class UCombineMeshesToolProperties : UInteractiveToolPropertySet
---@field bIsDuplicateMode boolean
---@field OutputWriteTo EBaseCreateFromSelectedTargetType
---@field OutputNewName FString
---@field OutputExistingName FString
local UCombineMeshesToolProperties = {}



---@class UConvertToPolygonsOperatorFactory : UObject
---@field ConvertToPolygonsTool UConvertToPolygonsTool
local UConvertToPolygonsOperatorFactory = {}



---@class UConvertToPolygonsTool : USingleTargetWithSelectionTool
---@field Settings UConvertToPolygonsToolProperties
---@field CopyFromLayerProperties UPolygroupLayersProperties
---@field PreviewCompute UMeshOpPreviewWithBackgroundCompute
---@field PreviewGeometry UPreviewGeometry
---@field UnmodifiedAreaPreviewMesh UPreviewMesh
local UConvertToPolygonsTool = {}



---@class UConvertToPolygonsToolBuilder : USingleTargetWithSelectionToolBuilder
local UConvertToPolygonsToolBuilder = {}


---@class UConvertToPolygonsToolProperties : UInteractiveToolPropertySet
---@field ConversionMode EConvertToPolygonsMode
---@field AngleTolerance float
---@field bUseAverageGroupNormal boolean
---@field NumPoints int32
---@field bSplitExisting boolean
---@field bNormalWeighted boolean
---@field NormalWeighting float
---@field QuadAdjacencyWeight float
---@field QuadMetricClamp float
---@field QuadSearchRounds int32
---@field bRespectUVSeams boolean
---@field bRespectHardNormals boolean
---@field MinGroupSize int32
---@field bShowGroupColors boolean
---@field bCalculateNormals boolean
---@field GroupLayer FName
---@field OptionsList TArray<FString>
---@field bShowNewLayerName boolean
---@field NewLayerName FString
---@field LayerType EPerTriangleAttributeType
local UConvertToPolygonsToolProperties = {}

function UConvertToPolygonsToolProperties:GetGroupOptionsList() end


---@class UCutMeshWithMeshTool : UBaseCreateFromSelectedTool
---@field CutProperties UCutMeshWithMeshToolProperties
---@field IntersectPreviewMesh UPreviewMesh
---@field DrawnLineSet ULineSetComponent
local UCutMeshWithMeshTool = {}



---@class UCutMeshWithMeshToolBuilder : UBaseCreateFromSelectedToolBuilder
local UCutMeshWithMeshToolBuilder = {}


---@class UCutMeshWithMeshToolProperties : UInteractiveToolPropertySet
---@field bTryFixHoles boolean
---@field bTryCollapseEdges boolean
---@field WindingThreshold float
---@field bShowNewBoundaries boolean
---@field bUseFirstMeshMaterials boolean
local UCutMeshWithMeshToolProperties = {}



---@class UDeformMeshPolygonsTool : UMeshSurfacePointTool
---@field PreviewMeshActor AInternalToolFrameworkActor
---@field DynamicMeshComponent UDynamicMeshComponent
---@field TransformProps UDeformMeshPolygonsTransformProperties
local UDeformMeshPolygonsTool = {}



---@class UDeformMeshPolygonsToolBuilder : UMeshSurfacePointMeshEditingToolBuilder
local UDeformMeshPolygonsToolBuilder = {}


---@class UDeformMeshPolygonsTransformProperties : UInteractiveToolPropertySet
---@field DeformationStrategy EGroupTopologyDeformationStrategy
---@field TransformMode EQuickTransformerMode
---@field bSelectFaces boolean
---@field bSelectEdges boolean
---@field bSelectVertices boolean
---@field bShowWireframe boolean
---@field SelectedWeightScheme EWeightScheme
---@field HandleWeight double
---@field bPostFixHandles boolean
local UDeformMeshPolygonsTransformProperties = {}



---@class UDeleteGeometrySelectionCommand : UGeometrySelectionEditCommand
local UDeleteGeometrySelectionCommand = {}


---@class UDiffusionSmoothProperties : UInteractiveToolPropertySet
---@field SmoothingPerStep float
---@field Steps int32
---@field bPreserveUVs boolean
local UDiffusionSmoothProperties = {}



---@class UDisconnectGeometrySelectionCommand : UGeometrySelectionEditCommand
local UDisconnectGeometrySelectionCommand = {}


---@class UDisplaceMeshCommonProperties : UInteractiveToolPropertySet
---@field DisplacementType EDisplaceMeshToolDisplaceType
---@field DisplaceIntensity float
---@field RandomSeed int32
---@field SubdivisionType EDisplaceMeshToolSubdivisionType
---@field Subdivisions int32
---@field WeightMap FName
---@field WeightMapsList TArray<FString>
---@field bInvertWeightMap boolean
---@field bShowWireframe boolean
---@field bDisableSizeWarning boolean
local UDisplaceMeshCommonProperties = {}

function UDisplaceMeshCommonProperties:GetWeightMapsFunc() end


---@class UDisplaceMeshDirectionalFilterProperties : UInteractiveToolPropertySet
---@field bEnableFilter boolean
---@field FilterDirection FVector
---@field FilterWidth float
local UDisplaceMeshDirectionalFilterProperties = {}



---@class UDisplaceMeshPerlinNoiseProperties : UInteractiveToolPropertySet
---@field PerlinLayerProperties TArray<FPerlinLayerProperties>
local UDisplaceMeshPerlinNoiseProperties = {}



---@class UDisplaceMeshSineWaveProperties : UInteractiveToolPropertySet
---@field SineWaveFrequency float
---@field SineWavePhaseShift float
---@field SineWaveDirection FVector
local UDisplaceMeshSineWaveProperties = {}



---@class UDisplaceMeshTextureMapProperties : UInteractiveToolPropertySet
---@field DisplacementMap UTexture2D
---@field Channel EDisplaceMeshToolChannelType
---@field DisplacementMapBaseValue float
---@field UVScale FVector2D
---@field UVOffset FVector2D
---@field bApplyAdjustmentCurve boolean
---@field AdjustmentCurve UCurveFloat
---@field bRecalcNormals boolean
local UDisplaceMeshTextureMapProperties = {}



---@class UDisplaceMeshTool : USingleTargetWithSelectionTool
---@field CommonProperties UDisplaceMeshCommonProperties
---@field DirectionalFilterProperties UDisplaceMeshDirectionalFilterProperties
---@field TextureMapProperties UDisplaceMeshTextureMapProperties
---@field NoiseProperties UDisplaceMeshPerlinNoiseProperties
---@field SineWaveProperties UDisplaceMeshSineWaveProperties
---@field SelectiveTessellationProperties USelectiveTessellationProperties
---@field ActiveContrastCurveTarget UCurveFloat
---@field MeshStatistics UMeshStatisticsProperties
---@field PreviewMeshActor AInternalToolFrameworkActor
---@field DynamicMeshComponent UDynamicMeshComponent
local UDisplaceMeshTool = {}



---@class UDisplaceMeshToolBuilder : USingleTargetWithSelectionToolBuilder
local UDisplaceMeshToolBuilder = {}


---@class UDrawAndRevolveTool : UInteractiveTool
---@field ControlPointsMechanic UCurveControlPointsMechanic
---@field PlaneMechanic UConstructionPlaneMechanic
---@field OutputTypeProperties UCreateMeshObjectTypeProperties
---@field Settings URevolveToolProperties
---@field MaterialProperties UNewMeshMaterialProperties
---@field Preview UMeshOpPreviewWithBackgroundCompute
local UDrawAndRevolveTool = {}



---@class UDrawAndRevolveToolBuilder : UInteractiveToolBuilder
local UDrawAndRevolveToolBuilder = {}


---@class UDrawPolygonTool : UInteractiveTool
---@field OutputTypeProperties UCreateMeshObjectTypeProperties
---@field PolygonProperties UDrawPolygonToolStandardProperties
---@field SnapProperties UDrawPolygonToolSnapProperties
---@field MaterialProperties UNewMeshMaterialProperties
---@field PreviewMesh UPreviewMesh
---@field HeightMechanic UPlaneDistanceFromHitMechanic
---@field DragAlignmentMechanic UDragAlignmentMechanic
---@field PlaneMechanic UConstructionPlaneMechanic
local UDrawPolygonTool = {}



---@class UDrawPolygonToolBuilder : UInteractiveToolBuilder
local UDrawPolygonToolBuilder = {}


---@class UDrawPolygonToolSnapProperties : UInteractiveToolPropertySet
---@field bEnableSnapping boolean
---@field bSnapToWorldGrid boolean
---@field bSnapToVertices boolean
---@field bSnapToEdges boolean
---@field bSnapToAxes boolean
---@field bSnapToLengths boolean
---@field bSnapToSurfaces boolean
---@field SnapToSurfacesOffset float
local UDrawPolygonToolSnapProperties = {}



---@class UDrawPolygonToolStandardProperties : UInteractiveToolPropertySet
---@field PolygonDrawMode EDrawPolygonDrawMode
---@field bAllowSelfIntersections boolean
---@field FeatureSizeRatio float
---@field RadialSlices int32
---@field Distance float
---@field bShowGridGizmo boolean
---@field ExtrudeMode EDrawPolygonExtrudeMode
---@field ExtrudeHeight float
local UDrawPolygonToolStandardProperties = {}



---@class UDynamicMeshBrushProperties : UInteractiveToolPropertySet
---@field BrushSize FBrushToolRadius
---@field BrushFalloffAmount float
---@field Depth float
---@field bHitBackFaces boolean
local UDynamicMeshBrushProperties = {}



---@class UDynamicMeshBrushSculptProperties : UInteractiveToolPropertySet
---@field bIsRemeshingEnabled boolean
---@field PrimaryBrushType EDynamicMeshSculptBrushType
---@field PrimaryBrushSpeed float
---@field bPreserveUVFlow boolean
---@field bFreezeTarget boolean
---@field SmoothBrushSpeed float
---@field bDetailPreservingSmooth boolean
local UDynamicMeshBrushSculptProperties = {}



---@class UDynamicMeshBrushTool : UBaseBrushTool
---@field PreviewMesh UPreviewMesh
local UDynamicMeshBrushTool = {}



---@class UDynamicMeshSculptTool : UMeshSurfacePointTool
---@field BrushProperties UDynamicMeshBrushProperties
---@field SculptProperties UDynamicMeshBrushSculptProperties
---@field SculptMaxBrushProperties USculptMaxBrushProperties
---@field KelvinBrushProperties UKelvinBrushProperties
---@field RemeshProperties UBrushRemeshProperties
---@field GizmoProperties UFixedPlaneBrushProperties
---@field ViewProperties UMeshEditingViewProperties
---@field SculptToolActions UDynamicSculptToolActions
---@field BrushIndicator UBrushStampIndicator
---@field BrushIndicatorMaterial UMaterialInstanceDynamic
---@field BrushIndicatorMesh UPreviewMesh
---@field PreviewMeshActor AInternalToolFrameworkActor
---@field DynamicMeshComponent UOctreeDynamicMeshComponent
---@field ActiveOverrideMaterial UMaterialInstanceDynamic
---@field PlaneTransformGizmo UCombinedTransformGizmo
---@field PlaneTransformProxy UTransformProxy
local UDynamicMeshSculptTool = {}



---@class UDynamicMeshSculptToolBuilder : UMeshSurfacePointMeshEditingToolBuilder
local UDynamicMeshSculptToolBuilder = {}


---@class UDynamicSculptToolActions : UInteractiveToolPropertySet
local UDynamicSculptToolActions = {}

function UDynamicSculptToolActions:DiscardAttributes() end


---@class UEdgeLoopInsertionProperties : UInteractiveToolPropertySet
---@field PositionMode EEdgeLoopPositioningMode
---@field InsertionMode EEdgeLoopInsertionMode
---@field NumLoops int32
---@field ProportionOffset double
---@field DistanceOffset double
---@field bInteractive boolean
---@field bFlipOffsetDirection boolean
---@field bHighlightProblemGroups boolean
---@field VertexTolerance double
local UEdgeLoopInsertionProperties = {}



---@class UEditMeshPolygonsActionModeToolBuilder : UEditMeshPolygonsToolBuilder
local UEditMeshPolygonsActionModeToolBuilder = {}


---@class UEditMeshPolygonsSelectionModeToolBuilder : UEditMeshPolygonsToolBuilder
local UEditMeshPolygonsSelectionModeToolBuilder = {}


---@class UEditMeshPolygonsTool : USingleTargetWithSelectionTool
---@field Preview UMeshOpPreviewWithBackgroundCompute
---@field CommonProps UPolyEditCommonProperties
---@field EditActions UEditMeshPolygonsToolActions
---@field EditActions_Triangles UEditMeshPolygonsToolActions_Triangles
---@field EditEdgeActions UEditMeshPolygonsToolEdgeActions
---@field EditEdgeActions_Triangles UEditMeshPolygonsToolEdgeActions_Triangles
---@field EditUVActions UEditMeshPolygonsToolUVActions
---@field TopologyProperties UPolyEditTopologyProperties
---@field ExtrudeActivity UPolyEditExtrudeActivity
---@field InsetOutsetActivity UPolyEditInsetOutsetActivity
---@field CutFacesActivity UPolyEditCutFacesActivity
---@field PlanarProjectionUVActivity UPolyEditPlanarProjectionUVActivity
---@field InsertEdgeActivity UPolyEditInsertEdgeActivity
---@field InsertEdgeLoopActivity UPolyEditInsertEdgeLoopActivity
---@field BevelEdgeActivity UPolyEditBevelEdgeActivity
---@field ExtrudeEdgeActivity UPolyEditExtrudeEdgeActivity
---@field ActivityContext UPolyEditActivityContext
---@field SelectionMechanic UPolygonSelectionMechanic
---@field DragAlignmentMechanic UDragAlignmentMechanic
---@field TransformGizmo UCombinedTransformGizmo
---@field TransformProxy UTransformProxy
local UEditMeshPolygonsTool = {}



---@class UEditMeshPolygonsToolActionPropertySet : UInteractiveToolPropertySet
local UEditMeshPolygonsToolActionPropertySet = {}


---@class UEditMeshPolygonsToolActions : UEditMeshPolygonsToolActionPropertySet
local UEditMeshPolygonsToolActions = {}

function UEditMeshPolygonsToolActions:SimplifyByGroups() end
function UEditMeshPolygonsToolActions:Retriangulate() end
function UEditMeshPolygonsToolActions:RecalcNormals() end
function UEditMeshPolygonsToolActions:PushPull() end
function UEditMeshPolygonsToolActions:Outset() end
function UEditMeshPolygonsToolActions:Offset() end
function UEditMeshPolygonsToolActions:Merge() end
function UEditMeshPolygonsToolActions:Inset() end
function UEditMeshPolygonsToolActions:InsertEdgeLoop() end
function UEditMeshPolygonsToolActions:InsertEdge() end
function UEditMeshPolygonsToolActions:Flip() end
function UEditMeshPolygonsToolActions:Extrude() end
function UEditMeshPolygonsToolActions:Duplicate() end
function UEditMeshPolygonsToolActions:Disconnect() end
function UEditMeshPolygonsToolActions:Delete() end
function UEditMeshPolygonsToolActions:Decompose() end
function UEditMeshPolygonsToolActions:CutFaces() end
function UEditMeshPolygonsToolActions:Bevel() end


---@class UEditMeshPolygonsToolActions_Triangles : UEditMeshPolygonsToolActionPropertySet
local UEditMeshPolygonsToolActions_Triangles = {}

function UEditMeshPolygonsToolActions_Triangles:RecalcNormals() end
function UEditMeshPolygonsToolActions_Triangles:PushPull() end
function UEditMeshPolygonsToolActions_Triangles:Poke() end
function UEditMeshPolygonsToolActions_Triangles:Outset() end
function UEditMeshPolygonsToolActions_Triangles:Offset() end
function UEditMeshPolygonsToolActions_Triangles:Inset() end
function UEditMeshPolygonsToolActions_Triangles:Flip() end
function UEditMeshPolygonsToolActions_Triangles:Extrude() end
function UEditMeshPolygonsToolActions_Triangles:Duplicate() end
function UEditMeshPolygonsToolActions_Triangles:Disconnect() end
function UEditMeshPolygonsToolActions_Triangles:Delete() end
function UEditMeshPolygonsToolActions_Triangles:CutFaces() end


---@class UEditMeshPolygonsToolBuilder : USingleTargetWithSelectionToolBuilder
local UEditMeshPolygonsToolBuilder = {}


---@class UEditMeshPolygonsToolEdgeActions : UEditMeshPolygonsToolActionPropertySet
local UEditMeshPolygonsToolEdgeActions = {}

function UEditMeshPolygonsToolEdgeActions:WeldCentered() end
function UEditMeshPolygonsToolEdgeActions:Weld() end
function UEditMeshPolygonsToolEdgeActions:Straighten() end
function UEditMeshPolygonsToolEdgeActions:Simplify() end
function UEditMeshPolygonsToolEdgeActions:FillHole() end
function UEditMeshPolygonsToolEdgeActions:Extrude() end
function UEditMeshPolygonsToolEdgeActions:DeleteEdge() end
function UEditMeshPolygonsToolEdgeActions:Collapse() end
function UEditMeshPolygonsToolEdgeActions:Bridge() end
function UEditMeshPolygonsToolEdgeActions:Bevel() end


---@class UEditMeshPolygonsToolEdgeActions_Triangles : UEditMeshPolygonsToolActionPropertySet
local UEditMeshPolygonsToolEdgeActions_Triangles = {}

function UEditMeshPolygonsToolEdgeActions_Triangles:WeldCentered() end
function UEditMeshPolygonsToolEdgeActions_Triangles:Weld() end
function UEditMeshPolygonsToolEdgeActions_Triangles:Split() end
function UEditMeshPolygonsToolEdgeActions_Triangles:Flip() end
function UEditMeshPolygonsToolEdgeActions_Triangles:FillHole() end
function UEditMeshPolygonsToolEdgeActions_Triangles:Extrude() end
function UEditMeshPolygonsToolEdgeActions_Triangles:Collapse() end
function UEditMeshPolygonsToolEdgeActions_Triangles:Bridge() end


---@class UEditMeshPolygonsToolUVActions : UEditMeshPolygonsToolActionPropertySet
local UEditMeshPolygonsToolUVActions = {}

function UEditMeshPolygonsToolUVActions:PlanarProjection() end


---@class UEraseBrushOpProps : UMeshSculptBrushOpProps
---@field Strength float
---@field Falloff float
local UEraseBrushOpProps = {}



---@class UEraseSculptLayerBrushOpProps : UMeshSculptBrushOpProps
---@field Strength float
---@field Falloff float
local UEraseSculptLayerBrushOpProps = {}



---@class UExistingMeshMaterialProperties : UInteractiveToolPropertySet
---@field MaterialMode ESetMeshMaterialMode
---@field CheckerDensity float
---@field OverrideMaterial UMaterialInterface
---@field UVChannel FString
---@field UVChannelNamesList TArray<FString>
---@field CheckerMaterial UMaterialInstanceDynamic
local UExistingMeshMaterialProperties = {}

function UExistingMeshMaterialProperties:GetUVChannelNamesFunc() end


---@class UFixedPlaneBrushOpProps : UBasePlaneBrushOpProps
---@field Strength float
---@field Falloff float
---@field WhichSide EPlaneBrushSideMode
local UFixedPlaneBrushOpProps = {}



---@class UFixedPlaneBrushProperties : UInteractiveToolPropertySet
---@field bPropertySetEnabled boolean
---@field bShowGizmo boolean
---@field position FVector
---@field Rotation FQuat
local UFixedPlaneBrushProperties = {}



---@class UFlattenBrushOpProps : UMeshSculptBrushOpProps
---@field Strength float
---@field Falloff float
---@field WhichSide EPlaneBrushSideMode
local UFlattenBrushOpProps = {}



---@class UGroupEdgeInsertionProperties : UInteractiveToolPropertySet
---@field InsertionMode EGroupEdgeInsertionMode
---@field bContinuousInsertion boolean
---@field VertexTolerance double
local UGroupEdgeInsertionProperties = {}



---@class UGroupEraseBrushOpProps : UMeshSculptBrushOpProps
---@field Group int32
---@field bOnlyEraseCurrent boolean
local UGroupEraseBrushOpProps = {}



---@class UGroupPaintBrushFilterProperties : UInteractiveToolPropertySet
---@field PrimaryBrushType EMeshGroupPaintBrushType
---@field SubToolType EMeshGroupPaintInteractionType
---@field BrushSize float
---@field BrushAreaMode EMeshGroupPaintBrushAreaType
---@field bHitBackFaces boolean
---@field SetGroup int32
---@field SetLabel FName
---@field bOnlySetUngrouped boolean
---@field EraseGroup int32
---@field EraseLabel FName
---@field bOnlyEraseCurrent boolean
---@field AngleThreshold float
---@field bUVSeams boolean
---@field bNormalSeams boolean
---@field VisibilityFilter EMeshGroupPaintVisibilityType
---@field MinTriVertCount int32
---@field bShowHitGroup boolean
---@field bShowAllGroups boolean
---@field bPaintingLabels boolean
local UGroupPaintBrushFilterProperties = {}



---@class UGroupPaintBrushOpProps : UMeshSculptBrushOpProps
---@field Group int32
---@field bOnlyPaintUngrouped boolean
local UGroupPaintBrushOpProps = {}



---@class UHoleFillOperatorFactory : UObject
---@field FillTool UHoleFillTool
local UHoleFillOperatorFactory = {}



---@class UHoleFillStatisticsProperties : UInteractiveToolPropertySet
---@field InitialHoles FString
---@field SelectedHoles FString
---@field SuccessfulFills FString
---@field FailedFills FString
---@field RemainingHoles FString
local UHoleFillStatisticsProperties = {}



---@class UHoleFillTool : USingleSelectionMeshEditingTool
---@field SmoothHoleFillProperties USmoothHoleFillProperties
---@field Properties UHoleFillToolProperties
---@field Actions UHoleFillToolActions
---@field Statistics UHoleFillStatisticsProperties
---@field Preview UMeshOpPreviewWithBackgroundCompute
---@field SelectionMechanic UBoundarySelectionMechanic
local UHoleFillTool = {}



---@class UHoleFillToolActions : UInteractiveToolPropertySet
local UHoleFillToolActions = {}

function UHoleFillToolActions:SelectAll() end
function UHoleFillToolActions:Clear() end


---@class UHoleFillToolBuilder : USingleSelectionMeshEditingToolBuilder
local UHoleFillToolBuilder = {}


---@class UHoleFillToolProperties : UInteractiveToolPropertySet
---@field FillType EHoleFillOpFillType
---@field bRemoveIsolatedTriangles boolean
---@field bQuickFillSmallHoles boolean
local UHoleFillToolProperties = {}



---@class UImplicitOffsetProperties : UInteractiveToolPropertySet
---@field Smoothness float
---@field bPreserveUVs boolean
local UImplicitOffsetProperties = {}



---@class UImplicitSmoothProperties : UInteractiveToolPropertySet
---@field SmoothSpeed float
---@field Smoothness float
---@field bPreserveUVs boolean
---@field VolumeCorrection float
local UImplicitSmoothProperties = {}



---@class UInflateBrushOpProps : UMeshSculptBrushOpProps
---@field Strength float
---@field Falloff float
local UInflateBrushOpProps = {}



---@class UIterativeOffsetProperties : UInteractiveToolPropertySet
---@field Steps int32
---@field bOffsetBoundaries boolean
---@field SmoothingPerStep float
---@field bReprojectSmooth boolean
local UIterativeOffsetProperties = {}



---@class UIterativeSmoothProperties : UInteractiveToolPropertySet
---@field SmoothingPerStep float
---@field Steps int32
---@field bSmoothBoundary boolean
local UIterativeSmoothProperties = {}



---@class UKelvinBrushProperties : UInteractiveToolPropertySet
---@field FalloffDistance float
---@field Stiffness float
---@field Incompressiblity float
---@field BrushSteps int32
local UKelvinBrushProperties = {}



---@class ULatticeDeformerOperatorFactory : UObject
---@field LatticeDeformerTool ULatticeDeformerTool
local ULatticeDeformerOperatorFactory = {}



---@class ULatticeDeformerTool : UMultiTargetWithSelectionTool
---@field ControlPointsMechanic ULatticeControlPointsMechanic
---@field Settings ULatticeDeformerToolProperties
---@field Preview UMeshOpPreviewWithBackgroundCompute
---@field SculptLayerProperties UMeshSculptLayerProperties
---@field LatticeStorage TScriptInterface<ILatticeStateStorage>
---@field bLatticeDeformed boolean
local ULatticeDeformerTool = {}



---@class ULatticeDeformerToolBuilder : UMultiTargetWithSelectionToolBuilder
local ULatticeDeformerToolBuilder = {}


---@class ULatticeDeformerToolProperties : UInteractiveToolPropertySet
---@field XAxisResolution int32
---@field YAxisResolution int32
---@field ZAxisResolution int32
---@field Padding float
---@field InterpolationType ELatticeInterpolationType
---@field bDeformNormals boolean
---@field bCanChangeResolution boolean
---@field GizmoCoordinateSystem EToolContextCoordinateSystem
---@field bSetPivotMode boolean
---@field bSoftDeformation boolean
local ULatticeDeformerToolProperties = {}

function ULatticeDeformerToolProperties:Constrain() end
function ULatticeDeformerToolProperties:ClearConstraints() end


---@class UMeshAttributePaintBrushOperationProperties : UInteractiveToolPropertySet
---@field bIsolateGeometrySelection boolean
---@field bToolHasSelection boolean
---@field BrushAction EBrushActionMode
---@field BrushValue float
local UMeshAttributePaintBrushOperationProperties = {}



---@class UMeshAttributePaintEditActions : UInteractiveToolPropertySet
local UMeshAttributePaintEditActions = {}


---@class UMeshAttributePaintTool : UDynamicMeshBrushTool
---@field BrushActionProps UMeshAttributePaintBrushOperationProperties
---@field AttribProps UMeshAttributePaintToolProperties
---@field ViewProperties UMeshAttributePaintToolVisualizationProperties
---@field ActiveOverrideMaterial UMaterialInstanceDynamic
local UMeshAttributePaintTool = {}



---@class UMeshAttributePaintToolBuilder : UMeshSurfacePointMeshEditingToolBuilder
local UMeshAttributePaintToolBuilder = {}


---@class UMeshAttributePaintToolProperties : UInteractiveToolPropertySet
---@field Attribute FString
local UMeshAttributePaintToolProperties = {}

function UMeshAttributePaintToolProperties:GetAttributeNames() end


---@class UMeshAttributePaintToolVisualizationProperties : UInteractiveToolPropertySet
---@field MaterialMode EMeshAttributePaintMaterialMode
---@field bFlatShading boolean
local UMeshAttributePaintToolVisualizationProperties = {}



---@class UMeshConstraintProperties : UInteractiveToolPropertySet
---@field bPreserveSharpEdges boolean
---@field MeshBoundaryConstraint EMeshBoundaryConstraint
---@field GroupBoundaryConstraint EGroupBoundaryConstraint
---@field MaterialBoundaryConstraint EMaterialBoundaryConstraint
---@field bPreventNormalFlips boolean
---@field bPreventTinyTriangles boolean
local UMeshConstraintProperties = {}

function UMeshConstraintProperties:IsPreventTinyTrianglesEnabled() end
function UMeshConstraintProperties:IsPreventNormalFlipsEnabled() end


---@class UMeshEditingViewProperties : UInteractiveToolPropertySet
---@field bShowWireframe boolean
---@field MaterialMode EMeshEditingMaterialModes
---@field bFlatShading boolean
---@field Color FLinearColor
---@field Image UTexture2D
---@field Opacity double
---@field TransparentMaterialColor FLinearColor
---@field bTwoSided boolean
---@field CustomMaterial TWeakObjectPtr<UMaterialInterface>
local UMeshEditingViewProperties = {}



---@class UMeshGroupPaintTool : UMeshSculptToolBase
---@field PolygroupLayerProperties UPolygroupLayersProperties
---@field FilterProperties UGroupPaintBrushFilterProperties
---@field PaintBrushOpProperties UGroupPaintBrushOpProps
---@field EraseBrushOpProperties UGroupEraseBrushOpProps
---@field FreezeActions UMeshGroupPaintToolFreezeActions
---@field PolyLassoMechanic UPolyLassoMarqueeMechanic
---@field PreviewMeshActor AInternalToolFrameworkActor
---@field DynamicMeshComponent UDynamicMeshComponent
---@field MeshElementsDisplay UMeshElementsVisualizer
local UMeshGroupPaintTool = {}



---@class UMeshGroupPaintToolActionPropertySet : UInteractiveToolPropertySet
local UMeshGroupPaintToolActionPropertySet = {}


---@class UMeshGroupPaintToolBuilder : UMeshSurfacePointMeshEditingToolBuilder
local UMeshGroupPaintToolBuilder = {}


---@class UMeshGroupPaintToolFreezeActions : UMeshGroupPaintToolActionPropertySet
local UMeshGroupPaintToolFreezeActions = {}

function UMeshGroupPaintToolFreezeActions:UnfreezeAll() end
function UMeshGroupPaintToolFreezeActions:ShrinkCurrent() end
function UMeshGroupPaintToolFreezeActions:GrowCurrent() end
function UMeshGroupPaintToolFreezeActions:FreezeOthers() end
function UMeshGroupPaintToolFreezeActions:FreezeCurrent() end
function UMeshGroupPaintToolFreezeActions:FloodFillCurrent() end
function UMeshGroupPaintToolFreezeActions:ClearCurrent() end
function UMeshGroupPaintToolFreezeActions:ClearAll() end


---@class UMeshSculptBrushOpProps : UInteractiveToolPropertySet
---@field bIsStrengthPressureEnabled boolean
local UMeshSculptBrushOpProps = {}



---@class UMeshSculptLayerProperties : UObject
---@field ActiveLayer int32
---@field LayerWeights TArray<double>
---@field bCanEditLayers boolean
local UMeshSculptLayerProperties = {}

---@param InIndex int32
---@param InWeight double
---@param ChangeType uint32
function UMeshSculptLayerProperties:SetLayerWeight(InIndex, InWeight, ChangeType) end
---@param InIndex int32
---@param InLayerName FName
function UMeshSculptLayerProperties:SetLayerName(InIndex, InLayerName) end
---@param InIndex int32
function UMeshSculptLayerProperties:SetActiveLayer(InIndex) end
---@param IndexOfLayerToRemove int32
function UMeshSculptLayerProperties:RemoveLayerAtIndex(IndexOfLayerToRemove) end
---@param InInitIndex int32
---@param InTargetIndex int32
function UMeshSculptLayerProperties:MoveLayer(InInitIndex, InTargetIndex) end
---@param InIndex int32
function UMeshSculptLayerProperties:GetLayerName(InIndex) end


---@class UMeshSculptToolBase : UMeshSurfacePointTool
---@field BrushProperties USculptBrushProperties
---@field GizmoProperties UWorkPlaneProperties
---@field BrushOpPropSets TMap<int32, UMeshSculptBrushOpProps>
---@field SecondaryBrushOpPropSets TMap<int32, UMeshSculptBrushOpProps>
---@field StrokeGeometry UPreviewGeometry
---@field ViewProperties UMeshEditingViewProperties
---@field ActiveOverrideMaterial UMaterialInstanceDynamic
---@field BrushIndicator UBrushStampIndicator
---@field bIsVolumetricIndicator boolean
---@field BrushIndicatorMaterial UMaterialInstanceDynamic
---@field BrushIndicatorMesh UPreviewMesh
---@field PlaneTransformGizmo UCombinedTransformGizmo
---@field PlaneTransformProxy UTransformProxy
local UMeshSculptToolBase = {}



---@class UMeshSpaceDeformerTool : USingleSelectionMeshEditingTool
---@field Settings UMeshSpaceDeformerToolProperties
---@field ToolActions UMeshSpaceDeformerToolActionPropertySet
---@field StateTarget UGizmoTransformChangeStateTarget
---@field DragAlignmentMechanic UDragAlignmentMechanic
---@field Preview UMeshOpPreviewWithBackgroundCompute
---@field OriginalMeshPreview UPreviewMesh
---@field IntervalGizmo UIntervalGizmo
---@field TransformGizmo UCombinedTransformGizmo
---@field TransformProxy UTransformProxy
---@field UpIntervalSource UGizmoLocalFloatParameterSource
---@field DownIntervalSource UGizmoLocalFloatParameterSource
---@field ForwardIntervalSource UGizmoLocalFloatParameterSource
local UMeshSpaceDeformerTool = {}



---@class UMeshSpaceDeformerToolActionPropertySet : UInteractiveToolPropertySet
local UMeshSpaceDeformerToolActionPropertySet = {}

function UMeshSpaceDeformerToolActionPropertySet:ShiftToCenter() end


---@class UMeshSpaceDeformerToolBuilder : USingleSelectionMeshEditingToolBuilder
local UMeshSpaceDeformerToolBuilder = {}


---@class UMeshSpaceDeformerToolProperties : UInteractiveToolPropertySet
---@field SelectedOperationType ENonlinearOperationType
---@field UpperBoundsInterval float
---@field LowerBoundsInterval float
---@field BendDegrees float
---@field TwistDegrees float
---@field FlareProfileType EFlareProfileType
---@field FlarePercentY float
---@field bLockXAndYFlaring boolean
---@field FlarePercentX float
---@field bLockBottom boolean
---@field bShowOriginalMesh boolean
---@field bDrawVisualization boolean
---@field bAlignToNormalOnCtrlClick boolean
local UMeshSpaceDeformerToolProperties = {}



---@class UMeshStatisticsProperties : UInteractiveToolPropertySet
---@field Mesh FString
---@field UV FString
---@field Attributes FString
local UMeshStatisticsProperties = {}



---@class UMeshSymmetryProperties : UInteractiveToolPropertySet
---@field bEnableSymmetry boolean
---@field bSymmetryCanBeEnabled boolean
local UMeshSymmetryProperties = {}



---@class UMeshUVChannelProperties : UInteractiveToolPropertySet
---@field UVChannel FString
---@field UVChannelNamesList TArray<FString>
local UMeshUVChannelProperties = {}

function UMeshUVChannelProperties:GetUVChannelNamesFunc() end


---@class UMeshVertexPaintTool : UMeshSculptToolBase
---@field PolygroupLayerProperties UPolygroupLayersProperties
---@field BasicProperties UVertexPaintBasicProperties
---@field FilterProperties UVertexPaintBrushFilterProperties
---@field SymmetryProperties UMeshSymmetryProperties
---@field PaintBrushOpProperties UVertexColorPaintBrushOpProps
---@field EraseBrushOpProperties UVertexColorPaintBrushOpProps
---@field QuickActions UMeshVertexPaintToolQuickActions
---@field UtilityActions UMeshVertexPaintToolUtilityActions
---@field PolyLassoMechanic UPolyLassoMarqueeMechanic
---@field PreviewMeshActor AInternalToolFrameworkActor
---@field DynamicMeshComponent UDynamicMeshComponent
---@field MeshElementsDisplay UMeshElementsVisualizer
local UMeshVertexPaintTool = {}



---@class UMeshVertexPaintToolActionPropertySet : UInteractiveToolPropertySet
local UMeshVertexPaintToolActionPropertySet = {}


---@class UMeshVertexPaintToolBuilder : UMeshSurfacePointMeshEditingToolBuilder
local UMeshVertexPaintToolBuilder = {}


---@class UMeshVertexPaintToolQuickActions : UMeshVertexPaintToolActionPropertySet
local UMeshVertexPaintToolQuickActions = {}

function UMeshVertexPaintToolQuickActions:PaintAll() end
function UMeshVertexPaintToolQuickActions:FillWhite() end
function UMeshVertexPaintToolQuickActions:FillBlack() end
function UMeshVertexPaintToolQuickActions:EraseAll() end


---@class UMeshVertexPaintToolUtilityActions : UMeshVertexPaintToolActionPropertySet
---@field Operation EMeshVertexPaintToolUtilityOperations
---@field SourceChannel EMeshVertexPaintColorChannel
---@field SourceValue float
---@field WeightMap FName
---@field WeightMapsList TArray<FString>
---@field TargetChannels FModelingToolsColorChannelFilter
---@field TargetChannel EMeshVertexPaintColorChannel
---@field bCopyToHiRes boolean
---@field CopyToLODName FString
---@field LODNamesList TArray<FString>
local UMeshVertexPaintToolUtilityActions = {}

function UMeshVertexPaintToolUtilityActions:GetWeightMapsFunc() end
function UMeshVertexPaintToolUtilityActions:GetLODNamesFunc() end
function UMeshVertexPaintToolUtilityActions:ApplySelectedOperation() end


---@class UMeshVertexSculptTool : UMeshSculptToolBase
---@field SculptProperties UVertexBrushSculptProperties
---@field AlphaProperties UVertexBrushAlphaProperties
---@field BrushAlpha UTexture2D
---@field SymmetryProperties UMeshSymmetryProperties
---@field SculptLayerProperties UMeshSculptLayerProperties
---@field PreviewMeshActor AInternalToolFrameworkActor
---@field DynamicMeshComponent UDynamicMeshComponent
---@field OctreeGeometry UPreviewGeometry
local UMeshVertexSculptTool = {}



---@class UMeshVertexSculptToolBuilder : UMeshSurfacePointMeshEditingToolBuilder
local UMeshVertexSculptToolBuilder = {}


---@class UMeshWeightChannelDensityProperties : UInteractiveToolPropertySet
---@field bUseWeightMap boolean
---@field SelectedAttribute FName
---@field RelativeDensity float
local UMeshWeightChannelDensityProperties = {}

function UMeshWeightChannelDensityProperties:GetAttributeNames() end


---@class UModifyGeometrySelectionCommand : UGeometrySelectionEditCommand
local UModifyGeometrySelectionCommand = {}


---@class UModifyGeometrySelectionCommand_Contract : UModifyGeometrySelectionCommand
local UModifyGeometrySelectionCommand_Contract = {}


---@class UModifyGeometrySelectionCommand_Expand : UModifyGeometrySelectionCommand
local UModifyGeometrySelectionCommand_Expand = {}


---@class UModifyGeometrySelectionCommand_ExpandToConnected : UModifyGeometrySelectionCommand
local UModifyGeometrySelectionCommand_ExpandToConnected = {}


---@class UModifyGeometrySelectionCommand_Invert : UModifyGeometrySelectionCommand
local UModifyGeometrySelectionCommand_Invert = {}


---@class UModifyGeometrySelectionCommand_InvertConnected : UModifyGeometrySelectionCommand
local UModifyGeometrySelectionCommand_InvertConnected = {}


---@class UMoveBrushOpProps : UMeshSculptBrushOpProps
---@field Strength float
---@field Falloff float
---@field AxisFilters FModelingToolsAxisFilter
local UMoveBrushOpProps = {}



---@class UNewMeshMaterialProperties : UInteractiveToolPropertySet
---@field Material TWeakObjectPtr<UMaterialInterface>
---@field UVScale float
---@field bWorldSpaceUVScale boolean
---@field bShowWireframe boolean
---@field bShowExtendedOptions boolean
local UNewMeshMaterialProperties = {}



---@class UOffsetMeshTool : UBaseMeshProcessingTool
---@field OffsetProperties UOffsetMeshToolProperties
---@field IterativeProperties UIterativeOffsetProperties
---@field ImplicitProperties UImplicitOffsetProperties
---@field WeightMapProperties UOffsetWeightMapSetProperties
local UOffsetMeshTool = {}



---@class UOffsetMeshToolBuilder : UBaseMeshProcessingToolBuilder
local UOffsetMeshToolBuilder = {}


---@class UOffsetMeshToolProperties : UInteractiveToolPropertySet
---@field OffsetType EOffsetMeshToolOffsetType
---@field Distance float
---@field bCreateShell boolean
local UOffsetMeshToolProperties = {}



---@class UOffsetWeightMapSetProperties : UWeightMapSetProperties
---@field MinDistance float
local UOffsetWeightMapSetProperties = {}



---@class UPinchBrushOpProps : UMeshSculptBrushOpProps
---@field Strength float
---@field Falloff float
---@field Depth float
---@field bPerpDamping boolean
local UPinchBrushOpProps = {}



---@class UPlaneBrushOpProps : UBasePlaneBrushOpProps
---@field Strength float
---@field Falloff float
---@field Depth float
---@field WhichSide EPlaneBrushSideMode
local UPlaneBrushOpProps = {}



---@class UPolyEditActivityContext : UObject
---@field CommonProperties UPolyEditCommonProperties
---@field Preview UMeshOpPreviewWithBackgroundCompute
---@field SelectionMechanic UPolygonSelectionMechanic
local UPolyEditActivityContext = {}



---@class UPolyEditBevelEdgeActivity : UInteractiveToolActivity
---@field BevelProperties UPolyEditBevelEdgeProperties
---@field ActivityContext UPolyEditActivityContext
local UPolyEditBevelEdgeActivity = {}



---@class UPolyEditBevelEdgeProperties : UInteractiveToolPropertySet
---@field BevelDistance double
---@field Subdivisions int32
---@field RoundWeight float
---@field bInferMaterialID boolean
---@field SetMaterialID int32
local UPolyEditBevelEdgeProperties = {}



---@class UPolyEditCommonProperties : UInteractiveToolPropertySet
---@field bShowWireframe boolean
---@field bShowSelectableCorners boolean
---@field bGizmoVisible boolean
---@field LocalFrameMode ELocalFrameMode
---@field bLockRotation boolean
---@field bLocalCoordSystem boolean
local UPolyEditCommonProperties = {}



---@class UPolyEditCutFacesActivity : UInteractiveToolActivity
---@field CutProperties UPolyEditCutProperties
---@field EditPreview UPolyEditPreviewMesh
---@field SurfacePathMechanic UCollectSurfacePathMechanic
---@field ActivityContext UPolyEditActivityContext
local UPolyEditCutFacesActivity = {}



---@class UPolyEditCutProperties : UInteractiveToolPropertySet
---@field Orientation EPolyEditCutPlaneOrientation
---@field bSnapToVertices boolean
local UPolyEditCutProperties = {}



---@class UPolyEditExtrudeActivity : UInteractiveToolActivity
---@field ExtrudeProperties UPolyEditExtrudeProperties
---@field OffsetProperties UPolyEditOffsetProperties
---@field PushPullProperties UPolyEditPushPullProperties
---@field ExtrudeHeightMechanic UPlaneDistanceFromHitMechanic
---@field ActivityContext UPolyEditActivityContext
local UPolyEditExtrudeActivity = {}



---@class UPolyEditExtrudeEdgeActivity : UInteractiveToolActivity
---@field Settings UPolyEditExtrudeEdgeActivityProperties
---@field ActivityContext UPolyEditActivityContext
---@field ExtrudeFrameProxy UTransformProxy
---@field ExtrudeFrameGizmo UCombinedTransformGizmo
---@field SingleDirectionProxy UTransformProxy
---@field SingleDirectionGizmo UCombinedTransformGizmo
---@field PreviewGeometry UPreviewGeometry
local UPolyEditExtrudeEdgeActivity = {}



---@class UPolyEditExtrudeEdgeActivityProperties : UInteractiveToolPropertySet
---@field DirectionMode EPolyEditExtrudeEdgeDirectionMode
---@field DistanceMode EPolyEditExtrudeEdgeDistanceMode
---@field Distance double
---@field bUseUnselectedForFrames boolean
---@field bAdjustToExtrudeEvenly boolean
local UPolyEditExtrudeEdgeActivityProperties = {}



---@class UPolyEditExtrudeProperties : UInteractiveToolPropertySet
---@field DistanceMode EPolyEditExtrudeDistanceMode
---@field Distance double
---@field DirectionMode EPolyEditExtrudeModeOptions
---@field Direction EPolyEditExtrudeDirection
---@field MaxDistanceScaleFactor double
---@field bShellsToSolids boolean
---@field MeasureDirection EPolyEditExtrudeDirection
---@field bUseColinearityForSettingBorderGroups boolean
local UPolyEditExtrudeProperties = {}



---@class UPolyEditInsertEdgeActivity : UInteractiveToolActivity
---@field Settings UGroupEdgeInsertionProperties
---@field ActivityContext UPolyEditActivityContext
local UPolyEditInsertEdgeActivity = {}



---@class UPolyEditInsertEdgeLoopActivity : UInteractiveToolActivity
---@field Settings UEdgeLoopInsertionProperties
---@field ActivityContext UPolyEditActivityContext
local UPolyEditInsertEdgeLoopActivity = {}



---@class UPolyEditInsetOutsetActivity : UInteractiveToolActivity
---@field Settings UPolyEditInsetOutsetProperties
---@field EditPreview UPolyEditPreviewMesh
---@field CurveDistMechanic USpatialCurveDistanceMechanic
---@field ActivityContext UPolyEditActivityContext
local UPolyEditInsetOutsetActivity = {}



---@class UPolyEditInsetOutsetProperties : UInteractiveToolPropertySet
---@field Softness float
---@field bBoundaryOnly boolean
---@field AreaScale float
---@field bReproject boolean
---@field bOutset boolean
local UPolyEditInsetOutsetProperties = {}



---@class UPolyEditOffsetProperties : UInteractiveToolPropertySet
---@field DistanceMode EPolyEditExtrudeDistanceMode
---@field Distance double
---@field DirectionMode EPolyEditOffsetModeOptions
---@field MaxDistanceScaleFactor double
---@field bShellsToSolids boolean
---@field MeasureDirection EPolyEditExtrudeDirection
---@field bUseColinearityForSettingBorderGroups boolean
local UPolyEditOffsetProperties = {}



---@class UPolyEditPlanarProjectionUVActivity : UInteractiveToolActivity
---@field SetUVProperties UPolyEditSetUVProperties
---@field EditPreview UPolyEditPreviewMesh
---@field SurfacePathMechanic UCollectSurfacePathMechanic
---@field ActivityContext UPolyEditActivityContext
local UPolyEditPlanarProjectionUVActivity = {}



---@class UPolyEditPushPullProperties : UInteractiveToolPropertySet
---@field DistanceMode EPolyEditExtrudeDistanceMode
---@field Distance double
---@field DirectionMode EPolyEditPushPullModeOptions
---@field SingleDirection EPolyEditExtrudeDirection
---@field MaxDistanceScaleFactor double
---@field bShellsToSolids boolean
---@field MeasureDirection EPolyEditExtrudeDirection
---@field bUseColinearityForSettingBorderGroups boolean
local UPolyEditPushPullProperties = {}



---@class UPolyEditSetUVProperties : UInteractiveToolPropertySet
---@field bShowMaterial boolean
local UPolyEditSetUVProperties = {}



---@class UPolyEditTopologyProperties : UEditMeshPolygonsToolActionPropertySet
---@field bAddExtraCorners boolean
---@field ExtraCornerAngleThresholdDegrees double
local UPolyEditTopologyProperties = {}

function UPolyEditTopologyProperties:RegenerateExtraCorners() end


---@class UProceduralArrowToolProperties : UProceduralShapeToolProperties
---@field ShaftRadius float
---@field ShaftHeight float
---@field HeadRadius float
---@field HeadHeight float
---@field RadialSlices int32
---@field HeightSubdivisions int32
local UProceduralArrowToolProperties = {}



---@class UProceduralBoxToolProperties : UProceduralShapeToolProperties
---@field Width float
---@field Depth float
---@field Height float
---@field WidthSubdivisions int32
---@field DepthSubdivisions int32
---@field HeightSubdivisions int32
local UProceduralBoxToolProperties = {}



---@class UProceduralCapsuleToolProperties : UProceduralShapeToolProperties
---@field Radius float
---@field CylinderLength float
---@field HemisphereSlices int32
---@field CylinderSlices int32
---@field CylinderSubdivisions int32
local UProceduralCapsuleToolProperties = {}



---@class UProceduralConeToolProperties : UProceduralShapeToolProperties
---@field Radius float
---@field Height float
---@field RadialSlices int32
---@field HeightSubdivisions int32
local UProceduralConeToolProperties = {}



---@class UProceduralCylinderToolProperties : UProceduralShapeToolProperties
---@field Radius float
---@field Height float
---@field RadialSlices int32
---@field HeightSubdivisions int32
local UProceduralCylinderToolProperties = {}



---@class UProceduralDiscToolProperties : UProceduralShapeToolProperties
---@field DiscType EProceduralDiscType
---@field Radius float
---@field RadialSlices int32
---@field RadialSubdivisions int32
---@field HoleRadius float
local UProceduralDiscToolProperties = {}



---@class UProceduralRectangleToolProperties : UProceduralShapeToolProperties
---@field RectangleType EProceduralRectType
---@field Width float
---@field Depth float
---@field WidthSubdivisions int32
---@field DepthSubdivisions int32
---@field bMaintainDimension boolean
---@field CornerRadius float
---@field CornerSlices int32
local UProceduralRectangleToolProperties = {}



---@class UProceduralShapeToolProperties : UInteractiveToolPropertySet
---@field PolygroupMode EMakeMeshPolygroupMode
---@field TargetSurface EMakeMeshPlacementType
---@field PivotLocation EMakeMeshPivotLocation
---@field Rotation float
---@field bAlignToNormal boolean
---@field bShowGizmo boolean
---@field bShowGizmoOptions boolean
local UProceduralShapeToolProperties = {}



---@class UProceduralSphereToolProperties : UProceduralShapeToolProperties
---@field Radius float
---@field SubdivisionType EProceduralSphereType
---@field Subdivisions int32
---@field HorizontalSlices int32
---@field VerticalSlices int32
local UProceduralSphereToolProperties = {}



---@class UProceduralStairsToolProperties : UProceduralShapeToolProperties
---@field StairsType EProceduralStairsType
---@field NumSteps int32
---@field StepWidth float
---@field StepHeight float
---@field StepDepth float
---@field CurveAngle float
---@field SpiralAngle float
---@field InnerRadius float
local UProceduralStairsToolProperties = {}



---@class UProceduralTorusToolProperties : UProceduralShapeToolProperties
---@field MajorRadius float
---@field MinorRadius float
---@field MajorSlices int32
---@field MinorSlices int32
local UProceduralTorusToolProperties = {}



---@class UProjectToTargetTool : URemeshMeshTool
local UProjectToTargetTool = {}


---@class UProjectToTargetToolBuilder : UMultiSelectionMeshEditingToolBuilder
local UProjectToTargetToolBuilder = {}


---@class UProjectToTargetToolProperties : URemeshMeshToolProperties
---@field bWorldSpace boolean
---@field bParallel boolean
---@field FaceProjectionPassesPerRemeshIteration int32
---@field SurfaceProjectionSpeed float
---@field NormalAlignmentSpeed float
---@field bSmoothInFillAreas boolean
---@field FillAreaDistanceMultiplier float
---@field FillAreaSmoothMultiplier float
local UProjectToTargetToolProperties = {}



---@class UPullKelvinletBrushOpProps : UBaseKelvinletBrushOpProps
---@field Falloff float
local UPullKelvinletBrushOpProps = {}



---@class URecomputeUVsTool : USingleSelectionMeshEditingTool
---@field UVChannelProperties UMeshUVChannelProperties
---@field Settings URecomputeUVsToolProperties
---@field PolygroupLayerProperties UPolygroupLayersProperties
---@field MaterialSettings UExistingMeshMaterialProperties
---@field bCreateUVLayoutViewOnSetup boolean
---@field UVLayoutView UUVLayoutPreview
---@field RecomputeUVsOpFactory URecomputeUVsOpFactory
---@field Preview UMeshOpPreviewWithBackgroundCompute
local URecomputeUVsTool = {}



---@class URecomputeUVsToolBuilder : USingleSelectionMeshEditingToolBuilder
local URecomputeUVsToolBuilder = {}


---@class URemeshMeshTool : UMultiSelectionMeshEditingTool
---@field BasicProperties URemeshMeshToolProperties
---@field WeightMapProperties UMeshWeightChannelDensityProperties
---@field MeshStatisticsProperties UMeshStatisticsProperties
---@field Preview UMeshOpPreviewWithBackgroundCompute
---@field MeshElementsDisplay UMeshElementsVisualizer
local URemeshMeshTool = {}



---@class URemeshMeshToolBuilder : UMultiSelectionMeshEditingToolBuilder
local URemeshMeshToolBuilder = {}


---@class URemeshMeshToolProperties : URemeshProperties
---@field TargetTriangleCount int32
---@field SmoothingType ERemeshSmoothingType
---@field bDiscardAttributes boolean
---@field bShowGroupColors boolean
---@field RemeshType ERemeshType
---@field RemeshIterations int32
---@field MaxRemeshIterations int32
---@field ExtraProjectionIterations int32
---@field bUseTargetEdgeLength boolean
---@field TargetEdgeLength float
---@field bReproject boolean
---@field bReprojectConstraints boolean
---@field BoundaryCornerAngleThreshold float
local URemeshMeshToolProperties = {}



---@class URemeshProperties : UMeshConstraintProperties
---@field SmoothingStrength float
---@field bFlips boolean
---@field bSplits boolean
---@field bCollapses boolean
local URemeshProperties = {}



---@class URemoveOccludedTrianglesAdvancedProperties : UInteractiveToolPropertySet
local URemoveOccludedTrianglesAdvancedProperties = {}


---@class URemoveOccludedTrianglesOperatorFactory : UObject
---@field Tool URemoveOccludedTrianglesTool
local URemoveOccludedTrianglesOperatorFactory = {}



---@class URemoveOccludedTrianglesTool : UMultiSelectionMeshEditingTool
---@field BasicProperties URemoveOccludedTrianglesToolProperties
---@field PolygroupLayersProperties UPolygroupLayersProperties
---@field AdvancedProperties URemoveOccludedTrianglesAdvancedProperties
---@field Previews TArray<UMeshOpPreviewWithBackgroundCompute>
---@field PreviewCopies TArray<UPreviewMesh>
local URemoveOccludedTrianglesTool = {}



---@class URemoveOccludedTrianglesToolBuilder : UMultiSelectionMeshEditingToolBuilder
local URemoveOccludedTrianglesToolBuilder = {}


---@class URemoveOccludedTrianglesToolProperties : UInteractiveToolPropertySet
---@field OcclusionTestMethod EOcclusionCalculationUIMode
---@field TriangleSampling EOcclusionTriangleSamplingUIMode
---@field WindingIsoValue double
---@field AddRandomRays int32
---@field AddTriangleSamples int32
---@field bOnlySelfOcclude boolean
---@field ShrinkRemoval int32
---@field MinAreaIsland double
---@field MinTriCountIsland int32
---@field Action EOccludedAction
local URemoveOccludedTrianglesToolProperties = {}



---@class URetriangulateGeometrySelectionCommand : UGeometrySelectionEditCommand
local URetriangulateGeometrySelectionCommand = {}


---@class URevolveOperatorFactory : UObject
---@field RevolveTool UDrawAndRevolveTool
local URevolveOperatorFactory = {}



---@class URevolveProperties : UInteractiveToolPropertySet
---@field RevolveDegreesClamped double
---@field RevolveDegrees double
---@field RevolveDegreesOffset double
---@field StepsMaxDegrees double
---@field bExplicitSteps boolean
---@field NumExplicitSteps int32
---@field HeightOffsetPerDegree double
---@field bReverseRevolutionDirection boolean
---@field bFlipMesh boolean
---@field bSharpNormals boolean
---@field SharpNormalsDegreeThreshold double
---@field bPathAtMidpointOfStep boolean
---@field PolygroupMode ERevolvePropertiesPolygroupMode
---@field QuadSplitMode ERevolvePropertiesQuadSplit
local URevolveProperties = {}



---@class URevolveToolProperties : URevolveProperties
---@field CapFillMode ERevolvePropertiesCapFillMode
---@field bClosePathToAxis boolean
---@field DrawPlaneOrigin FVector
---@field DrawPlaneOrientation FRotator
---@field bEnableSnapping boolean
---@field bAllowedToEditDrawPlane boolean
local URevolveToolProperties = {}



---@class UScaleKelvinletBrushOpProps : UBaseKelvinletBrushOpProps
---@field Strength float
---@field Falloff float
local UScaleKelvinletBrushOpProps = {}



---@class USculptBrushProperties : UInteractiveToolPropertySet
---@field StrokeType EMeshSculptStrokeType
---@field BrushSize FBrushToolRadius
---@field BrushFalloffAmount float
---@field bShowFalloff boolean
---@field Depth float
---@field bHitBackFaces boolean
---@field FlowRate float
---@field RayDensity float
---@field Spacing float
---@field Lazyness float
---@field bShowPerBrushProps boolean
---@field bShowLazyness boolean
---@field bShowFlowRate boolean
---@field bShowSpacing boolean
local USculptBrushProperties = {}



---@class USculptMaxBrushOpProps : UMeshSculptBrushOpProps
---@field Strength float
---@field Falloff float
---@field MaxHeight float
---@field bUseFixedHeight boolean
---@field FixedHeight float
local USculptMaxBrushOpProps = {}



---@class USculptMaxBrushProperties : UInteractiveToolPropertySet
---@field MaxHeight float
---@field bFreezeCurrentHeight boolean
local USculptMaxBrushProperties = {}



---@class USecondarySmoothBrushOpProps : UBaseSmoothBrushOpProps
---@field Strength float
---@field Falloff float
---@field Iterations int32
---@field bPreserveUVFlow boolean
---@field bFavorPolyGroupEdges boolean
local USecondarySmoothBrushOpProps = {}



---@class USelectiveTessellationProperties : UInteractiveToolPropertySet
---@field SelectionType EDisplaceMeshToolTriangleSelectionType
---@field ActiveMaterial FName
---@field MaterialIDList TArray<FString>
local USelectiveTessellationProperties = {}

function USelectiveTessellationProperties:GetMaterialIDsFunc() end


---@class USharpPullKelvinletBrushOpProps : UBaseKelvinletBrushOpProps
---@field Falloff float
local USharpPullKelvinletBrushOpProps = {}



---@class USmoothBrushOpProps : UBaseSmoothBrushOpProps
---@field Strength float
---@field Falloff float
---@field Iterations int32
---@field bPreserveUVFlow boolean
---@field bFavorPolyGroupEdges boolean
local USmoothBrushOpProps = {}



---@class USmoothFillBrushOpProps : UBaseSmoothBrushOpProps
---@field Strength float
---@field Falloff float
---@field bPreserveUVFlow boolean
local USmoothFillBrushOpProps = {}



---@class USmoothHoleFillProperties : UInteractiveToolPropertySet
---@field bConstrainToHoleInterior boolean
---@field RemeshingExteriorRegionWidth int32
---@field SmoothingExteriorRegionWidth int32
---@field SmoothingInteriorRegionWidth int32
---@field InteriorSmoothness float
---@field FillDensityScalar double
---@field bProjectDuringRemesh boolean
local USmoothHoleFillProperties = {}



---@class USmoothMeshTool : UBaseMeshProcessingTool
---@field SmoothProperties USmoothMeshToolProperties
---@field IterativeProperties UIterativeSmoothProperties
---@field DiffusionProperties UDiffusionSmoothProperties
---@field ImplicitProperties UImplicitSmoothProperties
---@field WeightMapProperties USmoothWeightMapSetProperties
local USmoothMeshTool = {}



---@class USmoothMeshToolBuilder : UBaseMeshProcessingToolBuilder
local USmoothMeshToolBuilder = {}


---@class USmoothMeshToolProperties : UInteractiveToolPropertySet
---@field SmoothingType ESmoothMeshToolSmoothType
local USmoothMeshToolProperties = {}



---@class USmoothWeightMapSetProperties : UWeightMapSetProperties
---@field MinSmoothMultiplier float
local USmoothWeightMapSetProperties = {}



---@class USpaceDeformerOperatorFactory : UObject
---@field SpaceDeformerTool UMeshSpaceDeformerTool
local USpaceDeformerOperatorFactory = {}



---@class UStandardSculptBrushOpProps : UMeshSculptBrushOpProps
---@field Strength float
---@field Falloff float
local UStandardSculptBrushOpProps = {}



---@class UTrimMeshesToolProperties : UInteractiveToolPropertySet
---@field WhichMesh ETrimOperation
---@field TrimSide ETrimSide
---@field WindingThreshold float
---@field bShowTrimmingMesh boolean
---@field OpacityOfTrimmingMesh float
---@field ColorOfTrimmingMesh FLinearColor
local UTrimMeshesToolProperties = {}



---@class UTwistKelvinletBrushOpProps : UBaseKelvinletBrushOpProps
---@field Strength float
---@field Falloff float
local UTwistKelvinletBrushOpProps = {}



---@class UUVLayoutTool : UMultiSelectionMeshEditingTool
---@field UVChannelProperties UMeshUVChannelProperties
---@field BasicProperties UUVLayoutProperties
---@field MaterialSettings UExistingMeshMaterialProperties
---@field Previews TArray<UMeshOpPreviewWithBackgroundCompute>
---@field Factories TArray<UUVLayoutOperatorFactory>
---@field UVLayoutView UUVLayoutPreview
local UUVLayoutTool = {}



---@class UUVLayoutToolBuilder : UMultiSelectionMeshEditingToolBuilder
local UUVLayoutToolBuilder = {}


---@class UUVProjectionOperatorFactory : UObject
---@field Tool UUVProjectionTool
local UUVProjectionOperatorFactory = {}



---@class UUVProjectionTool : USingleTargetWithSelectionTool
---@field UVChannelProperties UMeshUVChannelProperties
---@field BasicProperties UUVProjectionToolProperties
---@field EditActions UUVProjectionToolEditActions
---@field MaterialSettings UExistingMeshMaterialProperties
---@field Preview UMeshOpPreviewWithBackgroundCompute
---@field CheckerMaterial UMaterialInstanceDynamic
---@field TransformGizmo UCombinedTransformGizmo
---@field TransformProxy UTransformProxy
---@field OperatorFactory UUVProjectionOperatorFactory
---@field EdgeRenderer UPreviewGeometry
---@field ClickToSetPlaneBehavior USingleClickInputBehavior
local UUVProjectionTool = {}



---@class UUVProjectionToolBuilder : USingleTargetWithSelectionToolBuilder
local UUVProjectionToolBuilder = {}


---@class UUVProjectionToolEditActions : UInteractiveToolPropertySet
local UUVProjectionToolEditActions = {}

function UUVProjectionToolEditActions:Reset() end
function UUVProjectionToolEditActions:AutoFitAlign() end
function UUVProjectionToolEditActions:AutoFit() end


---@class UUVProjectionToolProperties : UInteractiveToolPropertySet
---@field ProjectionType EUVProjectionMethod
---@field Dimensions FVector
---@field bProportionalDimensions boolean
---@field Initialization EUVProjectionToolInitializationMode
---@field CylinderSplitAngle float
---@field ExpMapNormalBlending float
---@field ExpMapSmoothingSteps int32
---@field ExpMapSmoothingAlpha float
---@field Rotation float
---@field Scale FVector2D
---@field Translation FVector2D
---@field SavedDimensions FVector
---@field bSavedProportionalDimensions boolean
---@field SavedTransform FTransform
local UUVProjectionToolProperties = {}



---@class UVertexBrushAlphaProperties : UInteractiveToolPropertySet
---@field Alpha UTexture2D
---@field RotationAngle float
---@field bRandomize boolean
---@field RandomRange float
---@field Tool TWeakObjectPtr<UMeshVertexSculptTool>
local UVertexBrushAlphaProperties = {}



---@class UVertexBrushSculptProperties : UInteractiveToolPropertySet
---@field PrimaryBrushType EMeshVertexSculptBrushType
---@field PrimaryBrushID int32
---@field PrimaryFalloffType EMeshSculptFalloffType
---@field BrushFilter EMeshVertexSculptBrushFilterType
---@field bFreezeTarget boolean
---@field bLockBoundaries boolean
---@field StampOpacity float
---@field bCanFreezeTarget boolean
---@field Tool TWeakObjectPtr<UMeshVertexSculptTool>
local UVertexBrushSculptProperties = {}



---@class UVertexColorBaseBrushOpProps : UMeshSculptBrushOpProps
---@field Strength float
---@field Falloff float
---@field BlendMode EVertexColorPaintBrushOpBlendMode
---@field bApplyFalloff boolean
local UVertexColorBaseBrushOpProps = {}



---@class UVertexColorPaintBrushOpProps : UVertexColorBaseBrushOpProps
---@field Color FLinearColor
local UVertexColorPaintBrushOpProps = {}



---@class UVertexColorSmoothBrushOpProps : UVertexColorBaseBrushOpProps
local UVertexColorSmoothBrushOpProps = {}


---@class UVertexColorSoftenBrushOpProps : UVertexColorBaseBrushOpProps
local UVertexColorSoftenBrushOpProps = {}


---@class UVertexPaintBasicProperties : UInteractiveToolPropertySet
---@field PrimaryBrushType EMeshVertexPaintBrushType
---@field SubToolType EMeshVertexPaintInteractionType
---@field Strength double
---@field PaintColor FLinearColor
---@field bIsPaintPressureEnabled boolean
---@field BlendMode EMeshVertexPaintColorBlendMode
---@field SecondaryActionType EMeshVertexPaintSecondaryActionType
---@field EraseColor FLinearColor
---@field bIsErasePressureEnabled boolean
---@field SmoothStrength float
---@field ChannelFilter FModelingToolsColorChannelFilter
---@field bHardEdges boolean
local UVertexPaintBasicProperties = {}



---@class UVertexPaintBrushFilterProperties : UInteractiveToolPropertySet
---@field BrushAreaMode EMeshVertexPaintBrushAreaType
---@field AngleThreshold float
---@field bUVSeams boolean
---@field bNormalSeams boolean
---@field VisibilityFilter EMeshVertexPaintVisibilityType
---@field bIsolateGeometrySelection boolean
---@field bToolHasSelection boolean
---@field MinTriVertCount int32
---@field MaterialMode EMeshVertexPaintMaterialMode
---@field bShowHitColor boolean
---@field CurrentSubToolType EMeshVertexPaintInteractionType
local UVertexPaintBrushFilterProperties = {}



---@class UViewAlignedPlaneBrushOpProps : UBasePlaneBrushOpProps
---@field Strength float
---@field Falloff float
---@field Depth float
---@field WhichSide EPlaneBrushSideMode
local UViewAlignedPlaneBrushOpProps = {}



---@class UViewAlignedSculptBrushOpProps : UMeshSculptBrushOpProps
---@field Strength float
---@field Falloff float
local UViewAlignedSculptBrushOpProps = {}



---@class UWeldMeshEdgesOperatorFactory : UObject
---@field WeldMeshEdgesTool UWeldMeshEdgesTool
local UWeldMeshEdgesOperatorFactory = {}



---@class UWeldMeshEdgesTool : USingleTargetWithSelectionTool
---@field Settings UWeldMeshEdgesToolProperties
---@field PreviewCompute UMeshOpPreviewWithBackgroundCompute
---@field MeshElementsDisplay UMeshElementsVisualizer
---@field OperatorFactory UWeldMeshEdgesOperatorFactory
local UWeldMeshEdgesTool = {}



---@class UWeldMeshEdgesToolBuilder : USingleTargetWithSelectionToolBuilder
local UWeldMeshEdgesToolBuilder = {}


---@class UWeldMeshEdgesToolProperties : UInteractiveToolPropertySet
---@field Tolerance float
---@field bOnlyUnique boolean
---@field bResolveTJunctions boolean
---@field bSplitBowties boolean
---@field InitialEdges int32
---@field RemainingEdges int32
---@field AttrWeldingMode EWeldMeshEdgesAttributeUIMode
---@field SplitNormalThreshold float
---@field SplitTangentsThreshold float
---@field SplitUVThreshold float
---@field SplitColorThreshold float
local UWeldMeshEdgesToolProperties = {}



---@class UWorkPlaneProperties : UInteractiveToolPropertySet
---@field bPropertySetEnabled boolean
---@field bShowGizmo boolean
---@field bShowPlane boolean
---@field position FVector
---@field Rotation FQuat
local UWorkPlaneProperties = {}



