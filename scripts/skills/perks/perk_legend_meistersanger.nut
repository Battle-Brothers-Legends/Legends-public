this.perk_legend_meistersanger <- this.inherit("scripts/skills/skill", {
	m = {},
	function create()
	{
		::Legends.Perks.onCreate(this, ::Legends.Perk.LegendMeistersanger);
	}

	function onAdded() {
		if (!this.getContainer().hasActive(::Legends.Active.LegendMartialMarch)) {
			::Legends.Actives.grant(this, ::Legends.Active.LegendMartialMarch);
		}
	}

	function onRemoved() {
		::Legends.Actives.remove(this, ::Legends.Active.LegendMartialMarch);
	}

});
