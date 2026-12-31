this.legend_champion_colossus_effect <- this.inherit("scripts/skills/skill", {
	m = {},

	function create() {
		::Legends.Effects.onCreate(this, ::Legends.Effect.LegendChampionColossus);
		this.m.Description = "This champion towers over the rest of its kind.";
	}

	function getTooltip() {
		local tooltip = this.skill.getTooltip();
		tooltip.push({
			id = 10,
			type = "text",
			icon = "ui/icons/health.png",
			text = "[color=%positive%]+50%[/color] Hitpoints"
		});
		return tooltip;
	}

	function onUpdate(_properties) {
		_properties.HitpointsMult *= 1.5;
	}
});
