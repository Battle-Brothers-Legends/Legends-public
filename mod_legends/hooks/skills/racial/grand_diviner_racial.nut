::mods_hookExactClass("skills/racial/grand_diviner_racial", function (o) {
	o.m.SkillsToAdjust = [
		::Legends.Actives.getID(::Legends.Active.CenserCastigate),
		::Legends.Actives.getID(::Legends.Active.CenserStrike),
		::Legends.Actives.getID(::Legends.Active.Lash),
	];

	o.getActorHoverTooltip <- function (_activeEntity, _stacks = 1) {
		return "[color=%negative%]-2[/color] " + ::Legends.Text.inlineIcons("action_points") + " cost of all attacks";
	}
});
