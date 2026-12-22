this.legend_white_direwolf_potion_effect <- this.inherit("scripts/skills/skill", {
	m = {},

	function create() {
		::Legends.Effects.onCreate(this, ::Legends.Effect.LegendConquerorPotion);
		this.m.Description = "Mutated wolf-like eyes allow to anticipate every strike strike coming %their% way and never get overwhelmed.";
		this.m.Order = ::Const.SkillOrder.Perk;
	}

	function getTooltip() {
		local tooltip = this.skill.getTooltip();
		tooltip.extend([
			{
				id = 11,
				type = "text",
				icon = "ui/icons/immunity.png",
				text = "Immune to Overwhelm"
			},
			{
				id = 12,
				type = "hint",
				icon = "ui/tooltips/warning.png",
				text = "Further mutations will cause a longer period of sickness"
			}
		]);
		return tooltip;
	}

	function onUpdate(_properties) {
		_properties.IsImmuneToOverwhelm = true;
	}

	function onDeath(_fatalityType) {
		if (_fatalityType != ::Const.FatalityType.Unconscious) {
			::World.Statistics.getFlags().set("isWhiteDirewolfPotionAcquired", false);
		}
	}

	function onDismiss() {
		::World.Statistics.getFlags().set("isWhiteDirewolfPotionAcquired", false);
	}

	function getActorHoverTooltip(_activeEntity, _stacks = 1) {
		return ::Legends.Text.inlineIcons("immunity") + " to Overwhelm";
	}
});
