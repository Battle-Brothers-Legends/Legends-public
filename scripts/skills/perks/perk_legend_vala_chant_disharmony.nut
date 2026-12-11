this.perk_legend_vala_chant_disharmony <- this.inherit("scripts/skills/skill", {
	m = {},

	function create() {
		::Legends.Perks.onCreate(this, ::Legends.Perk.LegendValaChantDisharmony);
	}

	function onAdded() {
		local actor = this.getContainer().getActor();
		if (!::Legends.Actives.has(actor, ::Legends.Active.LegendValaChantDisharmony)) {
			::Legends.Actives.grant(actor, ::Legends.Active.LegendValaChantDisharmony);
		}
	}

	function onRemoved() {
		::Legends.Actives.remove(this, ::Legends.Active.LegendValaChantDisharmony);
	}
});
