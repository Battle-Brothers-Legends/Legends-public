::mods_hookExactClass("ai/tactical/behaviors/ai_attack_swing", function (o) {
	o.m.PossibleSkills.extend([
		::Legends.Actives.getID(::Legends.Active.LegendBearClaws),
		::Legends.Actives.getID(::Legends.Active.LegendBasiliskSentryFowleye),
		::Legends.Actives.getID(::Legends.Active.LegendDoubleSwing),
		::Legends.Actives.getID(::Legends.Active.LegendSkinGhoulClaws)
	]);

	o.onEvaluate = function (_entity) {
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

		local targets = this.queryTargetsInMeleeRange(this.m.Skill.getMinRange(), this.m.Skill.getMaxRange());
		if (targets.len() < this.m.MinTargets) {
			return ::Const.AI.Behavior.Score.Zero;
		}

		local bestTarget = this.getBestTarget(_entity, this.m.Skill, targets);
		if (bestTarget.Target == null) {
			return ::Const.AI.Behavior.Score.Zero;
		}

		this.m.TargetTile = bestTarget.Target.getTile();
		return ::Const.AI.Behavior.Score.Swing * bestTarget.Score * score;
	};

	o.getBestTarget = function (_entity, _skill, _targets) {
		local myTile = _entity.getTile();
		local bestTarget;
		local bestScore = 0.0;
		local bestCombinedValue = 0.0;
		local tilesLeft = ("TilesLeft" in _skill.m) ? _skill.m.TilesLeft : 2;
		local tilesRight = ("TilesRight" in _skill.m) ? _skill.m.TilesRight : 0;
		local anyHitsForcedOpponent = false;
		local rings = {};

		foreach (target in _targets.filter(@(_, _target) (_skill.onVerifyTarget(myTile, _target.getTile())))) {
			local score = 1.0;
			local combinedValue = this.queryTargetValue(_entity, target, _skill);
			local currentHitsForcedOpponent = false;
			local targetTile = target.getTile();
			local distance = myTile.getDistanceTo(targetTile);

			if (!(distance in rings)) {
				local ring = [];
				::Tactical.queryTilesInRange(myTile, distance, distance, false, [], @(_tile, _arr) _arr.push(_tile), ring); // look only at one ring at once for easier indexing
				rings[distance] <- ring;
			}

			local ring = rings[distance];
			local ringSize = ring.len();
			local targetIndex = -1;

			for (local i = 0; i < ringSize; i++) {
				if (ring[i].ID == targetTile.ID) {
					targetIndex = i;
					break;
				}
			}

			local tilesToCheck = [];

			if (targetIndex != -1) {
				for (local i = 1; i <= tilesLeft; i++) {
					tilesToCheck.push(ring[(targetIndex - i + ringSize) % ringSize]);
				}

				for (local i = 1; i <= tilesRight && i < ringSize; i++) {
					tilesToCheck.push(ring[(targetIndex + i) % ringSize]);
				}
			}

			local self = this;
			foreach (tile in tilesToCheck.filter(@(_, _tile) (::Math.abs(_tile.Level - myTile.Level) <= self.m.Skill.getMaxLevelDifference()) && _tile.IsOccupiedByActor)) {
				local targetEntity = tile.getEntity();
				if (targetEntity.isAlliedWith(_entity)) {
					combinedValue -= (1.0 - this.getProperties().TargetPriorityHittingAlliesMult) * targetEntity.getCurrentProperties().TargetAttractionMult;
				} else {
					combinedValue += this.queryTargetValue(_entity, targetEntity, _skill);
					score += 1.0;
					if (::Legends.AI.isTaunter(this, targetEntity)) {
						currentHitsForcedOpponent = true;
					}
				}
			}

			if (score < this.m.MinTargets) {
				continue;
			}

			if ((!anyHitsForcedOpponent && currentHitsForcedOpponent) || ((anyHitsForcedOpponent == currentHitsForcedOpponent) && (score > bestScore || score == bestScore && combinedValue > bestCombinedValue))) {
				anyHitsForcedOpponent = currentHitsForcedOpponent;
				bestTarget = target;
				bestCombinedValue = combinedValue;
				bestScore = score;
			}
		}

		local score = ::Math.maxf(0.0, bestCombinedValue / 2.0);
		return {
			Target = bestTarget,
			Score = score
		};
	};
});
