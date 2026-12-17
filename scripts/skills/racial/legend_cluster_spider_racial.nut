this.legend_cluster_spider_racial <- this.inherit("scripts/skills/skill", {
	m = {
		Defense = 0,
		Damage = 1.0
	},

	function create() {
		::Legends.Traits.onCreate(this, ::Legends.Trait.RacialLegendClusterSpider);
		this.m.Description = "TODO";
		this.m.Type = ::Const.SkillType.Racial | ::Const.SkillType.StatusEffect;
		this.m.Order = ::Const.SkillOrder.Last;
		this.m.IsActive = false;
		this.m.IsStacking = false;
		this.m.IsHidden = false;
	}

	function getBonus() {
		this.m.Damage = this.getContainer().getActor().getHitpointsPct();
		this.m.Defense = ::Math.floor(100 * (1.0 - this.m.Damage) / 2.0);
	}

	function onUpdate(_properties) {
		this.getBonus();
		_properties.MeleeDefense += this.m.Defense;
		_properties.RangedDefense += this.m.Defense;
		_properties.DamageTotalMult *= this.m.Damage;
		_properties.ThresholdToReceiveInjuryMult *= 0.0;
	}

	function getActorHoverTooltip(_activeEntity, _stacks = 1) {
		this.getBonus();
		return "[color=%positive%]+" + this.m.Defense + "[/color], " + ::Legends.Text.inlineIcons(["melee_defense", "ranged_defense"]) + " [color=%negative%]-" + ::Math.round((1.0 - this.m.Damage) * 100) + "%[/color] " + ::Legends.Text.inlineIcons("damage_dealt") + ", " + ::Legends.Text.inlineIcons("immunity") + " to Injuries" ;
	}
});
