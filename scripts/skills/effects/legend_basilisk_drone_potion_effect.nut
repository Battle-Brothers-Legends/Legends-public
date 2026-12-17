this.legend_basilisk_drone_potion_effect <- this.inherit("scripts/skills/skill", {
	m = {},

	function create() {
		::Legends.Effects.onCreate(this, ::Legends.Effect.LegendBasiliskDronePotion);
		this.m.Description = "Mutated depth perception gives %them% a knack for striking skulls. But then when you are wielding a flail, everything suddenly looks like a skull...";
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
				icon = "ui/icons/chance_to_hit_head.png",
				text = "[color=%positive%]+5%[/color] chance to hit the head"
			},
			{
				id = 12,
				type = "text",
				icon = "ui/icons/damage_dealt.png",
				text = "Deal [color=%positive%]+10%[/color] more damage when hitting the head with any weapon"
			},
			{
				id = 13,
				type = "hint",
				icon = "ui/tooltips/warning.png",
				text = "Further mutations will cause a longer period of sickness"
			}
		];
		return ret;
	}

	function onUpdate(_properties) {
		_properties.HitChance[::Const.BodyPart.Head] += 5;
		_properties.DamageAgainstMult[::Const.BodyPart.Head] += 0.2;
	}

	function onDeath(_fatalityType) {
		if (_fatalityType != ::Const.FatalityType.Unconscious) {
			::World.Statistics.getFlags().set("isBasiliskDronePotionAcquired", false);
		}
	}

	function onDismiss() {
		::World.Statistics.getFlags().set("isBasiliskDronePotionAcquired", false);
	}

	function getActorHoverTooltip(_activeEntity, _stacks = 1) {
		return "[color=%positive%]+5%[/color] " + ::Legends.Text.inlineIcons("chance_to_hit_head") + ", [color=%positive%]+10%[/color] " + ::Legends.Text.inlineIcons("damage_dealt") + " on hitting the head";
	}
});
