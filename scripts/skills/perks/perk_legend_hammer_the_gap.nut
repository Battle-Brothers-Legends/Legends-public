this.perk_legend_hammer_the_gap <- this.inherit("scripts/skills/skill", {
	m = {
		PreviousTile = null,
		Bonus = 0
	},
	function create() {
		::Legends.Perks.onCreate(this, ::Legends.Perk.LegendHammerTheGap);
	}

	function onAnySkillUsed( _skill, _targetEntity, _properties )
	{
		if (!_skill.isUsingHitchance()) {
			return;
		}

		if (!_skill.isAOE()) {
			return;
		}

		if (_targetEntity == null) {
			return;
		}

		if (_targetEntity.getTile() == null) {
			return;
		}

		if (_targetEntity.getTile() != this.m.PreviousTile) {
			return;
		}

		local bonus = ::Math.min(20, this.m.Bonus * 5);
		_properties.MeleeSkill += bonus;
		_properties.RangedSkill += bonus;
		local damageBonus = _skill.getItem() != null ? -_skill.getItem().getStaminaModifier() : 1;
		_properties.DamageRegularMin += ::Math.floor(damageBonus * 0.25);
		_properties.DamageRegularMax += ::Math.floor(damageBonus * 0.25);

		if (!_skill.isUsingHitchance())
			return;
			
		_skill.m.HitChanceBonus += _properties.MeleeSkillMult *bonus;
	}
	
	function onCombatStarted() {
		this.m.Bonus = 0;
		this.m.PreviousTile = null;
	}

	function onCombatFinished() {
		this.m.Bonus = 0;
		this.m.PreviousTile = null;
	}

	function onAnySkillExecuted (_skill, _targetTile, _targetEntity, _forFree) {
		if (this.m.PreviousTile == null || this.m.PreviousTile != _targetTile) {
			this.m.PreviousTile = _targetTile;
			this.m.Bonus = 1;
		}
		else {
			this.m.Bonus += 1;
		}
	}
});

