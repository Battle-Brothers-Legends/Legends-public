this.perk_legend_vala_chant_fury <- this.inherit("scripts/skills/skill", {
	m = {},

	function create() {
		::Legends.Perks.onCreate(this, ::Legends.Perk.LegendValaChantFury);
	}

	function onAdded() {
		local actor = this.getContainer().getActor();
		if (!::Legends.Actives.has(actor, ::Legends.Active.LegendValaChantFury)) {
			::Legends.Actives.grant(actor, ::Legends.Active.LegendValaChantFury);
		}
	}

	function onRemoved() {
		::Legends.Actives.remove(this, ::Legends.Active.LegendValaChantFury);
	}
});
