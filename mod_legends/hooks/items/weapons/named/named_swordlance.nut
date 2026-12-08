::mods_hookExactClass("items/weapons/named/named_swordlance", function (o) {

	local create = o.create;
	o.create = function () {
		create();
		this.m.Categories = "Cleaver/Polearm, Two-Handed";
		this.m.WeaponType = ::Const.Items.WeaponType.Cleaver | ::Const.Items.WeaponType.Polearm;
		this.m.Variants = [1, 2, 3, 4, 5];
		this.setVariant(this.m.Variants[::Math.rand(0, this.m.Variants.len() - 1)]);
		this.randomizeValues();
	}

	o.randomizeValues <- function () {
		this.m.DamageDirectAdd = 0.1;
		this.m.RegularDamage = 55;
		this.m.RegularDamageMax = 75;
		this.named_weapon.randomizeValues();
	}

	o.addSkill <- function (_skill) {
		if (_skill.getID() == ::Legends.Actives.getID(::Legends.Active.Strike)) {
			::Legends.Actives.grant(this, ::Legends.Active.Cleave, function (_skill) {
				_skill.m.Icon = "skills/active_200.png";
				_skill.m.IconDisabled = "skills/active_200_sw.png";
				_skill.m.Overlay = "active_200";
				_skill.m.IsScytheCleave = true;
			}.bindenv(this));
			return;
		}

		this.weapon.addSkill(_skill);
	}

	local onEquip = o.onEquip;
	o.onEquip = function () {
		onEquip();
		::Legends.Actives.grant(this, ::Legends.Active.Decapitate, function (_skill) {
			_skill.m.IsScytheDecapitate = true;
		}.bindenv(this));
		::Legends.Actives.grant(this, ::Legends.Active.LegendExsanguinate, function (_skill) {
			_skill.m.IsScytheExsanguinate = true;
		}.bindenv(this));
		
	}
});
