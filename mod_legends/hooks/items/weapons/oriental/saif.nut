::mods_hookExactClass("items/weapons/oriental/saif", function(o) {

	local create = o.create;
	o.create = function () {
		create();
		this.m.WeaponType = ::Const.Items.WeaponType.Sword;
		this.m.Variants = [0, 1, 2];
		this.setVariant(::Legends.Array.rand(this.m.Variants));
	}

	o.updateVariant <- function() {
		local v = this.getVariant() == 0 ? "" : "_" + this.getVariant();
		this.m.Icon = "weapons/melee/southern_short_sword_01" + v + "_70x70.png";
		this.m.IconLarge = "weapons/melee/southern_short_sword_01" + v + ".png";
		this.m.ArmamentIcon = "icon_southern_short_sword_01" + v;
	}

	o.addSkill <- function (_skill) {
		if (_skill.getID() == ::Legends.Actives.getID(::Legends.Active.Slash)) {
			::Legends.Actives.grant(this, ::Legends.Active.LegendFlowingSlash);
			return;
		}

		this.weapon.addSkill(_skill);
	}

	local onEquip = o.onEquip;
	o.onEquip = function () {
		onEquip();
		::Legends.Actives.grant(this, ::Legends.Active.LegendDebilitate);
	}

});
