::mods_hookExactClass("items/weapons/named/named_two_handed_flail", function(o) {

	local create = o.create;
	o.create = function() {
		create();
		this.m.Variants = [1, 2, 3, 4, 5];
		this.setVariant(::Legends.Array.rand(this.m.Variants));
		this.m.ItemType = this.m.ItemType | ::Const.Items.ItemType.Cultist;
	}
});
