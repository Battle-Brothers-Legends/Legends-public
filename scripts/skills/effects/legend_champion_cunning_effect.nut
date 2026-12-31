this.legend_champion_cunning_effect <- this.inherit("scripts/skills/skill", {
	m = {},

	function create() {
		::Legends.Effects.onCreate(this, ::Legends.Effect.LegendChampionCunning);
		this.m.Description = "This champion strikes with a precision the rest of its kind lack.";
	}

	function getTooltip() {
		local tooltip = this.skill.getTooltip();
		tooltip.push({
			id = 10,
			type = "text",
			icon = "ui/icons/melee_skill.png",
			text = "[color=%positive%]+15[/color] Melee Skill"
		});
		tooltip.push({
			id = 11,
			type = "text",
			icon = "ui/icons/ranged_skill.png",
			text = "[color=%positive%]+15[/color] Ranged Skill"
		});
		return tooltip;
	}

	function onUpdate(_properties) {
		_properties.MeleeSkill += 15;
		_properties.RangedSkill += 15;
	}
});
