::mods_hookExactClass("items/weapons/named/named_cleaver", function(o) {
	local create = o.create;
	o.create = function () {
		create();
		this.m.Variants = [1, 2, 3, 4, 5];
		this.setVariant(::Legends.Array.rand(this.m.Variants));
	}

	local onEquip = o.onEquip;
	o.onEquip = function () {
		onEquip();
		::Legends.Actives.grant(this, ::Legends.Active.LegendDebilitate);
	}
});
