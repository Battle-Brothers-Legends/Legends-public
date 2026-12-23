::mods_hookExactClass("skills/actives/wolf_bite", function (o) {
	o.onUpdate = function (_properties) {}

	o.onScheduledTargetHit <- function (_info) {
		this.removeMainhandBonuses(_info.Properties);
		_info.Properties.DamageRegularMin += 20;
		_info.Properties.DamageRegularMax += 40;
		_info.Properties.DamageArmorMult *= 0.4;
		this.skill.onScheduledTargetHit(_info);
	}
});
