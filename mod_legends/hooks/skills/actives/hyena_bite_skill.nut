::mods_hookExactClass("skills/actives/hyena_bite_skill", function (o) {
	o.onUpdate = function (_properties) {}

	o.onScheduledTargetHit <- function (_info) {
		_info.Properties.DamageRegularMin += 20;
		_info.Properties.DamageRegularMax += 35;
		_info.Properties.DamageArmorMult *= 1.0;
		this.skill.onScheduledTargetHit(_info);
	}
});
