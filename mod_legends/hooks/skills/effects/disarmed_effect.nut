::mods_hookExactClass("skills/effects/disarmed_effect", function (o) {
	o.getDescription = function () {
		return this.resolveDescription("Temporarily disarmed, having fumbled %their% weapon.");
	}

	o.getTooltip <- function () {
		local tooltip = this.skill.getTooltip();
		tooltip.extend([
			{
				id = 11,
				type = "text",
				icon = "ui/icons/damage_dealt.png",
				text = "Cannot use weapon skills"
			}
		]);
		return tooltip;
	}

	local onAdded = o.onAdded;
	o.onAdded = function () {
		onAdded();
		if (this.m.WeaponID != "") {
			::Legends.Effects.remove(this.getContainer().getActor(), ::Legends.Effect.LegendReturnFavor);
		}
	}

	o.getActorHoverTooltip <- function (_activeEntity, _stacks = 1) {
		return "Cannot use weapon skills";
	}
});
