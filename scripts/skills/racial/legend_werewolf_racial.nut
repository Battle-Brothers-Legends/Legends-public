this.legend_werewolf_racial <- this.inherit("scripts/skills/skill", {
	m = {},

	function create() {
		::Legends.Traits.onCreate(this, ::Legends.Trait.RacialLegendWerewolf);
		this.m.Description = "Having been cornered, the animal is at it's most dangerous.";
		this.m.Type = ::Const.SkillType.Racial | ::Const.SkillType.StatusEffect;
		this.m.Order = ::Const.SkillOrder.Last;
	}

	function isHidden() {
		return this.getBonus() == 0;
	}

	function getBonus() {
		local actor = this.getContainer().getActor();
		return ::Math.floor((actor.getHitpointsMax() - actor.getHitpoints()) * 0.25); // there used to be a code trying to multiply this * 2 on legendary difficulty, but never worked; to be revisited once werewolves are a thing
	}

	function onUpdate(_properties) {
		local additionalDamage = this.getBonus();
		_properties.DamageRegularMin += additionalDamage;
		_properties.DamageRegularMax += additionalDamage;
	}

	function getActorHoverTooltip(_activeEntity, _stacks = 1) {
		return "[color=%positive%]+" + this.getBonus() + "[/color] " + ::Legends.Text.inlineIcons("damage_dealt") + " (based on lost " + ::Legends.Text.inlineIcons("health") + ")";
	}
});
