this.perk_legend_hammer_the_gap <- this.inherit("scripts/skills/skill", {
	m = {
		PreviousTile = null,
		Bonus = 0
	},

	function create() {
		::Legends.Perks.onCreate(this, ::Legends.Perk.LegendHammerTheGap);
	}

	function onAnySkillUsed(_skill, _targetEntity, _properties) {
		if (!_skill.isAttack() || !_skill.isUsingHitchance() || !_skill.isAOE()) {
			return;
		}

		if (::Legends.S.isEntityNullOrDead(_targetEntity) || !_targetEntity.isPlacedOnMap() || _targetEntity.getTile() == null || _targetEntity.getTile() != this.m.PreviousTile) {
			return;
		}

		local bonus = ::Math.min(this.m.Stacks, 4);
		this.addHitChanceBonus(bonus * 5);
		local damageBonus = _skill.getItem() != null ? -_skill.getItem().getStaminaModifier() : 1;
		_properties.DamageRegularMin += ::Math.floor(damageBonus * bonus * 0.25);
		_properties.DamageRegularMax += ::Math.floor(damageBonus * bonus * 0.25);
	}

	function onCombatStarted() {
		this.m.Bonus = 0;
		this.m.PreviousTile = null;
	}

	function onCombatFinished() {
		this.m.Bonus = 0;
		this.m.PreviousTile = null;
	}

	function onAnySkillExecuted(_skill, _targetTile, _targetEntity, _forFree) {
		if (this.m.PreviousTile == null || this.m.PreviousTile != _targetTile) {
			this.m.PreviousTile = _targetTile;
			this.m.Bonus = 1;
		} else {
			this.m.Bonus += 1;
		}
	}
});
