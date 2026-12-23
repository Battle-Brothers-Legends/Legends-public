::mods_hookExactClass("items/weapons/named/named_javelin", function (o) {

	local create = o.create;
	o.create = function () {
		create();
		this.m.Variants = [1, 2, 3];
		this.m.Categories = "Throwing Weapon/Spear, One-Handed";
		this.m.WeaponType = ::Const.Items.WeaponType.Throwing | ::Const.Items.WeaponType.Spear;
		this.m.ItemType = this.m.ItemType | ::Const.Items.ItemType.OneHanded;
		this.setVariant(::Legends.Array.rand(this.m.Variants));
	}

	o.randomizeValues <- function () {
		this.m.Ammo = 6;
		this.m.AmmoMax = 6;
		this.named_weapon.randomizeValues();
	}

	local onEquip = o.onEquip;
	o.onEquip = function () {
		onEquip();
		::Legends.Actives.grant(this, ::Legends.Active.LegendPiercingJavelin);
	}

	// o.setAmmo = function ()
	// {
	// 	this.named_weapon.setAmmo(_a);
	// 	this.updateVariant();
	// 	this.updateAppearance();
	// }
});
