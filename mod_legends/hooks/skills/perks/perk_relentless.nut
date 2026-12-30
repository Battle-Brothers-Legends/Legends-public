::mods_hookExactClass("skills/perks/perk_relentless", function(o) {
	o.m.SkillCount <- 0;
	o.m.LastTargetID <- 0;

	o.onTargetHit <- function ( _skill, _targetEntity, _bodyPart, _damageInflictedHitpoints, _damageInflictedArmor ) {
		if (::Tactical.TurnSequenceBar.getActiveEntity() == null || ::Tactical.TurnSequenceBar.getActiveEntity().getID() != this.getContainer().getActor().getID()) {
			return;
		}

		if (!_targetEntity.isAlive() || _targetEntity.isDying() || _targetEntity.isAlliedWith(this.getContainer().getActor())) {
			return;
		}

		if (!_targetEntity.isTurnStarted() && !_targetEntity.isTurnDone()) {
			if (this.m.SkillCount == ::Const.SkillCounter && this.m.LastTargetID == _targetEntity.getID()) {
				return;
			}

			this.m.SkillCount = this.Const.SkillCounter;
			this.m.LastTargetID = _targetEntity.getID();
			::Legends.Effects.grant(_targetEntity, ::Legends.Effect.Overwhelmed);
		}
	};

	o.onTargetMissed <- function ( _skill, _targetEntity ) {
		if (!_targetEntity.isAttackable()) {
			return;
		}

		if (::Tactical.TurnSequenceBar.getActiveEntity() == null || ::Tactical.TurnSequenceBar.getActiveEntity().getID() != this.getContainer().getActor().getID()) {
			return;
		}

		if (!_targetEntity.isAlive() || _targetEntity.isDying() || _targetEntity.isAlliedWith(this.getContainer().getActor())) {
			return;
		}

		if (!_targetEntity.isTurnStarted() && !_targetEntity.isTurnDone()) {
			if (this.m.SkillCount == ::Const.SkillCounter && this.m.LastTargetID == _targetEntity.getID())
			{
				return;
			}

			this.m.SkillCount = ::Const.SkillCounter;
			this.m.LastTargetID = _targetEntity.getID();
			this.m.SkillCount = ::Const.SkillCounter;
			::Legends.Effects.grant(_targetEntity, ::Legends.Effect.Overwhelmed);
		}
	};

	o.onCombatStarted <- function () {
		this.m.SkillCount = 0;
		this.m.LastTargetID = 0;
	};

	o.onCombatFinished <- function () {
		this.skill.onCombatFinished();
		this.m.SkillCount = 0;
		this.m.LastTargetID = 0;
	};
});