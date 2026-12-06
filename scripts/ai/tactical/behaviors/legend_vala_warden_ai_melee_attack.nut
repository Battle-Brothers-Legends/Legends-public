this.legend_vala_warden_ai_melee_attack <- this.inherit("scripts/ai/tactical/behavior", {
	m = {
		TargetTile = null,
		PossibleSkills = [
			::Legends.Actives.getID(::Legends.Active.LegendValaWardenPaleTouch)
		],
		Skill = null,
		Hitchance = 0
	},

	function create() {
		this.m.ID = ::Const.AI.Behavior.ID.AttackDefault;
		this.m.Order = ::Const.AI.Behavior.Order.AttackDefault;
		this.behavior.create();
	}

	function onEvaluate(_entity) {
		this.m.TargetTile = null;
		this.m.Skill = null;
		local score = this.getProperties().BehaviorMult[this.m.ID];

		if (_entity.getActionPoints() < ::Const.Movement.AutoEndTurnBelowAP || _entity.getMoraleState() == ::Const.MoraleState.Fleeing || !this.getAgent().hasVisibleOpponent()) {
			return ::Const.AI.Behavior.Score.Zero;
		}

		this.m.Skill = this.selectSkill(this.m.PossibleSkills);

		if (this.m.Skill == null) {
			return ::Const.AI.Behavior.Score.Zero;
		}

		score *= this.getFatigueScoreMult(this.m.Skill);
		local myTile = _entity.getTile();
		local targets = this.queryTargetsInMeleeRange(this.m.Skill.getMinRange(), this.m.Skill.getMaxRange() + (this.m.Skill.isRanged() ? myTile.Level : 0), this.m.Skill.getMaxLevelDifference());

		if (targets.len() == 0) {
			return ::Const.AI.Behavior.Score.Zero;
		}

		local bestTarget = (this.m.Skill.isRanged() ? this.queryBestRangedTarget(_entity, this.m.Skill, targets) : this.queryBestMeleeTarget(_entity, this.m.Skill, targets));

		if (bestTarget.Target == null) {
			return ::Const.AI.Behavior.Score.Zero;
		}

		this.m.TargetTile = bestTarget.Target.getTile();
		return ::Const.AI.Behavior.Score.Attack * bestTarget.Score * score;
	}

	function onExecute(_entity) {
		if (this.m.IsFirstExecuted) {
			this.getAgent().adjustCameraToTarget(this.m.TargetTile);
			this.m.IsFirstExecuted = false;
			return false;
		}

		if (this.m.TargetTile != null && this.m.TargetTile.IsOccupiedByActor) {
			if (::Const.AI.VerboseMode) {
				this.logInfo("* " + _entity.getName() + ": Using " + this.m.Skill.getName() + " against " + this.m.TargetTile.getEntity().getName() + "!");
			}

			local dist = _entity.getTile().getDistanceTo(this.m.TargetTile);
			this.m.Skill.use(this.m.TargetTile);

			if (_entity.isAlive() && (!_entity.isHiddenToPlayer() || this.m.TargetTile.IsVisibleForPlayer)) {
				this.getAgent().declareAction();

				if (dist > 1 && this.m.Skill.isShowingProjectile()) {
					this.getAgent().declareEvaluationDelay(750);
				} else if (this.m.Skill.getDelay() != 0) {
					this.getAgent().declareEvaluationDelay(this.m.Skill.getDelay());
				}
			}

			this.m.TargetTile = null;
		}

		return true;
	}

	function queryBestMeleeTarget(_entity, _skill, _targets) {
		// do not attack charmed bros
		_targets = _targets.filter(function (_, _target) {
			local charmed = [::Legends.Effects.get(_target, ::Legends.Effect.Charmed), ::Legends.Effects.get(_target, ::Legends.Effect.LegendInfatuated)];
			return (charmed.filter(@(_, _charm)(_charm != null && _charm.m.OriginalFaction == ::Const.Faction.Player)).len() == 0);
		});
		return this.behavior.queryBestMeleeTarget(_entity, _skill, _targets);
	}

	function queryBestRangedTarget(_entity, _skill, _targets, _maxRange = 0) {
		// do not attack charmed bros
		_targets = _targets.filter(function (_, _target) {
			local charmed = [::Legends.Effects.get(_target, ::Legends.Effect.Charmed), ::Legends.Effects.get(_target, ::Legends.Effect.LegendInfatuated)];
			return (charmed.filter(@(_, _charm)(_charm != null && _charm.m.OriginalFaction == ::Const.Faction.Player)).len() == 0);
		});
		return this.behavior.queryBestRangedTarget(_entity, _skill, _targets, _maxRange);
	}

});
