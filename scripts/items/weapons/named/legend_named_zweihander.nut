this.legend_named_zweihander <- this.inherit("scripts/items/weapons/named/named_weapon", {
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
		this.m.ID = "weapon.legend_named_zweihander";
		this.m.NameList = ::Const.Strings.GreatswordNames;
		this.m.Description = "This zweihander is a true masterpiece, with a blade that is both flexible and easy to swing, but also delivers devastating blows to whoever is unlucky enough to get in range.";
		this.m.Categories = "Sword, Two-Handed";
		this.m.WeaponType = ::Const.Items.WeaponType.Sword;
		this.m.SlotType = ::Const.ItemSlot.Mainhand;
		this.m.BlockedSlotType = ::Const.ItemSlot.Offhand;
		this.m.ItemType = ::Const.Items.ItemType.Named | ::Const.Items.ItemType.Weapon | ::Const.Items.ItemType.MeleeWeapon | ::Const.Items.ItemType.TwoHanded;
		this.m.IsAgainstShields = true;
		this.m.IsAoE = true;
		this.m.AddGenericSkill = true;
		this.m.ShowQuiver = false;
		this.m.ShowArmamentIcon = true;
		this.m.Value = 4600;
		this.m.ShieldDamage = 16;
		this.m.Condition = 72.0;
		this.m.ConditionMax = 72.0;
		this.m.StaminaModifier = -12;
		this.m.RegularDamage = 85;
		this.m.RegularDamageMax = 100;
		this.m.ArmorDamageMult = 1.0;
		this.m.DirectDamageMult = 0.25;
		this.m.ChanceToHitHead = 5;
		this.setVariant(this.m.Variants[::Math.rand(0, this.m.Variants.len() - 1)]);
		this.randomizeValues();
	}

	function updateVariant() {
		this.m.Icon = "weapons/melee/named_zweihander_0" + this.m.Variant + "_70x70.png";
		this.m.IconLarge = "weapons/melee/named_zweihander_0" + this.m.Variant + ".png";
		this.m.ArmamentIcon = "icon_named_zweihander_0" + this.m.Variant;
	}

	function onEquip() {
		this.named_weapon.onEquip();
		::Legends.Actives.grant(this, ::Legends.Active.OverheadStrike, function (_skill) {
			_skill.setStunChance(this.m.StunChance);
		}.bindenv(this));
		::Legends.Actives.grant(this, ::Legends.Active.Split);
		::Legends.Actives.grant(this, ::Legends.Active.Swing);
		::Legends.Actives.grant(this, ::Legends.Active.SplitShield, function (_skill) {
			_skill.m.ActionPointCost = 6;
			_skill.setFatigueCost(_skill.getFatigueCostRaw() + 5);
		}.bindenv(this));
	}

});

