::mods_hookExactClass("skills/effects/sleeping_effect", function (o) {
	o.getDescription = function () {
		return "This character has fallen into unnatural sleep.";
	};

	o.getTooltip = function () {
		local tooltip = this.skill.getTooltip();
		tooltip.extend([
			{
				id = 9,
				type = "text",
				icon = "ui/icons/initiative.png",
				text = "[color=%negative%]-100[/color] Initiative"
			},
			{
				id = 10,
				type = "text",
				icon = "ui/icons/special.png",
				text = "Is unable to act"
			},
			{
				id = 11,
				type = "text",
				icon = "ui/icons/special.png",
				text = "Can be awoken by a nearby ally or by taking damage from a different source than Alps"
			}
		]);
		return tooltip;
	};

	o.onAdded = function () {
		local actor = this.getContainer().getActor();
		local properties = actor.getCurrentProperties();
		if (properties.IsResistantToAnyStatuses && ::Math.rand(1, 100) <= 50) {
			if (!actor.isHiddenToPlayer()) {
				::Tactical.EventLog.log(::Const.UI.getColorizedEntityName(this.getContainer().getActor()) + " wakes up thanks to unnatural physiology");
			}
			this.removeSelf();
		} else {
			this.m.TurnApplied = ::Time.getRound();

			::Const.Tactical.Common.removeStances(actor, true);
			actor.getFlags().set("Sleeping", true);
			::Tactical.TurnSequenceBar.pushEntityBack(actor.getID());
			if (this.m.SoundOnUse.len() != 0 && ::Math.rand(1, 100) <= 33) {
				this.Sound.play(::Legends.Array.rand(this.m.SoundOnUse), ::Const.Sound.Volume.RacialEffect * 1.0, actor.getPos());
			}

			this.m.TurnsLeft = ::Math.max(2, 3 + properties.NegativeStatusEffectDuration);
		}
	};

	o.getActorHoverTooltip <- function (_activeEntity, _stacks = 1) {
		return "Unable to act, [color=%negative%]-100[/color] " + ::Legends.Text.inlineIcons("initiative");
	};
});
