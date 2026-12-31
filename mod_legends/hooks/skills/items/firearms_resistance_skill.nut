::mods_hookExactClass("skills/items/firearms_resistance_skill", function (o) {
	o.m.Mult <- 0.66;

	o.onUpdate = function (_properties) {
		_properties.DamageReceivedFireMult *= this.m.Mult;
	}

	o.onBeforeDamageReceived = function (_attacker, _skill, _hitInfo, _properties) {
		if (_skill == null) {
			return;
		}

		if (this.isFirearm(_skill)) {
			_properties.DamageReceivedTotalMult *= this.m.Mult;
		}
	}

	o.isFirearm <- function (_skill) {
		if (_skill.getID() == "actives.fire_mortar") {
			return true;
		}

		local item = _skill.getItem();
		return _skill.isRanged() && !::MSU.isNull(item) && item.isItemType(::Const.Items.ItemType.Weapon) && item.isWeaponType(::Const.Items.WeaponType.Firearm);
	}
});
