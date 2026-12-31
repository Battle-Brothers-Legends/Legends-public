this.legend_champion_elusive_effect <- this.inherit("scripts/skills/skill", {
	m = {},

	function create() {
		::Legends.Effects.onCreate(this, ::Legends.Effect.LegendChampionElusive);
		this.m.Description = "This champion is far harder to hit than the rest of its kind.";
	}

	function getTooltip() {
		local tooltip = this.skill.getTooltip();
		tooltip.push({
			id = 10,
			type = "text",
			icon = "ui/icons/melee_defense.png",
			text = "[color=%positive%]+15[/color] Melee Defense"
		});
		tooltip.push({
			id = 11,
			type = "text",
			icon = "ui/icons/ranged_defense.png",
			text = "[color=%positive%]+15[/color] Ranged Defense"
		});
		return tooltip;
	}

	function onUpdate(_properties) {
		_properties.MeleeDefense += 15;
		_properties.RangedDefense += 15;
	}
});
