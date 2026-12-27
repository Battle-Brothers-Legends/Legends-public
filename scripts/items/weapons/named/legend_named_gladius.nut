this.legend_named_gladius <- this.inherit("scripts/items/weapons/named/named_weapon", {
	m = {
		PossibleEffects = ["scripts/skills/effects/legend_named_block_effect"],
		EffectBounds = [ [4, 8] ],
		EffectTooltip = {
			Text = @(_item) ("[color=%positive%]+" + _item.m.EffectChanceOrBonus + "[/color] Block in melee" + ::Legends.Items.Named.getRangeOfSpecialEffect(_item, false)),
			Icon = "ui/icons/block.png"
		}
	},
	function create()
	{
		this.named_weapon.create();
		this.m.ID = "weapon.legend_named_gladius";
		this.m.NameList = ::Const.Strings.SwordNames;
		this.m.Description = "A straight blade of ancient origin. The grip and pommel are ornate and most likely from a nobleman.";
		this.m.IconLarge = "weapons/melee/legend_gladius_named_01.png";
		this.m.Icon = "weapons/melee/legend_gladius_named_01_70x70.png";
		this.m.WeaponType = ::Const.Items.WeaponType.Sword;
		this.m.SlotType = ::Const.ItemSlot.Mainhand;
		this.m.ItemType = ::Const.Items.ItemType.Named | ::Const.Items.ItemType.Weapon | ::Const.Items.ItemType.MeleeWeapon | ::Const.Items.ItemType.OneHanded;
		this.m.IsDoubleGrippable = true;
		this.m.AddGenericSkill = true;
		this.m.ShowQuiver = false;
		this.m.ShowArmamentIcon = true;
		this.m.ArmamentIcon = "icon_legend_gladius_named_01";
		this.m.Value = 3200;
		this.m.Condition = 54.0;
		this.m.ConditionMax = 54.0;
		this.m.StaminaModifier = -8;
		this.m.RegularDamage = 43;
		this.m.RegularDamageMax = 48;
		this.m.ArmorDamageMult = 0.8;
		this.m.DirectDamageMult = 0.2;
		this.randomizeValues();
	}

	// function getTooltip()
	// {
	// 	local result = this.named_weapon.getTooltip();
	// 	if (this.m.PossibleEffectIdx == 0)
	// 	{
	// 		result.push({
	// 			id = 12,
	// 			type = "text",
	// 			icon = "ui/icons/melee_skill.png",
	// 			text = "[color=%positive%]+" + this.m.EffectChanceOrBonus + "%[/color] Chance to Riposte on Turn Start" + ::Legends.Items.Named.getRangeOfSpecialEffect(this)
	// 		});
	// 	}
	// 	return result;
	// }

	function onEquip()
	{
		this.named_weapon.onEquip();
		::Legends.Actives.grant(this, ::Legends.Active.Slash);
		::Legends.Actives.grant(this, ::Legends.Active.LegendGut);
		::Legends.Actives.grant(this, ::Legends.Active.LegendHalfsword);
		::Legends.Actives.grant(this, ::Legends.Active.Hammer, function (_skill) {
			_skill.m.IsMordhau = true;
		}.bindenv(this));
	}

	function onUpdateProperties( _properties )
	{
		this.named_weapon.onUpdateProperties(_properties);
	}

});

