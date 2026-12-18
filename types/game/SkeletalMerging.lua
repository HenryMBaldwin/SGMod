---@meta

---@class FSkeletalMeshMergeParams
---@field MeshSectionMappings TArray<FSkelMeshMergeSectionMapping>
---@field UVTransformsPerMesh TArray<FSkelMeshMergeMeshUVTransforms>
---@field MeshesToMerge TArray<USkeletalMesh>
---@field StripTopLODS int32
---@field bNeedsCpuAccess boolean
---@field bSkeletonBefore boolean
---@field Skeleton USkeleton
local FSkeletalMeshMergeParams = {}



---@class FSkeletonMergeParams
---@field SkeletonsToMerge TArray<USkeleton>
---@field bMergeSockets boolean
---@field bMergeVirtualBones boolean
---@field bMergeCurveNames boolean
---@field bMergeBlendProfiles boolean
---@field bMergeAnimSlotGroups boolean
---@field bCheckSkeletonsCompatibility boolean
local FSkeletonMergeParams = {}



---@class USkeletalMergingLibrary : UBlueprintFunctionLibrary
local USkeletalMergingLibrary = {}

---@param Params FSkeletonMergeParams
function USkeletalMergingLibrary:MergeSkeletons(Params) end
---@param Params FSkeletalMeshMergeParams
function USkeletalMergingLibrary:MergeMeshes(Params) end


