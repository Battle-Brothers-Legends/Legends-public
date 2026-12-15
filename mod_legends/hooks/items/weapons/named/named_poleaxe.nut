::mods_hookExactClass("items/weapons/named/named_poleaxe", function(o) {

	local create = o.create;
	o.create = function () {
		create();
		this.setCategories("Hammer/Polearm, Two-Handed");
		this.m.WeaponType = ::Const.Items.WeaponType.Hammer | ::Const.Items.WeaponType.Polearm;
		this.m.Variants = [1, 2]; // there's 2 more of these but the quality gap is big
		this.setVariant(this.m.Variants[::Math.rand(0, this.m.Variants.len() - 1)]);
	}

	local onEquip = o.onEquip;
	o.onEquip = function () {
		onEquip();
		::Legends.Actives.grant(this, ::Legends.Active.LegendHaftstrike);
	}
});
