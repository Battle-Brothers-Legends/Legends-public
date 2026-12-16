::mods_hookExactClass("skills/effects/direwolf_potion_effect", function (o) {
	local onTargedMissedCallback = o.onTargedMissedCallback;
	o.onTargedMissedCallback = function (_tag) {
		if (::Legends.S.isEntityNullOrDead(_tag.Actor) || ::Legends.S.isNull(::Tactical.TurnSequenceBar.getActiveEntity())) {
			return;
		}
		onTargedMissedCallback(_tag);
	}

	o.getActorHoverTooltip <- function (_activeEntity, _stacks = 1) {
		return "[color=%positive%]50%[/color] " + ::Legends.Text.inlineIcons("fatigue") + " recovered on a miss";
	}
});
