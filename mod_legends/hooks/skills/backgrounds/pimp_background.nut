::mods_hookExactClass("skills/backgrounds/pimp_background", function(o) {
	o.create = function() {
		this.character_background.create();
		::Legends.Backgrounds.onCreate(this, ::Legends.Background.Pimp);
		this.m.Excluded = [
			::Legends.Traits.getID(::Legends.Trait.Huge),
			::Legends.Traits.getID(::Legends.Trait.FearUndead),
			::Legends.Traits.getID(::Legends.Trait.FearBeasts),
			::Legends.Traits.getID(::Legends.Trait.FearGreenskins),
			::Legends.Traits.getID(::Legends.Trait.LegendFearNobles),
			::Legends.Traits.getID(::Legends.Trait.HateUndead),
			::Legends.Traits.getID(::Legends.Trait.HateGreenskins),
			::Legends.Traits.getID(::Legends.Trait.HateBeasts),
			::Legends.Traits.getID(::Legends.Trait.LegendHateNobles),
			::Legends.Traits.getID(::Legends.Trait.IronJaw),
			::Legends.Traits.getID(::Legends.Trait.Clubfooted),
			::Legends.Traits.getID(::Legends.Trait.Insecure),
			::Legends.Traits.getID(::Legends.Trait.Brute),
			::Legends.Traits.getID(::Legends.Trait.Athletic),
			::Legends.Traits.getID(::Legends.Trait.IronLungs),
			::Legends.Traits.getID(::Legends.Trait.Strong),
			::Legends.Traits.getID(::Legends.Trait.Tough),
			::Legends.Traits.getID(::Legends.Trait.Cocky),
			::Legends.Traits.getID(::Legends.Trait.Dexterous),
			::Legends.Traits.getID(::Legends.Trait.Dumb),
			::Legends.Traits.getID(::Legends.Trait.Deathwish),
			::Legends.Traits.getID(::Legends.Trait.Bloodthirsty)
		];
		this.m.Faces = ::Const.Faces.AllWhiteMale;
		this.m.Hairs = ::Const.Hair.TidyMale;
		this.m.HairColors = ::Const.HairColors.All;
		this.m.Beards = ::Const.Beards.Tidy;

		this.m.BackgroundType = ::Const.BackgroundType.OffendedByViolence | ::Const.BackgroundType.Outlaw;
		this.m.AlignmentMin = ::Const.LegendMod.Alignment.Dreaded;
		this.m.AlignmentMax = ::Const.LegendMod.Alignment.Notorious;
		this.m.Bodies = ::Const.Bodies.Thick;
	}

	o.getTooltip = function() {
		return this.character_background.getTooltip();
	}

	o.onBuildDescription <- function() {
		return "";
	}

	o.onChangeAttributes = function() {
		return ::Legends.Backgrounds.getStats(::Legends.Background.Pimp);
	}

	o.onAddEquipment = function() {
		local items = this.getContainer().getActor().getItems();
		items.equip(::Legends.Items.pickArmor([
			[1, ::Legends.Armor.Standard.noble_tunic]
		]));
		items.equip(::Legends.Items.pickHelmet([
			[1, ::Legends.Helmet.Standard.pimp_hat]
		]));
	}

});

