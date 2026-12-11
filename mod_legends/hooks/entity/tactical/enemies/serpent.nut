::mods_hookExactClass("entity/tactical/enemies/serpent", function (o) {
	local create = o.create;
	o.create = function () {
		create();
		this.m.ExcludedInjuries.extend([
			"injury.cut_leg_muscles",
			"injury.split_shoulder",
			"injury.dislocated_shoulder",
			"injury.bruised_leg"
		]);
		local rolls = ::Legends.Items.extraLootChance(1);
		for (local i = 0; i < rolls; i++) {
			this.m.OnDeathLootTable.extend([
				[60, "scripts/items/misc/serpent_skin_item"],
				[40, "scripts/items/misc/glistening_scales_item"]
			]);
		}
		this.m.OnDeathLootTable.push([15, "scripts/items/loot/rainbow_scale_item"]);
	}

	local onInit = o.onInit;
	o.onInit = function () {
		onInit();
		if (::Legends.isLegendaryDifficulty()) {
			::Legends.Perks.grant(this, ::Legends.Perk.Dodge);
			::Legends.Perks.grant(this, ::Legends.Perk.LegendWindReader);
			::Legends.Perks.grant(this, ::Legends.Perk.LegendAlert);
			::Legends.Traits.grant(this, ::Legends.Trait.Fearless);
			::Legends.Traits.grant(this, ::Legends.Trait.Weasel);
		}
	}

	o.getLootForTile = function (_killer, _loot) {
		return this.actor.getLootForTile(_killer, _loot);
	}
});
