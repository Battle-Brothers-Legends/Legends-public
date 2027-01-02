::mods_hookExactClass("entity/tactical/humans/barbarian_chosen", function (o) {
	local onInit = o.onInit;
	o.onInit = function () {
		onInit();
		local b = this.m.BaseProperties;
		::Legends.Perks.grant(this, ::Legends.Perk.Adrenaline);
		::Legends.Perks.remove(this, ::Legends.Perk.Anticipation);
		::Legends.Perks.grant(this, ::Legends.Perk.LegendWindReader);
		::Legends.Perks.grant(this, ::Legends.Perk.HoldOut);
		::Legends.Perks.grant(this, ::Legends.Perk.Recover);
		::Legends.Perks.grant(this, ::Legends.Perk.Brawny);
		::Legends.Perks.grant(this, ::Legends.Perk.Bullseye);
		::Legends.Perks.grant(this, ::Legends.Perk.QuickHands);
		::Legends.Perks.grant(this, ::Legends.Perk.Pathfinder);
		::Legends.Perks.grant(this, ::Legends.Perk.CoupDeGrace);
		::Legends.Perks.grant(this, ::Legends.Perk.Berserk);
		::Legends.Perks.grant(this, ::Legends.Perk.CripplingStrikes);
		::Legends.Perks.grant(this, ::Legends.Perk.LegendMuscularity);
		::Legends.Perks.grant(this, ::Legends.Perk.Underdog);
		::Legends.Perks.grant(this, ::Legends.Perk.BattleForged);
		::Legends.Actives.grant(this, ::Legends.Active.BarbarianFury);
		::Legends.Perks.grant(this, ::Legends.Perk.Relentless);
		if (::Legends.isLegendaryDifficulty()) {
			::Legends.Perks.grant(this, ::Legends.Perk.Overwhelm);
			::Legends.Perks.grant(this, ::Legends.Perk.LegendOnslaught);
			::Legends.Perks.grant(this, ::Legends.Perk.LegendAlert);
			::Legends.Perks.grant(this, ::Legends.Perk.LegendBalance);
			::Legends.Perks.grant(this, ::Legends.Perk.Backstabber);
			::Legends.Perks.grant(this, ::Legends.Perk.LegendMasteryUnarmed);
			::Legends.Traits.grant(this, ::Legends.Trait.Fearless);
		}
		this.m.Hitpoints = b.Hitpoints * 1.25;
		::Legends.S.scaleBaseProperties(b);
	};

	o.assignRandomEquipment = function () {
		local weapons = ::Const.Items.NamedBarbarianWeaponsHigh;
		local armor = ::Const.Items.NamedBarbarianArmors;
		local helmets = ::Const.Items.NamedBarbarianHelmets;

		this.m.Items.equip(::new("scripts/items/" + ::Legends.Array.rand(weapons)));
		local runeSelection = [
			::Legends.Rune.LegendRswBleeding,
			::Legends.Rune.LegendRswPoison,
			::Legends.Rune.LegendRswAccuracy,
			::Legends.Rune.LegendRswPower
		];
		local rune = ::Legends.Items.generateRune(runeSelection, this.m.IsMiniboss);
		rune.onUse(this, null, false);

		this.m.Items.equip(::Legends.Items.pickArmor(::Legends.Items.convNameToList(armor)));
		runeSelection = [
			::Legends.Rune.LegendRshBravery,
			::Legends.Rune.LegendRsaEndurance,
			::Legends.Rune.LegendRsaSafety
		];
		rune = ::Legends.Items.generateRune(runeSelection, this.m.IsMiniboss);
		rune.onUse(this, null, false);

		this.m.Items.equip(::Legends.Items.pickHelmet(::Legends.Items.convNameToList(helmets)));
		runeSelection = [
			::Legends.Rune.LegendRshClarity,
			::Legends.Rune.LegendRshBravery,
			::Legends.Rune.LegendRshLuck
		];
		rune = ::Legends.Items.generateRune(runeSelection, this.m.IsMiniboss);
		rune.onUse(this, null, false);
	};

	o.makeMiniboss = function () {
		if (!this.actor.makeMiniboss()) {
			return false;
		}

		this.getSprite("miniboss").setBrush("bust_miniboss");
		return true;
	};
});
