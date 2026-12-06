this.legend_rsw_poison_poison_effect <- this.inherit("scripts/skills/skill", {
	m = {
		TurnsLeft = 3,
		TurnsLeftMax = 3,
		Strength = 10
	},

	function setStats(_s1, _s2) {
		this.m.TurnsLeft = _s1;
		this.m.TurnsLeftMax = _s1;
		this.m.Strength = _s2;
	}

	function create() {
		::Legends.Effects.onCreate(this, ::Legends.Effect.LegendRswPoisonPoison);
		this.m.Type = ::Const.SkillType.StatusEffect;
		this.m.IsActive = false;
		this.m.IsStacking = false;
	}

	function getDescription() {
		return "This character has poison running through his veins. His vision is blurred, his speech slurred and it takes a great deal of effort for him to move in a coordinated fashion. The effect will slowly wear off over [color=%negative%]" + this.m.TurnsLeft + "[/color] more turn(s).";
	}

	function getBonus() {
		return ::Math.round(10.0 * (this.m.Strength / 8.0) * this.m.TurnsLeft)
	}

	function getTooltip() {
		return [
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
				id = 10,
				type = "text",
				icon = "ui/icons/action_points.png",
				text = "[color=%negative%]-" + 1 * this.m.TurnsLeft + "[/color] Action Points"
			},
			{
				id = 11,
				type = "text",
				icon = "ui/icons/vision.png",
				text = "[color=%negative%]-" + 1 * this.m.TurnsLeft + "[/color] Vision"
			},
			{
				id = 12,
				type = "text",
				icon = "ui/icons/initiative.png",
				text = "[color=%negative%]-" + this.getBonus() * this.m.TurnsLeft + "[/color] Initiative"
			}
		];
	}

	function resetTime() {
		this.m.TurnsLeft = ::Math.max(1, this.m.TurnsLeftMax + this.getContainer().getActor().getCurrentProperties().NegativeStatusEffectDuration);

		if (this.getContainer().hasTrait(::Legends.Trait.Ailing)) {
			++this.m.TurnsLeft;
		}

		this.spawnIcon("status_effect_54", this.getContainer().getActor().getTile());
	}

	function onAdded() {
		this.m.TurnsLeft = ::Math.max(1, this.m.TurnsLeftMax + this.getContainer().getActor().getCurrentProperties().NegativeStatusEffectDuration);

		if (this.getContainer().hasTrait(::Legends.Trait.Ailing)) {
			++this.m.TurnsLeft;
		}
	}

	function onUpdate(_properties) {
		_properties.ActionPoints -= this.m.TurnsLeft;
		_properties.Initiative -= this.getBonus();
	}

	function onTurnEnd() {
		if (--this.m.TurnsLeft <= 0) {
			this.removeSelf();
		}
	}

	function onCombatFinished() {
		this.removeSelf();
	}

	function getActorHoverTooltip(_activeEntity, _stacks = 1) {
		return "[color=%negative%]-" + (this.m.TurnsLeft) + "[/color] " + ::Legends.Text.inlineIcons(["action_points", "vision"]) + ", [color=%negative%]-" + this.getBonus() + "[/color] " + ::Legends.Text.inlineIcons("initiative");
	}
});
