this.legend_paladin_guest <- this.inherit("scripts/entity/tactical/player", {
	m = {},

	function isReallyKilled(_fatalityType) {
		return true;
	}

	function create() {
		this.m.Type = ::Const.EntityType.Footman;
		this.m.BloodType = ::Const.BloodType.Red;
		this.m.XP = ::Const.Tactical.Actor.Footman.XP;
		this.m.IsGuest = true;
		this.player.create();
		this.m.Faces = ::Const.Faces.AllMale;
		this.m.Hairs = ::Const.Hair.CommonMale;
		this.m.HairColors = ::Const.HairColors.All;
		this.m.Beards = ::Const.Beards.Tidy;
		this.m.AIAgent = ::new("scripts/ai/tactical/player_agent");
		this.m.AIAgent.setActor(this);
	}

	function onInit() {
		this.player.onInit();
		local b = this.m.BaseProperties;
		b.setValues(::Const.Tactical.Actor.Footman);
		b.TargetAttractionMult = 1.0;

		// grows a little stronger with the campaign
		local bonus = ::Math.min(12, ::World.getTime().Days / 25);
		b.MeleeSkill += bonus;
		b.RangedSkill += bonus;
		b.MeleeDefense += bonus / 2;
		b.RangedDefense += bonus / 2;
		b.Bravery += bonus;
		b.Hitpoints += bonus * 2;

		this.m.ActionPoints = b.ActionPoints;
		this.m.Hitpoints = b.Hitpoints;
		this.m.CurrentProperties = clone b;
		this.m.Talents.resize(::Const.Attributes.COUNT, 0);
		this.m.Attributes.resize(::Const.Attributes.COUNT, [
			0
		]);
		this.m.Name = ::MSU.Array.rand(::Const.Strings.CharacterNames);
		this.m.Title = ::MSU.Array.rand(["the Pious", "the Scholar", "the Preacher", "the Devoted", "the Quiet", "the Calm", "of the Light", "the Wise", "the Faithful", "the Paladin", "the Lightbringer"]);
		this.setAppearance();
		this.getSprite("socket").setBrush("bust_base_military");

		foreach (perk in ["ShieldExpert", "BattleForged", "Brawny", "Rotation", "Recover", "Underdog", "FortifiedMind", "SpecMace", "LegendReturnFavor", "LegendClarity", "LegendAssuredConquest", "LegendMindOverBody", "LegendTrueBeliever"]) {
			::Legends.Perks.grant(this, ::Legends.Perk[perk]);
		}
		::Legends.Traits.grant(this, ::Legends.Trait.Fearless);
		::Legends.Actives.grant(this, ::Legends.Active.LegendHolyFlame);
		::Legends.Actives.grant(this, ::Legends.Active.LegendPrayerOfHope);
		::Legends.Actives.grant(this, ::Legends.Active.LegendPrayerOfFaith);
	}

	function assignRandomEquipment() {
		local banner = ::World.FactionManager.getFaction(this.getFaction()).getBanner();
		this.m.Surcoat = banner;
		this.getSprite("surcoat").setBrush("surcoat_" + (banner < 10 ? "0" + banner : banner));

		local late = ::World.getTime().Days > 90;
		this.getItems().equip(::new("scripts/items/weapons/" + (late ? "winged_mace" : "morning_star")));

		local shield = ::new("scripts/items/shields/faction_heater_shield");
		shield.setFaction(banner);
		this.getItems().equip(shield);

		this.getItems().equip(::Legends.Items.pickArmor(late ? [
			[1, ::Legends.Armor.Standard.reinforced_mail_hauberk],
			[1, ::Legends.Armor.Standard.scale_armor]
		] : [
			[1, ::Legends.Armor.Standard.mail_hauberk],
			[1, ::Legends.Armor.Standard.mail_shirt]
		]));
		this.getItems().equip(::Legends.Items.pickHelmet([
			[1, ::Legends.Helmet.Standard.kettle_hat_with_mail],
			[1, ::Legends.Helmet.Standard.flat_top_with_mail],
			[1, ::Legends.Helmet.Standard.nasal_helmet_with_mail]
		]));
	}
});
