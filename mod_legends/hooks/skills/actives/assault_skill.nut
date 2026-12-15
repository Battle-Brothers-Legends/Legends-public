::mods_hookExactClass("skills/actives/assault_skill", function (o) {
	o.onAfterUpdate = function (_properties) {
		if (::Legends.Weapons.isCharacterWeaponSpecialized(_properties, this.getItem())) {
			this.m.ActionPointCost -= 1;
		}
		this.m.FatigueCostMult = ::Legends.Weapons.isCharacterWeaponSpecialized(_properties, this.getItem()) ? ::Const.Combat.WeaponSpecFatigueMult : 1.0;
	}

	local onAnySkillUsed = o.onAnySkillUsed;
	o.onAnySkillUsed = function ( _skill, _targetEntity, _properties ) {
		onAnySkillUsed(_skill, _targetEntity, _properties);
		if (_skill == this && this.m.IsSecondAttack) {
			_properties.DamageTotalMult *= 1.3333;
		}
	}
});
