this.legend_named_longsword <- this.inherit("scripts/items/weapons/named/named_weapon", {
	m = {
		StunChance = 0,
		PossibleEffects = ["scripts/skills/effects/legend_named_block_effect"],
		EffectBounds = [ [8, 15] ],
		EffectTooltip = {
			Text = @(_item) ("[color=%positive%]+" + _item.m.EffectChanceOrBonus + "[/color] Block" + ::Legends.Items.Named.getRangeOfSpecialEffect(_item, false)),
			Icon = "ui/icons/block.png"
		}
	},

	function create() {
		this.named_weapon.create();
		this.m.Variants = [1, 2, 3, 4];
		this.m.ID = "weapon.legend_named_longsword";
		this.m.NameList = ::Const.Strings.GreatswordNames;
		this.m.Description = "This longsword is a marvel to look at. The long blade is rigid and sturdy, but trades nothing in balance. Lends itself well to a diverse array of fighting moves.";
		this.m.Categories = "Sword, Two-Handed";
		this.m.WeaponType = ::Const.Items.WeaponType.Sword;
		this.m.SlotType = ::Const.ItemSlot.Mainhand;
		this.m.BlockedSlotType = ::Const.ItemSlot.Offhand;
		this.m.ItemType = ::Const.Items.ItemType.Named | ::Const.Items.ItemType.Weapon | ::Const.Items.ItemType.MeleeWeapon | ::Const.Items.ItemType.TwoHanded;
		this.m.IsAgainstShields = false;
		this.m.IsAoE = false;
		this.m.AddGenericSkill = true;
		this.m.ShowQuiver = false;
		this.m.ShowArmamentIcon = true;
		this.m.Value = 3300;
		this.m.ShieldDamage = 0;
		this.m.Condition = 60.0;
		this.m.ConditionMax = 60.0;
		this.m.StaminaModifier = -8;
		this.m.RegularDamage = 50;
		this.m.RegularDamageMax = 75;
		this.m.ArmorDamageMult = 0.8;
		this.m.DirectDamageMult = 0.25;
		this.m.ChanceToHitHead = 5;
		this.setVariant(this.m.Variants[::Math.rand(0, this.m.Variants.len() - 1)]);
		this.randomizeValues();
	}

	function updateVariant() {
		this.m.Icon = "weapons/melee/named_longsword_0" + this.m.Variant + "_70x70.png";
		this.m.IconLarge = "weapons/melee/named_longsword_0" + this.m.Variant + ".png";
		this.m.ArmamentIcon = "icon_named_longsword_0" + this.m.Variant;
	}

	function onEquip() {
		this.named_weapon.onEquip();
		::Legends.Actives.grant(this, ::Legends.Active.Slash, function (_skill) {
			_skill.m.IsGreatSlash = true;
		}.bindenv(this));
		::Legends.Actives.grant(this, ::Legends.Active.Riposte);
		::Legends.Actives.grant(this, ::Legends.Active.LegendHalfsword);
		::Legends.Actives.grant(this, ::Legends.Active.Hammer, function (_skill) {
			_skill.m.IsMordhau = true;
		}.bindenv(this));
	}

});
