::mods_hookExactClass("entity/tactical/enemies/hyena_high", function (o) {
	o.create = function () {
		this.hyena.create();
		this.m.IsHigh = true;
		this.m.OnDeathLootTable.push([20, "scripts/items/loot/sabertooth_item"]);
	}
});
