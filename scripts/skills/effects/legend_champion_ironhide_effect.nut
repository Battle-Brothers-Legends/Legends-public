this.legend_champion_ironhide_effect <- this.inherit("scripts/skills/skill", {
	m = {},

	function create() {
		::Legends.Effects.onCreate(this, ::Legends.Effect.LegendChampionIronhide);
		this.m.Description = "This champion has a hide far thicker than the rest of its kind.";
	}

	function getTooltip() {
		local tooltip = this.skill.getTooltip();
		tooltip.push({
			id = 10,
			type = "text",
			icon = "ui/icons/special.png",
			text = "Receives [color=%positive%]25%[/color] less damage"
		});
		return tooltip;
	}

	function onUpdate(_properties) {
		_properties.DamageReceivedTotalMult *= 0.75;
	}
});
