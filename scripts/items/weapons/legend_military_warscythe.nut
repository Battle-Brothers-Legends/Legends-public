this.legend_military_warscythe <- this.inherit("scripts/items/weapons/weapon", {
	m = {},

	function create() {
		this.weapon.create();
		this.m.ID = "weapon.legend_military_warscythe";
		this.m.Name = "Warscythe";
		this.m.Description = "A sharp curved blade attached to a long pole, used to deliver deep sweeping strikes over some distance. Mass produced for militias and noble armies, the sturdy design still betrays its farming origin.";
		this.m.Categories = "Cleaver/Polearm, Two-Handed";
		this.m.WeaponType = ::Const.Items.WeaponType.Cleaver | ::Const.Items.WeaponType.Polearm;
		this.m.Variant = ::Math.rand(2, 3);
		this.updateVariant();
		this.m.SlotType = ::Const.ItemSlot.Mainhand;
		this.m.BlockedSlotType = ::Const.ItemSlot.Offhand;
		this.m.ItemType = ::Const.Items.ItemType.Weapon | ::Const.Items.ItemType.MeleeWeapon | ::Const.Items.ItemType.TwoHanded;
		this.m.IsAoE = true;
		this.m.AddGenericSkill = true;
		this.m.ShowQuiver = false;
		this.m.ShowArmamentIcon = true;
		this.m.Value = 1350;
		this.m.ShieldDamage = 0;
		this.m.StaminaModifier = -14;
		this.m.RangeMin = 1;
		this.m.RangeMax = 2;
		this.m.RangeIdeal = 2;
		this.m.Condition = 72.0;
		this.m.ConditionMax = 72.0;
		this.m.RegularDamage = 65;
		this.m.RegularDamageMax = 85;
		this.m.ArmorDamageMult = 1.05;
		this.m.DirectDamageMult = 0.3;
	}

	function updateVariant() {
		this.m.IconLarge = "weapons/melee/warscythe_0" + this.m.Variant + ".png";
		this.m.Icon = "weapons/melee/warscythe_0" + this.m.Variant + "_70x70.png";
		local armament = [0, 1, 3, 2];
		this.m.ArmamentIcon = "icon_warscythe_0" + armament[this.m.Variant];
	}

	function onEquip() {
		this.weapon.onEquip();
		::Legends.Actives.grant(this, ::Legends.Active.Cleave, function (_skill) {
			_skill.m.IsScytheCleave = true;
		}.bindenv(this));
		::Legends.Actives.grant(this, ::Legends.Active.Reap);
		::Legends.Actives.grant(this, ::Legends.Active.Decapitate, function (_skill) {
			_skill.m.IsScytheDecapitate = true;
		}.bindenv(this));
		::Legends.Actives.grant(this, ::Legends.Active.LegendExsanguinate, function (_skill) {
			_skill.m.IsScytheExsanguinate = true;
		}.bindenv(this));
	}

});
