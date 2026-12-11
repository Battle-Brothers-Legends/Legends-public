::mods_hookExactClass("skills/terrain/swamp_effect", function (o) {
	o.m.Bonus <- 0.25;

	o.getTooltip = function () {
		local tooltip = this.skill.getTooltip();
		tooltip.extend([
			{
				id = 10,
				type = "text",
				icon = "/ui/icons/melee_skill.png",
				text = "[color=%negative%]-" + this.m.Bonus * 100 + "%[/color] Melee Skill"
			},
			{
				id = 11,
				type = "text",
				icon = "/ui/icons/melee_defense.png",
				text = "[color=%negative%]-" + this.m.Bonus * 100 + "%[/color] Melee Defense"
			},
			{
				id = 12,
				type = "text",
				icon = "/ui/icons/ranged_defense.png",
				text = "[color=%negative%]-" + this.m.Bonus * 100 + "%[/color] Ranged Defense"
			}
		]);
		return tooltip;
	}

	o.onUpdate = function (_properties) {
		_properties.MeleeDefenseMult *= (1.0 - this.m.Bonus);
		_properties.RangedDefenseMult *= (1.0 - this.m.Bonus);
		_properties.MeleeSkillMult *= (1.0 - this.m.Bonus);
	}

	o.getActorHoverTooltip <- function (_activeEntity, _stacks = 1) {
		return "[color=%negative%]-" + this.m.Bonus * 100 + "%[/color] " + ::Legends.Text.inlineIcons(["melee_skill", "melee_defense", "ranged_defense"]);
	}
});
