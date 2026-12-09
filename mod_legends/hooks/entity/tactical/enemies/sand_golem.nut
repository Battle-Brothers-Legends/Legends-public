::mods_hookExactClass("entity/tactical/enemies/sand_golem", function (o) {
	local create = o.create;
	o.create = function () {
		create();
		this.m.OnDeathLootTable.extend([
			[10, "scripts/items/loot/glittering_rock_item"],
			[5, "scripts/items/trade/uncut_gems_item"]
		]);
		local rolls = ::Legends.Items.extraLootChance(::Math.rand(0, 1));
		for (local i = 0; i < rolls; i++) {
			this.m.OnDeathLootTable.push([100, "scripts/items/misc/sulfurous_rocks_item"]);
		};
	}

	local onInit = o.onInit;
	o.onInit = function () {
		onInit();
		if (::Legends.isLegendaryDifficulty()) {
			::Legends.Perks.grant(this, ::Legends.Perk.LegendLastStand);
			::Legends.Traits.grant(this, ::Legends.Trait.Fearless);
			::Legends.Traits.grant(this, ::Legends.Trait.Determined);
		}
	}

	o.getLootForTile = function (_killer, _loot) {
		return this.actor.getLootForTile(_killer, _loot);
	}
});
