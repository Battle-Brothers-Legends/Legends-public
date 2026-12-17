this.legend_orc_elite_potion_effect <- this.inherit("scripts/skills/skill", {
	m = {},

	function create() {
		::Legends.Effects.onCreate(this, ::Legends.Effect.LegendOrcElitePotion);
		this.m.Description = "Having mutated dense musculature along %their% back and shoulders, heavy steel feels remarkably light on %their% frame.";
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
				icon = "ui/icons/fatigue.png",
				text = "The penalty to Maximum Fatigue and Initiative from equipped items in your head, body, mainhand and offhand slots is reduced by [color=%positive%]20%[/color]"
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
		local actor = this.getContainer().getActor();
		local fat = actor.getItems().getStaminaModifier([::Const.ItemSlot.Body, ::Const.ItemSlot.Head]);

		local mainhand = actor.getItems().getItemAtSlot(::Const.ItemSlot.Mainhand);
		if (mainhand != null) {
			fat += mainhand.getStaminaModifier();
		}

		local offhand = actor.getItems().getItemAtSlot(::Const.ItemSlot.Offhand);
		if (offhand != null) {
			fat += offhand.getStaminaModifier();
		}

		_properties.Stamina -= fat * 0.2;
		_properties.Initiative -= fat * 0.2;
	}

	function onDeath(_fatalityType) {
		if (_fatalityType != ::Const.FatalityType.Unconscious) {
			::World.Statistics.getFlags().set("isOrcElitePotionAcquired", false);
		}
	}

	function onDismiss() {
		::World.Statistics.getFlags().set("isOrcElitePotionAcquired", false);
	}

	function getActorHoverTooltip(_activeEntity, _stacks = 1) {
		return "Reduces " + ::Legends.Text.inlineIcons(["fatigue", "initiative"]) + " of your equipped head, armor and weapons by [color=%positive%]20%[/color]";
	}
});
