---@meta

---@class FTypedElementAssetDataReferencedOptions
---@field bOnlyTopLevelAsset boolean
local FTypedElementAssetDataReferencedOptions = {}



---@class FTypedElementIsSelectedOptions
---@field bAllowIndirect boolean
local FTypedElementIsSelectedOptions = {}



---@class FTypedElementSelectionNormalizationOptions
---@field bExpandGroups boolean
---@field bFollowAttachment boolean
local FTypedElementSelectionNormalizationOptions = {}



---@class FTypedElementSelectionOptions
---@field bAllowHidden boolean
---@field bAllowGroups boolean
---@field bAllowLegacyNotifications boolean
---@field bWarnIfLocked boolean
---@field bAllowSubRootSelection boolean
---@field ChildElementInclusionMethod ETypedElementChildInclusionMethod
local FTypedElementSelectionOptions = {}



---@class FTypedElementSelectionSetState
---@field CreatedFromSelectionSet TWeakObjectPtr<UTypedElementSelectionSet>
local FTypedElementSelectionSetState = {}



---@class ITypedElementAssetDataInterface : IInterface
local ITypedElementAssetDataInterface = {}

---@param InElementHandle FScriptTypedElementHandle
function ITypedElementAssetDataInterface:GetAssetData(InElementHandle) end
---@param InElementHandle FScriptTypedElementHandle
function ITypedElementAssetDataInterface:GetAllReferencedAssetDatas(InElementHandle) end


---@class ITypedElementHierarchyInterface : IInterface
local ITypedElementHierarchyInterface = {}

---@param InElementHandle FScriptTypedElementHandle
---@param bAllowCreate boolean
function ITypedElementHierarchyInterface:GetParentElement(InElementHandle, bAllowCreate) end
---@param InElementHandle FScriptTypedElementHandle
---@param OutElementHandles TArray<FScriptTypedElementHandle>
---@param bAllowCreate boolean
function ITypedElementHierarchyInterface:GetChildElements(InElementHandle, OutElementHandles, bAllowCreate) end


---@class ITypedElementObjectInterface : IInterface
local ITypedElementObjectInterface = {}

---@param InElementHandle FScriptTypedElementHandle
function ITypedElementObjectInterface:GetObjectClass(InElementHandle) end
---@param InElementHandle FScriptTypedElementHandle
function ITypedElementObjectInterface:GetObject(InElementHandle) end


---@class ITypedElementPrimitiveCustomDataInterface : IInterface
local ITypedElementPrimitiveCustomDataInterface = {}

---@param InElementHandle FScriptTypedElementHandle
---@param CustomDataIndex int32
---@param CustomDataValue float
---@param bMarkRenderStateDirty boolean
function ITypedElementPrimitiveCustomDataInterface:SetCustomDataValue(InElementHandle, CustomDataIndex, CustomDataValue, bMarkRenderStateDirty) end
---@param InElementHandle FScriptTypedElementHandle
---@param CustomDataFloats TArray<float>
---@param bMarkRenderStateDirty boolean
function ITypedElementPrimitiveCustomDataInterface:SetCustomData(InElementHandle, CustomDataFloats, bMarkRenderStateDirty) end


---@class ITypedElementSelectionInterface : IInterface
local ITypedElementSelectionInterface = {}

---@param InElementHandle FScriptTypedElementHandle
---@param InSelectionSet FScriptTypedElementListProxy
---@param InSelectionOptions FTypedElementSelectionOptions
function ITypedElementSelectionInterface:SelectElement(InElementHandle, InSelectionSet, InSelectionOptions) end
---@param InElementHandle FScriptTypedElementHandle
---@param InSelectionSet FScriptTypedElementListProxy
---@param InSelectionOptions FTypedElementIsSelectedOptions
function ITypedElementSelectionInterface:IsElementSelected(InElementHandle, InSelectionSet, InSelectionOptions) end
---@param InElementHandle FScriptTypedElementHandle
---@param InCurrentSelection FScriptTypedElementListProxy
---@param InSelectionMethod ETypedElementSelectionMethod
function ITypedElementSelectionInterface:GetSelectionElement(InElementHandle, InCurrentSelection, InSelectionMethod) end
---@param InElementHandle FScriptTypedElementHandle
---@param InSelectionSet FScriptTypedElementListProxy
---@param InSelectionOptions FTypedElementSelectionOptions
function ITypedElementSelectionInterface:DeselectElement(InElementHandle, InSelectionSet, InSelectionOptions) end
---@param InElementHandle FScriptTypedElementHandle
---@param InSelectionOptions FTypedElementSelectionOptions
function ITypedElementSelectionInterface:CanSelectElement(InElementHandle, InSelectionOptions) end
---@param InElementHandle FScriptTypedElementHandle
---@param InSelectionOptions FTypedElementSelectionOptions
function ITypedElementSelectionInterface:CanDeselectElement(InElementHandle, InSelectionOptions) end
---@param InElementHandle FScriptTypedElementHandle
---@param InSelectionSet FScriptTypedElementListProxy
function ITypedElementSelectionInterface:AllowSelectionModifiers(InElementHandle, InSelectionSet) end


---@class UTypedElementSelectionSet : UObject
---@field OnPreSelectionChange FTypedElementSelectionSetOnPreSelectionChange
---@field OnSelectionChange FTypedElementSelectionSetOnSelectionChange
local UTypedElementSelectionSet = {}

---@param InElementHandles TArray<FScriptTypedElementHandle>
---@param InSelectionOptions FTypedElementSelectionOptions
function UTypedElementSelectionSet:SetSelection(InElementHandles, InSelectionOptions) end
---@param InElementHandles TArray<FScriptTypedElementHandle>
---@param InSelectionOptions FTypedElementSelectionOptions
function UTypedElementSelectionSet:SelectElements(InElementHandles, InSelectionOptions) end
---@param InElementHandle FScriptTypedElementHandle
---@param InSelectionOptions FTypedElementSelectionOptions
function UTypedElementSelectionSet:SelectElement(InElementHandle, InSelectionOptions) end
---@param InSelectionState FTypedElementSelectionSetState
function UTypedElementSelectionSet:RestoreSelectionState(InSelectionState) end
---@param SelectionSet UTypedElementSelectionSet
function UTypedElementSelectionSet:OnPreChangeDynamic__DelegateSignature(SelectionSet) end
---@param SelectionSet UTypedElementSelectionSet
function UTypedElementSelectionSet:OnChangeDynamic__DelegateSignature(SelectionSet) end
---@param InBaseInterfaceType TSubclassOf<UInterface>
function UTypedElementSelectionSet:K2_GetSelectedElementHandles(InBaseInterfaceType) end
---@param InElementHandle FScriptTypedElementHandle
---@param InSelectionOptions FTypedElementIsSelectedOptions
function UTypedElementSelectionSet:IsElementSelected(InElementHandle, InSelectionOptions) end
---@param InRequiredClass UClass
function UTypedElementSelectionSet:HasSelectedObjects(InRequiredClass) end
---@param InBaseInterfaceType TSubclassOf<UInterface>
function UTypedElementSelectionSet:HasSelectedElements(InBaseInterfaceType) end
---@param InRequiredClass UClass
function UTypedElementSelectionSet:GetTopSelectedObject(InRequiredClass) end
---@param InElementHandle FScriptTypedElementHandle
---@param InSelectionMethod ETypedElementSelectionMethod
function UTypedElementSelectionSet:GetSelectionElement(InElementHandle, InSelectionMethod) end
---@param InRequiredClass UClass
function UTypedElementSelectionSet:GetSelectedObjects(InRequiredClass) end
function UTypedElementSelectionSet:GetNumSelectedElements() end
function UTypedElementSelectionSet:GetCurrentSelectionState() end
---@param InRequiredClass UClass
function UTypedElementSelectionSet:GetBottomSelectedObject(InRequiredClass) end
---@param InElementHandles TArray<FScriptTypedElementHandle>
---@param InSelectionOptions FTypedElementSelectionOptions
function UTypedElementSelectionSet:DeselectElements(InElementHandles, InSelectionOptions) end
---@param InElementHandle FScriptTypedElementHandle
---@param InSelectionOptions FTypedElementSelectionOptions
function UTypedElementSelectionSet:DeselectElement(InElementHandle, InSelectionOptions) end
---@param InRequiredClass UClass
function UTypedElementSelectionSet:CountSelectedObjects(InRequiredClass) end
---@param InBaseInterfaceType TSubclassOf<UInterface>
function UTypedElementSelectionSet:CountSelectedElements(InBaseInterfaceType) end
---@param InSelectionOptions FTypedElementSelectionOptions
function UTypedElementSelectionSet:ClearSelection(InSelectionOptions) end
---@param InElementHandle FScriptTypedElementHandle
---@param InSelectionOptions FTypedElementSelectionOptions
function UTypedElementSelectionSet:CanSelectElement(InElementHandle, InSelectionOptions) end
---@param InElementHandle FScriptTypedElementHandle
---@param InSelectionOptions FTypedElementSelectionOptions
function UTypedElementSelectionSet:CanDeselectElement(InElementHandle, InSelectionOptions) end
---@param InElementHandle FScriptTypedElementHandle
function UTypedElementSelectionSet:AllowSelectionModifiers(InElementHandle) end


---@class UTypedElementSelectionSetLibrary : UObject
local UTypedElementSelectionSetLibrary = {}

---@param SelectionSet UTypedElementSelectionSet
---@param ElementList FScriptTypedElementListProxy
---@param SelectionOptions FTypedElementSelectionOptions
function UTypedElementSelectionSetLibrary:SetSelectionFromList(SelectionSet, ElementList, SelectionOptions) end
---@param SelectionSet UTypedElementSelectionSet
---@param ElementList FScriptTypedElementListProxy
---@param SelectionOptions FTypedElementSelectionOptions
function UTypedElementSelectionSetLibrary:SelectElementsFromList(SelectionSet, ElementList, SelectionOptions) end
---@param SelectionSet UTypedElementSelectionSet
---@param NormalizationOptions FTypedElementSelectionNormalizationOptions
function UTypedElementSelectionSetLibrary:GetNormalizedSelection(SelectionSet, NormalizationOptions) end
---@param SelectionSet UTypedElementSelectionSet
---@param ElementList FScriptTypedElementListProxy
---@param NormalizationOptions FTypedElementSelectionNormalizationOptions
function UTypedElementSelectionSetLibrary:GetNormalizedElementList(SelectionSet, ElementList, NormalizationOptions) end
---@param SelectionSet UTypedElementSelectionSet
---@param ElementList FScriptTypedElementListProxy
---@param SelectionOptions FTypedElementSelectionOptions
function UTypedElementSelectionSetLibrary:DeselectElementsFromList(SelectionSet, ElementList, SelectionOptions) end


