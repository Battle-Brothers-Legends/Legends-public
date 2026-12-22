this.legend_patient_hunter_effect <- this.inherit("scripts/skills/skill", {
	m = {
		Bonus = 0
	},

	function create() {
		::Legends.Effects.onCreate(this, ::Legends.Effect.LegendPatientHunter);
		this.m.Description = "Has gathered %their% strength after carefully weighing %their% options.";
		this.m.IsRemovedAfterBattle = true;
	}

	function isHidden() {
		return this.m.Bonus == 0;
	}

	function getTooltip() {
		local tooltip = this.skill.getTooltip();
		tooltip.push({
			id = 12,
			type = "text",
			icon = "ui/icons/action_points.png",
			text = "[color=%positive%]+%_bonus%[/color] Action Points until the end of your turn",
			param = [
				["_bonus", this.m.Bonus]
			]
		});
		return tooltip;
	}

	function onUpdate(_properties) {
		_properties.ActionPoints += this.m.Bonus;
	}

	function getBonus() {
		this.m.Bonus = ::Math.max(0, ::Math.min(3, this.getContainer().getActor().getActionPoints()));
	}

	function onTurnEnd() {
		this.getBonus();
	}

	function getActorHoverTooltip(_activeEntity, _stacks = 1) {
		return "[color=%positive%]+" + this.m.Bonus + "[/color] " + ::Legends.Text.inlineIcons("action_points");
	}
});
