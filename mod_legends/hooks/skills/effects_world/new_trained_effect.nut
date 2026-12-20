::mods_hookExactClass("skills/effects_world/new_trained_effect", function (o) {
	o.create = function () {
		::Legends.Effects.onCreate(this, ::Legends.Effect.Trained);
		this.m.Description = "Having had the honor of training with and learning from experienced fighters recently, this character has soaked in knowledge and now needs to apply what he learned on the battlefield in order to fully grasp it and make it his own.";
		this.m.Type = this.m.Type | ::Const.SkillType.StatusEffect;
	}

	local onUpdate = o.onUpdate;
	o.onUpdate = function (_properties) {
		if (this.getContainer().getActor().isPlacedOnMap()) {
			return onUpdate(_properties);
		}
	}

	o.getActorHoverTooltip <- function (_activeEntity, _stacks = 1) {
		return "[color=%positive%]+" + (this.m.XPGainMult * 100 - 100) + "%[/color] " + ::Legends.Text.inlineIcons("xp_received");
	}
});
