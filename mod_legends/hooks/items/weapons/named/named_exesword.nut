::mods_hookExactClass("items/weapons/named/named_exesword", function(o) {

	local create = o.create;
	o.create = function () {
		create();
		this.m.WeaponType = ::Const.Items.WeaponType.Cleaver;
		this.m.Categories = "Cleaver, Two-Handed";
		this.m.IsAgainstShields = false;
		this.m.Value = 4300;
		this.m.Variants = [1, 2];
		this.setVariant(::Legends.Array.rand(this.m.Variants));
	}

	o.randomizeValues <- function ()
	{
		this.m.StaminaModifier = -18;
		this.m.ArmorDamageMult = 1.2;
		this.m.ShieldDamage = 0;
		this.m.DirectDamageMult = 0.25;
		this.named_weapon.randomizeValues();
	}

	o.onEquip = function () {
		this.named_weapon.onEquip();
		::Legends.Actives.grant(this, ::Legends.Active.LegendHew, function (_skill) {
			_skill.m.Icon = "skills/active_239.png";
			_skill.m.IconDisabled = "skills/active_239_sw.png";
			_skill.m.Overlay = "active_239";
		}.bindenv(this));
		::Legends.Actives.grant(this, ::Legends.Active.LegendHarvest);
		::Legends.Actives.grant(this, ::Legends.Active.LegendExsanguinate);
	}
});
