this.perk_legend_extended_control <- this.inherit("scripts/skills/skill", {
	m = {},

	function create() {
		::Legends.Perks.onCreate(this, ::Legends.Perk.LegendExtendedControl);
	}

	function onAdded() {
		if (!this.m.Container.hasActive(::Legends.Active.LegendPossessUndead)) {
			::Legends.Actives.grant(this, ::Legends.Active.LegendPossessUndead);
		}
	}

	function onRemoved() {
		::Legends.Actives.remove(this, ::Legends.Active.LegendPossessUndead);
	}

	function onUpdate(_properties) {
		_properties.IsSpecializedInSummons = true;
	}
});
