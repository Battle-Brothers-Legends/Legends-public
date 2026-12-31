::mods_hookExactClass("entity/tactical/enemies/direwolf_high", function (o) {
	o.create = function () {
		this.direwolf.create();
		local rolls = ::Legends.Items.extraLootChance(1);
		for (local i = 0; i < rolls; i++) {
			this.m.OnDeathLootTable.push([20, "scripts/items/loot/sabertooth_item"]);
		}
	}

	local onInit = o.onInit;
	o.onInit = function () {
		onInit();
		if (::Legends.isLegendaryDifficulty()) {
			::Legends.Perks.grant(this, ::Legends.Perk.KillingFrenzy);
			::Legends.Effects.grant(this, ::Legends.Effect.LegendLightningReflexes);
		}
	}
});
