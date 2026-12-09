::mods_hookExactClass("skills/racial/lindwurm_racial", function (o) {
	o.m.IsDamageFromTail <- false;

	o.onBeforeDamageReceived <- function (_attacker, _skill, _hitInfo, _properties) {
		switch (_hitInfo.DamageType) {
			case ::Const.Damage.DamageType.Piercing:
				_properties.DamageReceivedRegularMult *= 1.2;
				break;
			case ::Const.Damage.DamageType.Burning:
				_properties.DamageReceivedRegularMult *= 0.5;
				break;
			case ::Const.Damage.DamageType.Cutting:
			case ::Const.Damage.DamageType.Blunt:
				_properties.DamageReceivedRegularMult *= 0.75;
				break;
		}
	}

	local onDamageReceived = o.onDamageReceived;
	o.onDamageReceived = function (_attacker, _damageHitpoints, _damageArmor) {
		if (this.m.IsDamageFromTail) {
			return;
		}
		return onDamageReceived(_attacker, _damageHitpoints, _damageArmor);
	}

});
