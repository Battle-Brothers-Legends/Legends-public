this.perk_legend_vala_chant_senses <- this.inherit("scripts/skills/skill", {
	m = {},

	function create() {
		::Legends.Perks.onCreate(this, ::Legends.Perk.LegendValaChantSenses);
	}

	function onAdded() {
		local actor = this.getContainer().getActor();
		if (!::Legends.Actives.has(actor, ::Legends.Active.LegendValaChantHeightenedSenses)) {
			::Legends.Actives.grant(actor, ::Legends.Active.LegendValaChantHeightenedSenses);
		}
	}

	function onRemoved() {
		::Legends.Actives.remove(this, ::Legends.Active.LegendValaChantHeightenedSenses);
	}
});
