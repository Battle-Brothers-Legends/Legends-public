::mods_hookExactClass("entity/tactical/enemies/schrat", function (o) {
	o.m.DroppableRunes <- [
		::Legends.Rune.LegendRsaEndurance,
		::Legends.Rune.LegendRsaSafety
	];

	local create = o.create;
	o.create = function () {
		create();
		local rolls = ::Legends.Items.extraLootChance(1);
		for (local i = 0; i < rolls; i++) {
			this.m.OnDeathLootTable.extend([
				[40, "scripts/items/misc/ancient_wood_item"],
				[40, "scripts/items/misc/glowing_resin_item"],
				[20, "scripts/items/misc/heart_of_the_forest_item"],
				[25, "scripts/items/loot/ancient_amber_item"]
			]);
		}
		local self = this;
		this.m.OnDeathLootTable.push([1, @() ::Legends.Items.getDroppableRunes(self.m.DroppableRunes)]);
	}

	o.getLootForTile = function (_killer, _loot) {
		return this.actor.getLootForTile(_killer, _loot);
	}

	local onInit = o.onInit;
	o.onInit = function () {
		onInit();
		if (::Legends.isLegendaryDifficulty()) {
			::Legends.Perks.grant(this, ::Legends.Perk.CripplingStrikes);
			::Legends.Perks.grant(this, ::Legends.Perk.CoupDeGrace);
			::Legends.Perks.grant(this, ::Legends.Perk.ShieldExpert);
			::Legends.Perks.grant(this, ::Legends.Perk.ShieldBash);
			::Legends.Perks.grant(this, ::Legends.Perk.LegendLacerate);
			::Legends.Perks.grant(this, ::Legends.Perk.LegendMasteryShields);
			::Legends.Traits.grant(this, ::Legends.Trait.Fearless);
		}
	}
});
