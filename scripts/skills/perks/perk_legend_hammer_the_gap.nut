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
		_properties.DamageRegularMin += ::Math.round(bonus / 2);
		_properties.DamageRegularMax += ::Math.round(bonus / 2);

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

