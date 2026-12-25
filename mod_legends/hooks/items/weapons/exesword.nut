::mods_hookExactClass("items/weapons/exesword", function (o) {

	local create = o.create;
	o.create = function () {
		create();
		this.m.WeaponType = ::Const.Items.WeaponType.Cleaver;
		this.m.Categories = "Cleaver, Two-Handed";
		this.m.IsAgainstShields = false;
		this.m.Value = 2900;
		this.m.ShieldDamage = 0;
		this.m.Variants = [1, 2, 3];
		this.m.StaminaModifier = -18;
		this.m.ShieldDamage = 0;
		this.m.ArmorDamageMult = 1.2;
		this.m.DirectDamageMult = 0.25;

		this.setVariant(::Legends.Array.rand(this.m.Variants));
	}

	o.updateVariant <- function () {
		local name = this.m.Variant == 1 ? "sword_exe_01" : "sword_exe_01_0" + this.m.Variant;
		this.m.Icon = "weapons/melee/" + name + "_70x70.png";
		this.m.IconLarge = "weapons/melee/" + name + ".png";
		this.m.ArmamentIcon = "icon_" + name;
	}

	o.onEquip = function () {
		this.weapon.onEquip();
		::Legends.Actives.grant(this, ::Legends.Active.LegendHew, function (_skill) {
			_skill.m.Icon = "skills/active_239.png";
			_skill.m.IconDisabled = "skills/active_239_sw.png";
			_skill.m.Overlay = "active_239";
		}.bindenv(this));
		::Legends.Actives.grant(this, ::Legends.Active.LegendHarvest);
		::Legends.Actives.grant(this, ::Legends.Active.LegendExsanguinate);
	}
});
