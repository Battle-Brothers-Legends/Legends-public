::mods_hookBaseClass("crafting/blueprint", function (o) {
	while (!("ID" in o.m)) o = o[o.SuperName];

	o.getIngredientStashes <- function () {
		local ret = [::World.Assets.getStash()];
		local town = ("State" in ::World) && ::World.State != null ? ::World.State.getCurrentTown() : null;

		if (town != null && ::MSU.isKindOf(town, "stronghold_player_base")) {
			local warehouse = town.getWarehouse();

			if (warehouse != null && warehouse.getStash() != null) {
				ret.push(warehouse.getStash());
			}
		}

		return ret;
	}

	o.legends_craft <- o.craft;
});
