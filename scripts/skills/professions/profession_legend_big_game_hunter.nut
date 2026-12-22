this.profession_legend_big_game_hunter <- this.inherit("scripts/skills/legend_profession_skill", {
	m = {},

	function create() {
		::Legends.Professions.onCreate(this, ::Legends.Profession.LegendBigGameHunter);
	}

	function getDynamicTooltip(_def, _active) {
		local ret = [
			{
				id = 9,
				type = "text",
				icon = "ui/icons/special.png"
				text = "Current level: " + ::Legends.Professions.getCurrentProfessionLevel(_def)
			},
			{
				id = 10,
				type = "text",
				icon = "ui/icons/special.png"
				text = "Legendary contract availability"
			},
			{
				id = 11,
				type = "text",
				icon = "ui/icons/plus.png"
				text = "Current: [color=%positive%]" + (1 + ::Legends.Professions.getProfessionEffect(_def, 0)) * 100 + "%[/color]"
			},
		];

		if (!_active) {
			ret.push({
				id = 12,
				type = "text",
				icon = "ui/icons/level_dark.png"
				text = "Next: [color=%positive%]" + (1 + ::Legends.Professions.getProfessionEffect(_def, 1)) * 100 + "%[/color]"
			});
		}

		return ret;
	}
});
