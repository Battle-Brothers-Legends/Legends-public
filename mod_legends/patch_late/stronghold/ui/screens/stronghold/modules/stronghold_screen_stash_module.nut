local stash = ::Stronghold.StrongholdScreen.getModule("StashModule");

local onRepairItem = stash.onRepairItem;
stash.onRepairItem <- function (_itemIndex) {
	local result = onRepairItem(_itemIndex);
	return result == null ? { Item = null } : result;
}
