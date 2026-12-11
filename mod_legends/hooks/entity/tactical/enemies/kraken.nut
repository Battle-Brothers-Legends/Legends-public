::mods_hookExactClass("entity/tactical/enemies/kraken", function (o) {
	local create = o.create;
	o.create = function () {
		create();
		local rolls = ::Legends.Items.extraLootChance();
		for (local i = 0; i < rolls; i++) {
			this.m.OnDeathLootTable.push([40, "scripts/items/misc/kraken_horn_plate_item"]);
		}
		this.m.OnDeathLootTable.extend([
			[100, "scripts/items/misc/kraken_horn_plate_item"],
			[100, "scripts/items/misc/kraken_horn_plate_item"],
			[100, "scripts/items/misc/kraken_tentacle_item"]
		]);
	}

	local onInit = o.onInit;
	o.onInit = function () {
		onInit();
		this.m.BaseProperties.IsAffectedByRain = false;
		::Legends.Perks.grant(this, ::Legends.Perk.LegendClarity);
	}

	o.getLootForTile = function (_killer, _loot) {
		return this.actor.getLootForTile(_killer, _loot);
	}
});
