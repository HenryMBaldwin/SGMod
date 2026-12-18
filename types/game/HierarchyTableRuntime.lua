---@meta

---@class FHierarchyTableEntryData
---@field OwnerTable UHierarchyTable
---@field Payload TOptional<FInstancedStruct>
---@field Identifier FName
---@field Parent int32
---@field TablePayload FInstancedStruct
local FHierarchyTableEntryData = {}



---@class FHierarchyTable_ElementType
local FHierarchyTable_ElementType = {}


---@class FHierarchyTable_ElementType_Float : FHierarchyTable_ElementType
---@field Value float
local FHierarchyTable_ElementType_Float = {}



---@class FHierarchyTable_TablePayloadType
local FHierarchyTable_TablePayloadType = {}


---@class FHierarchyTable_TableType
local FHierarchyTable_TableType = {}


---@class FHierarchyTable_TableType_Default : FHierarchyTable_TableType
local FHierarchyTable_TableType_Default = {}


---@class UHierarchyTable : UObject
---@field TableMetadata FInstancedStruct
---@field ElementType UScriptStruct
---@field TableData TArray<FHierarchyTableEntryData>
---@field HierarchyGuid FGuid
local UHierarchyTable = {}



