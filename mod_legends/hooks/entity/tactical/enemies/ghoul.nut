::mods_hookExactClass("entity/tactical/enemies/ghoul", function (o) {
	local create = o.create;
	o.create = function () {
		create();
		local rolls = ::Legends.Items.extraLootChance(1);
		for (local i = 0; i < rolls; i++) {
			this.m.OnDeathLootTable.extend([
				[35, "scripts/items/misc/ghoul_teeth_item"],
				[35, "scripts/items/misc/ghoul_horn_item"],
				[30, "scripts/items/misc/ghoul_brain_item"]
			]);
		}
	}

	local onInit = o.onInit;
	o.onInit = function () {
		onInit();
		this.m.BaseProperties.IsImmuneToPoison = true;
		if (::Legends.isLegendaryDifficulty()) {
			::Legends.Perks.grant(this, ::Legends.Perk.LegendMuscularity);
			::Legends.Perks.grant(this, ::Legends.Perk.KillingFrenzy);
			::Legends.Traits.grant(this, ::Legends.Trait.Fearless);
		}
	}

	o.onAfterDeath = function (_tile) {
		if (this.m.Size < 3) {
			return;
		}

		local skill = ::Legends.Actives.get(this, ::Legends.Active.SwallowWhole);

		if (skill.getSwallowedEntity() == null) {
			return;
		}

		local e = skill.getSwallowedEntity();
		::Tactical.addEntityToMap(e, _tile.Coords.X, _tile.Coords.Y);
		e.getFlags().set("Devoured", false);
		if (e.getFlags().has("IsSummoned")) {
			return;
		}
		local slime = e.getSprite("dirt");
		slime.setBrush("bust_slime");
		slime.Visible = true;
	}

	o.getLootForTile = function (_killer, _loot) {
		if (::Math.rand(1, 100) <= (this.m.Size - 1) * 15) {
			_loot.push(this.new("scripts/items/loot/growth_pearls_item"));
		}
		return this.actor.getLootForTile(_killer, _loot);
	}
});
