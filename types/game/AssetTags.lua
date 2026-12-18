---@meta

---@class UAssetTagsSubsystem : UEngineSubsystem
local UAssetTagsSubsystem = {}

---@param AssetPath FSoftObjectPath
function UAssetTagsSubsystem:K2_GetCollectionsContainingAsset(AssetPath) end
---@param AssetPtr UObject
function UAssetTagsSubsystem:GetCollectionsContainingAssetPtr(AssetPtr) end
---@param AssetData FAssetData
function UAssetTagsSubsystem:GetCollectionsContainingAssetData(AssetData) end
---@param AssetPathName FName
function UAssetTagsSubsystem:GetCollectionsContainingAsset(AssetPathName) end
function UAssetTagsSubsystem:GetCollections() end
---@param Name FName
function UAssetTagsSubsystem:GetAssetsInCollection(Name) end
---@param Name FName
function UAssetTagsSubsystem:CollectionExists(Name) end


