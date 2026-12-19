this.perk_legend_patient_hunter <- this.inherit("scripts/skills/skill", {
	m = {
		IsEffectActive = false
	},

	function create() {
		::Legends.Perks.onCreate(this, ::Legends.Perk.LegendPatientHunter);
	}

	function onTurnEnd() {
		::Legends.Effects.grant(this, ::Legends.Effect.LegendPatientHunter, function (_skill) {
			_skill.m.Bonus = ::Math.max(0, ::Math.min(3, this.getContainer().getActor().getActionPoints()));
		}.bindenv(this));
	}
});
