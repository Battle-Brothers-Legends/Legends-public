::mods_hookNewObject("crafting/crafting_manager", function (o) {
	local restoreCraft = function (_manager) {
		foreach (b in _manager.m.Blueprints) {
			try {
				b.craft <- b.legends_craft;
			} catch (e) {
				::logWarning("Blueprint " + b.getID() + " has no Legends craft function");
			}
		}
	}

	restoreCraft(o);

	local create = o.create;
	o.create = function () {
		create();
		restoreCraft(this);
	}
});
