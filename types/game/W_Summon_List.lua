---@meta

---@class UW_Summon_List_C : UUserWidget
---@field UberGraphFrame FPointerToUberGraphFrame
---@field VerticalBox_27 UVerticalBox
---@field TimerHandle FTimerHandle
---@field WaitForSummonAsyncAction UAbilityAsync_WaitGameplayEvent
---@field WaitSummonAction UNG_AbilityAsync_WaitReplicatedGameplayEvent
local UW_Summon_List_C = {}

function UW_Summon_List_C:Clear() end
---@param Content UWidget
function UW_Summon_List_C:RemoveItemFromList(Content) end
---@param Payload FNG_ReplicatedGameplayEventData
function UW_Summon_List_C:EventReceived_40D3ACDA436B4BF13D60A58CCF78B8EC(Payload) end
function UW_Summon_List_C:Construct() end
function UW_Summon_List_C:OnOwningPlayerValid() end
function UW_Summon_List_C:Destruct() end
---@param EntryPoint int32
function UW_Summon_List_C:ExecuteUbergraph_W_Summon_List(EntryPoint) end


