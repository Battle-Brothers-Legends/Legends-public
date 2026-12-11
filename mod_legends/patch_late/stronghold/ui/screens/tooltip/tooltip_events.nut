::mods_hookNewObject("ui/screens/tooltip/tooltip_events", function (o) {
	local tactical_helper_addHintsToTooltip = o.tactical_helper_addHintsToTooltip;
	o.tactical_helper_addHintsToTooltip = function (_activeEntity, _entity, _item, _itemOwner, _ignoreStashLocked = false) {
		// Stronghold asks the world state for the current town, there is none in a scenario started from the main menu
		if (!("State" in ::World) || ::World.State == null) {
			return this.legends_addHintsToTooltip(_activeEntity, _entity, _item, _itemOwner, _ignoreStashLocked);
		}
		return tactical_helper_addHintsToTooltip(_activeEntity, _entity, _item, _itemOwner, _ignoreStashLocked);
	}
});
