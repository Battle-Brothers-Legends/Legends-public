::mods_hookExactClass("items/weapons/estoc", function(o) {

	local create = o.create;
	o.create = function() {
		create();
		this.m.Variants = [1, 2, 3];
		this.setVariant(this.m.Variants[::Math.rand(0, this.m.Variants.len() - 1)]);
	}

	o.updateVariant <- function() {
		local name = this.m.Variant == 1 ? "estoc_01" : "estoc_01_0" + this.m.Variant;
		this.m.Icon = "weapons/melee/" + name + "_70x70.png";
		this.m.IconLarge = "weapons/melee/" + name + ".png";
		this.m.ArmamentIcon = "icon_" + name;
	}

	o.onEquip = function () {
		this.weapon.onEquip();
		::Legends.Actives.grant(this, ::Legends.Active.EstocStab);
		::Legends.Actives.grant(this, ::Legends.Active.Perforate);
		::Legends.Actives.grant(this, ::Legends.Active.Skewer);
		::Legends.Actives.grant(this, ::Legends.Active.Lunge, function (_skill) {
			_skill.m.IsGreatLunge = true;
		}.bindenv(this));
	}

});
