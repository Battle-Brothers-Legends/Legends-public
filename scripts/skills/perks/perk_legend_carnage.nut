this.perk_legend_carnage <- this.inherit("scripts/skills/skill", {
	m = {
		ApplicableSkills = [
			::Legends.Effect.SpiderPoison,
			::Legends.Effect.LegendRedbackSpiderPoison,
			::Legends.Effect.LegendGrazed,
			::Legends.Effect.Bleeding,
			::Legends.Effect.GoblinPoison,
			::Legends.Effect.LegendRswPoisonPoison,
			::Legends.Effect.LegendBasiliskPoison
		]
	},

	function create() {
		::Legends.Perks.onCreate(this, ::Legends.Perk.LegendCarnage);
	}

	function onAnySkillUsed(_skill, _targetEntity, _properties) {
		if (_targetEntity == null) {
			return;
		}
		local hasEffect = false;
		foreach (effect in this.m.ApplicableSkills) {
			if (_targetEntity.getSkills().hasEffect(effect)) {
				hasEffect = true;
			}
		}
		if (hasEffect && !_targetEntity.isAlliedWith(this.getContainer().getActor())) {
			_properties.DamageRegularMin *= 1.15;
			_properties.DamageRegularMax *= 1.15;
		}
	}
});
