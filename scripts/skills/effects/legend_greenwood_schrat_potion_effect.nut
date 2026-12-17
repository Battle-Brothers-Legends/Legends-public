this.legend_greenwood_schrat_potion_effect <- this.inherit("scripts/skills/skill", {
	m = {},

	function create() {
		::Legends.Effects.onCreate(this, ::Legends.Effect.LegendGreenwoodSchratPotion);
		this.m.Description = "Having mutated fibers as hard as an oak, %they% isn\'t especially bothered by fresh scars, allowing %them% to focus fully on the old wounds instead.";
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
				icon = "ui/icons/immunity.png",
				text = "Is not affected by fresh Injuries"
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
		_properties.IsAffectedByFreshInjuries = false;
	}

	function onDeath(_fatalityType) {
		if (_fatalityType != ::Const.FatalityType.Unconscious) {
			::World.Statistics.getFlags().set("isGreenwoodSchratPotionAcquired", false);
		}
	}

	function onDismiss() {
		::World.Statistics.getFlags().set("isGreenwoodSchratPotionAcquired", false);
	}

	function getActorHoverTooltip(_activeEntity, _stacks = 1) {
		return ::Legends.Text.inlineIcons("immunity") + " to fresh Injuries";
	}
});
