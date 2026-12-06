this.legend_vala_warden_ai_ranged_attack <- this.inherit("scripts/ai/tactical/behavior", {
	m = {
		TargetTile = null,
		PossibleSkills = [
			::Legends.Actives.getID(::Legends.Active.LegendValaWardenWail)
		],
		SelectedSkill = null
	},

	function create() {
		this.m.ID = ::Const.AI.Behavior.ID.AttackBow;
		this.m.Order = ::Const.AI.Behavior.Order.AttackBow;
		this.behavior.create();
	}

	function onEvaluate(_entity) {
		this.m.TargetTile = null;
		this.m.SelectedSkill = null;
		local score = this.getProperties().BehaviorMult[this.m.ID];

		if (_entity.getActionPoints() < ::Const.Movement.AutoEndTurnBelowAP || _entity.getMoraleState() == ::Const.MoraleState.Fleeing || !this.getAgent().hasVisibleOpponent()) {
			return ::Const.AI.Behavior.Score.Zero;
		}

		local skills = this.m.PossibleSkills.map(@(_skillID)(_entity.getSkills().getSkillByID(_skillID))).filter(@(_, _skill)(_skill != null && _skill.isUsable() && _skill.isAffordable()));
		if (skills.len() == 0) {
			return ::Const.AI.Behavior.Score.Zero;
		}

		score *= this.selectBestTargetAndSkill(_entity, this.getAgent().getKnownOpponents(), skills);

		if (this.m.TargetTile == null || this.m.SelectedSkill == null) {
			return ::Const.AI.Behavior.Score.Zero;
		}

		score *= this.getFatigueScoreMult(this.m.SelectedSkill);

		return ::Const.AI.Behavior.Score.Attack * score;
	}

	function onExecute(_entity) {
		if (this.m.IsFirstExecuted) {
			if (this.m.TargetTile.getEntity().isPlayerControlled() && _entity.isHiddenToPlayer()) {
				_entity.setDiscovered(true);
				_entity.getTile().addVisibilityForFaction(::Const.Faction.Player);
			}

			this.getAgent().adjustCameraToTarget(this.m.TargetTile, this.m.SelectedSkill.getDelay());
			this.m.IsFirstExecuted = false;
			return false;
		}

		if (this.m.TargetTile != null && this.m.TargetTile.IsOccupiedByActor) {
			if (::Const.AI.VerboseMode) {
				this.logInfo("* " + _entity.getName() + ": Using " + this.m.SelectedSkill.getName() + " against " + this.m.TargetTile.getEntity().getName() + "!");
			}

			this.m.SelectedSkill.use(this.m.TargetTile);

			if (_entity.isAlive() && (!_entity.isHiddenToPlayer() || this.m.TargetTile.IsVisibleForPlayer)) {
				this.getAgent().declareAction();
				this.getAgent().declareEvaluationDelay(this.m.SelectedSkill.getDelay() + 750);
			}

			this.m.TargetTile = null;
			this.m.SelectedSkill = null;
		}

		return true;
	}

	function selectBestTargetAndSkill(_entity, _targets, _skills) {
		local bestSkills;
		local bestTarget;
		local bestScore = -9000.0;
		local bestOpponentsAdjacent = 0;
		local myTile = _entity.getTile();

		foreach (targetWrapper in _targets) {
			local target = targetWrapper.Actor;
			if (target.isNull()) {
				continue;
			}

			local targetTile = target.getTile();

			if (!targetTile.IsVisibleForEntity) {
				continue;
			}

			// do not attack charmed bros
			if ([::Legends.Effects.get(target, ::Legends.Effect.Charmed), ::Legends.Effects.get(target, ::Legends.Effect.LegendInfatuated)].filter(@(_, _charm) _charm != null && _charm.m.OriginalFaction == ::Const.Faction.Player).len() > 0) {
				continue;
			}

			local skills = _skills.filter(@(_, _skill)(_skill.isInRange(targetTile) && _skill.onVerifyTarget(_entity.getTile(), targetTile))).map(@(_skill) {
				Skill = _skill, Score = 0.0
			});

			if (skills.len() == 0) {
				continue;
			}

			local alliesAdjacent = 0;
			local opponentsAdjacent = 0;
			local score = 0.0;

			foreach (s in skills) {
				s.Score = this.queryTargetValue(_entity, target, s.Skill);
				score += s.Score;
			}

			if (myTile.getDistanceTo(targetTile) > 1) {
				foreach (adjacentTile in [0, 1, 2, 3, 4, 5].filter(@(_, _direction) targetTile.hasNextTile(_direction)).map(@(_direction) targetTile.getNextTile(_direction)).filter(@(_, _tile)((_tile.IsOccupiedByActor)))) {
					if (adjacentTile.getEntity().isAlliedWith(_entity)) {
						score += 0.5 * this.queryTargetValue(_entity, adjacentTile.getEntity(), null);
						alliesAdjacent = ++alliesAdjacent;
					} else {
						score += 1.0 * this.queryTargetValue(_entity, adjacentTile.getEntity(), null);
						opponentsAdjacent = ++opponentsAdjacent;
					}
				}
			}

			if (targetTile.getZoneOfControlCount(_entity.getFaction()) < ::Const.AI.Behavior.RangedEngageIgnoreDangerMinZones) {
				score *= (1.0 + (1.0 - ::Math.minf(1.0, this.queryActorTurnsNearTarget(target, myTile, _entity).Turns)) * ::Const.AI.Behavior.AttackDangerMult);
			}

			if (score > bestScore && (this.getProperties().TargetPriorityHittingAlliesMult >= 1.0 || alliesAdjacent <= ::Const.AI.Behavior.AttackRangedMaxAlliesAdjacent)) {
				bestTarget = targetWrapper;
				bestScore = score;
				bestSkills = skills;
				bestOpponentsAdjacent = opponentsAdjacent;
			}
		}

		if (bestTarget != null) {
			this.m.TargetTile = bestTarget.Actor.getTile();
			local chance = 0;
			local highestScore = 0;

			for (local i = 0; i < bestSkills.len(); i++) {
				if (bestSkills[i].Score > highestScore) {
					highestScore = ::Math.floor(::Math.pow(bestSkills[i].Score * 100, ::Const.AI.Behavior.AttackRangedChancePOW));
				}
			}

			for (local i = 0; i < bestSkills.len(); i++) {
				local score = ::Math.floor(::Math.pow(bestSkills[i].Score * 100, ::Const.AI.Behavior.AttackRangedChancePOW));

				if (score >= highestScore * ::Const.AI.Behavior.AttackRangedScoreCutoff) {
					chance += score;
				}
			}

			if (chance != 0) {
				local pick = ::Math.rand(1, chance);

				for (local i = 0; i < bestSkills.len(); i++) {
					local score = ::Math.floor(::Math.pow(bestSkills[i].Score * 100, ::Const.AI.Behavior.AttackRangedChancePOW));

					if (score >= highestScore * ::Const.AI.Behavior.AttackRangedScoreCutoff) {

						if (pick <= score) {
							this.m.SelectedSkill = bestSkills[i].Skill;
							return ::Math.maxf(0.1, bestSkills[i].Score + ::Math.maxf(0.0, bestScore));
						}

						pick -= score;
					}
				}
			}
		}

		return 0.0;
	}

});
