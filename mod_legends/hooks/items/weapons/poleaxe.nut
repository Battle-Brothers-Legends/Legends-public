::mods_hookExactClass("items/weapons/poleaxe", function (o) {

	local create = o.create;
	o.create = function () {
		create();
		this.setCategories("Hammer/Polearm, Two-Handed");
		this.m.WeaponType = ::Const.Items.WeaponType.Hammer | ::Const.Items.WeaponType.Polearm;
		this.m.Variants = [1, 2, 3];
		this.setVariant(this.m.Variants[::Math.rand(0, this.m.Variants.len() - 1)]);
	}

	o.updateVariant <- function () {
		this.m.Icon = "weapons/melee/poleaxe_0" + this.m.Variant + "_70x70.png";
		this.m.IconLarge = "weapons/melee/poleaxe_0" + this.m.Variant + ".png";
		this.m.ArmamentIcon = "icon_pollaxe_0" + this.m.Variant;
	}

	local onEquip = o.onEquip;
	o.onEquip = function () {
		onEquip();
		::Legends.Actives.grant(this, ::Legends.Active.LegendHaftstrike);
	}
});
