this.legend_champion_savage_effect <- this.inherit("scripts/skills/skill", {
	m = {},

	function create() {
		::Legends.Effects.onCreate(this, ::Legends.Effect.LegendChampionSavage);
		this.m.Description = "This champion tears into its prey with a fury the rest of its kind lack.";
	}

	function getTooltip() {
		local tooltip = this.skill.getTooltip();
		tooltip.push({
			id = 10,
			type = "text",
			icon = "ui/icons/regular_damage.png",
			text = "[color=%positive%]+25%[/color] Damage"
		});
		return tooltip;
	}

	function onUpdate(_properties) {
		_properties.DamageTotalMult *= 1.25;
	}
});
