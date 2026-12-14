this.legend_death_touch_skill <- this.inherit("scripts/skills/legend_magic_skill", {
	m = {},

	function create() {
		this.legend_magic_skill.create();
		this.m.DamageInitiativeMin = 15;
		this.m.DamageInitiativeMax = 35;
		::Legends.Actives.onCreate(this, ::Legends.Active.LegendDeathTouch);
		this.m.Description = "Your fingers turn ghostly and pass through steel and flesh, tearing at the soul of your victim. Uses Melee Skill to hit.";
		this.m.KilledString = "Frightened to death";
		this.m.SoundOnUse = ["sounds/enemies/ghastly_touch_01.wav"];
		this.m.Type = ::Const.SkillType.Active;
		this.m.Order = ::Const.SkillOrder.OffensiveTargeted;
		this.m.IsSerialized = false;
		this.m.IsActive = true;
		this.m.IsTargeted = true;
		this.m.IsStacking = false;
		this.m.IsAttack = true;
		this.m.IsRanged = false;
		this.m.DirectDamageMult = 1.0;
		this.m.ActionPointCost = 5;
		this.m.FatigueCost = 20;
		this.m.MinRange = 1;
		this.m.MaxRange = 1;
		this.m.HitChanceBonus = 10;
		this.m.BlockBypass = 1.0;
	}

	function getTooltip() {
		local ret = this.getDefaultTooltip();
		ret.push({
			id = 6,
			type = "text",
			icon = "ui/icons/special.png",
			text = "Damage scales with current initiative and ignores armour."
		});
		return ret;
	}

	function onAnySkillUsed(_skill, _targetEntity, _properties) {
		this.legend_magic_skill.onAnySkillUsed(_skill, _targetEntity, _properties);
		if (_skill == this) {
			_properties.IsIgnoringArmorOnAttack = true;
		}
	}

	function onUse(_user, _targetTile) {
		return this.attackEntity(_user, _targetTile.getEntity());
	}
});
