::mods_hookExactClass("entity/tactical/enemies/hexe", function (o) {
	o.m.DroppableRunes <- [
		::Legends.Rune.LegendRshClarity,
		::Legends.Rune.LegendRshBravery,
		::Legends.Rune.LegendRshLuck
	];

	local create = o.create;
	o.create = function () {
		create();
		local rolls = ::Legends.Items.extraLootChance(1);
		for (local i = 0; i < rolls; i++) {
			this.m.OnDeathLootTable.extend([
				[35, "scripts/items/misc/witch_hair_item"],
				[35, "scripts/items/misc/mysterious_herbs_item"],
				[30, "scripts/items/misc/poisoned_apple_item"]
			]);
		}
		local self = this;
		this.m.OnDeathLootTable.extend([
			[1, @() ::Legends.Items.getDroppableRunes(self.m.DroppableRunes)],
			[0.5, "scripts/items/misc/legend_ancient_scroll_item"],
			[30, "scripts/items/loot/jade_broche_item"],
			[20, "scripts/items/supplies/black_marsh_stew_item"]
		]);
	}

	local onInit = o.onInit;
	o.onInit = function () {
		onInit();
		local b = this.m.BaseProperties;
		::Legends.Actives.grant(this, ::Legends.Active.Wither);

		if (::Legends.isLegendaryDifficulty()) {
			this.m.BaseProperties.IsImmuneToStun = true;
			::Legends.Perks.grant(this, ::Legends.Perk.InspiringPresence);
			::Legends.Perks.grant(this, ::Legends.Perk.LegendWindReader);
			::Legends.Actives.grant(this, ::Legends.Active.LegendMagicMissile);
			::Legends.Traits.grant(this, ::Legends.Trait.Fearless);
			b.Initiative += 50;
			b.RangedSkill += 75;
			b.Stamina += 70;
		}
	}

	o.getLootForTile = function (_killer, _loot) {
		return this.actor.getLootForTile(_killer, _loot);
	}

	o.assignRandomEquipment = function () {
		this.m.Items.equip(this.new("scripts/items/weapons/greenskins/goblin_staff"));
	}
});
