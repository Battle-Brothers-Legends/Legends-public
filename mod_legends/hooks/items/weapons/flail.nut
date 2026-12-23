::mods_hookExactClass("items/weapons/flail", function(o) {

	local create = o.create;
	o.create = function() {
		create();
		this.m.Value = 1800;
		this.m.ItemType = ::Const.Items.ItemType.Weapon | ::Const.Items.ItemType.MeleeWeapon | ::Const.Items.ItemType.OneHanded | ::Const.Items.ItemType.Cultist;
		this.m.Variants = [0, 1, 2];
		this.setVariant(::Legends.Array.rand(this.m.Variants));
	}

	o.updateVariant <- function() {
		local v = this.getVariant() == 0 ? "" : "_" + this.getVariant();
		this.m.Icon = "weapons/melee/flail_01" + v + "_70x70.png";
		this.m.IconLarge = "weapons/melee/flail_01" + v + ".png";
		this.m.ArmamentIcon = "icon_flail_01" + v;
	}

});
