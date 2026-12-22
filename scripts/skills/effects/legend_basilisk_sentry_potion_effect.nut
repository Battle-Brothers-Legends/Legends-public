this.legend_basilisk_sentry_potion_effect <- this.inherit("scripts/skills/skill", {
	m = {},

	function create() {
		::Legends.Effects.onCreate(this, ::Legends.Effect.LegendBasiliskSentryPotion);
		this.m.Description = "Mutated hyperactive organs purge %their% system off any toxins, close wounds and keep %their% head clear.";
		this.m.Order = ::Const.SkillOrder.Perk;
	}

	function getTooltip() {
		local ret = [
			{
				id = 1,
				type = "title",
				text = this.getName()
			},
			{
				id = 2,
				type = "description",
				text = this.getDescription()
			},
			{
				id = 11,
				type = "text",
				icon = "ui/icons/special.png",
				text = "Any negative status effect with a finite duration (e.g., [color=%status%]Bleeding[/color], [color=%status%]Charmed[/color]) has its duration reduced by five turns."
			},
			{
				id = 12,
				type = "hint",
				icon = "ui/tooltips/warning.png",
				text = "Further mutations will cause a longer period of sickness"
			}
		];
		return ret;
	}

	function onUpdate(_properties) {
		_properties.NegativeStatusEffectDuration += -5;
	}

	function onDeath(_fatalityType) {
		if (_fatalityType != ::Const.FatalityType.Unconscious) {
			::World.Statistics.getFlags().set("isBasiliskSentryPotionAcquired", false);
		}
	}

	function onDismiss() {
		::World.Statistics.getFlags().set("isBasiliskSentryPotionAcquired", false);
	}

	function getActorHoverTooltip(_activeEntity, _stacks = 1) {
		return "Reduces duration of negative effects by [color=%negative%]5[/color]" + ::Legends.Text.inlineIcons("turns_left");
	}
});
