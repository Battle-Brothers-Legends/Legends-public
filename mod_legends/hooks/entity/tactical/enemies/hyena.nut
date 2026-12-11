::mods_hookExactClass("entity/tactical/enemies/hyena", function (o) {
	local create = o.create;
	o.create = function () {
		create();
		local rolls = ::Legends.Items.extraLootChance(1);
		for (local i = 0; i < rolls; i++) {
			this.m.OnDeathLootTable.extend([
				[30, "scripts/items/misc/hyena_fur_item"],
				[20, "scripts/items/misc/acidic_saliva_item"],
				[16, "scripts/items/supplies/strange_meat_item"]
			]);
		}
	}

	local onInit = o.onInit;
	o.onInit = function () {
		onInit();
		local b = this.m.BaseProperties;
		if (::Legends.isLegendaryDifficulty()) {
			this.m.ActionPoints = b.ActionPoints + 2;
			::Legends.Perks.grant(this, ::Legends.Perk.KillingFrenzy);
			::Legends.Traits.grant(this, ::Legends.Trait.Fearless);
			::Legends.Traits.grant(this, ::Legends.Trait.IronJaw);
		};
	}

	o.getLootForTile = function (_killer, _loot) {
		return this.actor.getLootForTile(_killer, _loot);
	}
});
