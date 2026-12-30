::mods_hookExactClass("skills/effects/necrosavant_potion_effect", function (o) {
	o.getActorHoverTooltip <- function (_activeEntity, _stacks = 1) {
		return "Heal [color=%positive%]25%[/color] of health " + ::Legends.Text.inlineIcons("damage_dealt") + " to adjacent enemies that have blood";
	}
});
