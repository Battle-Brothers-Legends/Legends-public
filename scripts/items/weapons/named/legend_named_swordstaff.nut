this.legend_named_swordstaff <- this.inherit("scripts/items/weapons/named/named_weapon", {
	m = {
		PossibleEffects = ["scripts/skills/effects/legend_named_block_effect"],
		EffectBounds = [ [8, 15] ],
		EffectTooltip = {
			Text = @(_item) ("[color=%positive%]+" + _item.m.EffectChanceOrBonus + "[/color] Block in melee" + ::Legends.Items.Named.getRangeOfSpecialEffect(_item, false)),
			Icon = "ui/icons/block.png"
		}
	},
	function create()
	{
		this.named_weapon.create();
		this.m.ID = "weapon.legend_named_swordstaff";
		this.m.NameList = ::Const.Strings.SpetumNames;
		this.m.Description = "This Swordstaff is especially well-crafted, and its blade would be worthy of even a noble";
		this.m.IconLarge = "weapons/melee/legend_swordstaff_01_named_01.png";
		this.m.Icon = "weapons/melee/legend_swordstaff_01_named_01_70x70.png";
		this.m.WeaponType = ::Const.Items.WeaponType.Sword | ::Const.Items.WeaponType.Polearm;
		this.m.SlotType = ::Const.ItemSlot.Mainhand;
		this.m.BlockedSlotType = ::Const.ItemSlot.Offhand;
		this.m.ItemType = ::Const.Items.ItemType.Named | ::Const.Items.ItemType.Weapon | ::Const.Items.ItemType.MeleeWeapon | ::Const.Items.ItemType.TwoHanded | ::Const.Items.ItemType.Defensive;
		this.m.AddGenericSkill = true;
		this.m.ShowQuiver = false;
		this.m.ShowArmamentIcon = true;
		this.m.ArmamentIcon = "icon_legend_named_swordstaff_01";
		this.m.Value = 4800;
		this.m.ShieldDamage = 0;
		this.m.Condition = 65.0;
		this.m.ConditionMax = 65.0;
		this.m.RangeMin = 1;
		this.m.RangeMax = 2;
		this.m.RangeIdeal = 1;
		this.m.StaminaModifier = -14;
		this.m.RegularDamage = 50;
		this.m.RegularDamageMax = 70;
		this.m.ArmorDamageMult = 1.0;
		this.m.DirectDamageMult = 0.25;
		this.m.ChanceToHitHead = 5;
		this.randomizeValues();
	}

	function onEquip()
	{
		this.named_weapon.onEquip();
		::Legends.Actives.grant(this, ::Legends.Active.Slash, function (_skill) {
			_skill.m.IsGreatSlash = true;
			_skill.m.IsStaffSlash = true;
		}.bindenv(this));
		::Legends.Actives.grant(this, ::Legends.Active.LegendRunThrough);
		::Legends.Actives.grant(this, ::Legends.Active.Strike, function (_skill) {
			_skill.m.IsStaffStrike = true;
		}.bindenv(this));
	}
});

