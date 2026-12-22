::mods_hookExactClass("items/weapons/named/named_goblin_spear", function (o) {
	o.m.PossibleEffects <- ["scripts/skills/effects/legend_named_block_effect"];
	o.m.EffectBounds <- [ [8, 15] ];
	o.m.EffectTooltip <- {
		Text = @(_item)"[color=%positive%]+" + _item.m.EffectChanceOrBonus + "[/color] Block in melee" + ::Legends.Items.Named.getRangeOfSpecialEffect(_item, false),
		Icon = "ui/icons/block.png"
	};

	local create = o.create;
	o.create = function () {
		create();
		this.m.Description = "A masterfully crafted goblin glaive. Accurate, fast and deadly in the hands of any skilled fighter.";
		this.m.WeaponType = ::Const.Items.WeaponType.Sword | ::Const.Items.WeaponType.Polearm;
		this.m.SlotType = ::Const.ItemSlot.Mainhand;
		this.m.BlockedSlotType = ::Const.ItemSlot.Offhand;
		this.m.ItemType = ::Const.Items.ItemType.Named | ::Const.Items.ItemType.Weapon | ::Const.Items.ItemType.MeleeWeapon | ::Const.Items.ItemType.TwoHanded | ::Const.Items.ItemType.Defensive;
		this.setCategories("Sword/Polearm, Two-Handed");
		this.m.IsDoubleGrippable = false;
		this.m.IsAoE = true;
		this.m.Value = 3000;
		this.m.RangeMin = 1;
		this.m.RangeMax = 1;
		this.m.RangeIdeal = 1;
	}

	o.randomizeValues <- function () {
		this.m.StaminaModifier = -10;
		this.m.Condition = 48.0;
		this.m.ConditionMax = 48.0;
		this.m.RegularDamage = 35;
		this.m.RegularDamageMax = 65;

		this.named_weapon.randomizeValues();
	}

	o.onEquip = function () {
		this.named_weapon.onEquip();
		::Legends.Actives.grant(this, ::Legends.Active.LegendBreach, function (_skill) {
			_skill.m.IsGreatBreachSlash = true;
			_skill.m.Icon = "skills/legend_spear_breach.png";
			_skill.m.IconDisabled = "skills/legend_spear_breach_bw.png";
			_skill.m.Overlay = "legend_spear_breach";
		}.bindenv(this));
		::Legends.Actives.grant(this, ::Legends.Active.Rupture, function (_skill) {
			_skill.m.IsMeleeRupture = true;
		}.bindenv(this));
		::Legends.Actives.grant(this, ::Legends.Active.LegendRunThrough, function (_skill) {
			_skill.m.Icon = "skills/skewer_general.png";
			_skill.m.IconDisabled = "skills/skewer_general_bw.png";
			_skill.m.Overlay = "skewer_general";
		}.bindenv(this));
	}
});
