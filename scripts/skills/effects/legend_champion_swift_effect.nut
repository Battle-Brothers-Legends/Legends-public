this.legend_champion_swift_effect <- this.inherit("scripts/skills/skill", {
	m = {},

	function create() {
		::Legends.Effects.onCreate(this, ::Legends.Effect.LegendChampionSwift);
		this.m.Description = "This champion moves faster than the rest of its kind.";
	}

	function getTooltip() {
		local tooltip = this.skill.getTooltip();
		tooltip.push({
			id = 10,
			type = "text",
			icon = "ui/icons/action_points.png",
			text = "[color=%positive%]+2[/color] Action Points"
		});
		tooltip.push({
			id = 11,
			type = "text",
			icon = "ui/icons/initiative.png",
			text = "[color=%positive%]+50%[/color] Initiative"
		});
		return tooltip;
	}

	function onUpdate(_properties) {
		_properties.ActionPoints += 2;
		_properties.InitiativeMult *= 1.5;
	}
});
