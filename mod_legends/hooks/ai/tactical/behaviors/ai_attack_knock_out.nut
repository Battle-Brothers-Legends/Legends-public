::mods_hookExactClass("ai/tactical/behaviors/ai_attack_knock_out", function (o) {
	o.m.PossibleSkills.extend([
		::Legends.Actives.getID(::Legends.Active.LegendGrapple),
		::Legends.Actives.getID(::Legends.Active.LegendBucklerBash),
		::Legends.Actives.getID(::Legends.Active.LegendNinetailsDisarm),
		::Legends.Actives.getID(::Legends.Active.LegendWarforkDisarm),
		::Legends.Actives.getID(::Legends.Active.LegendDebilitate),
		::Legends.Actives.getID(::Legends.Active.LegendWhipDebilitate)
	]);

	local getBestTarget = o.getBestTarget;
	o.getBestTarget = function (_entity, _skill, _targets) {
		local attackSkill = _entity.getSkills().getAttackOfOpportunity();

		if (attackSkill == null) {
			this.m.BestTarget = {
				Target = null,
				Score = 0.0
			};
			yield null;
			return true;
		}

		local time = ::Time.getExactTime();
		local myTile = _entity.getTile();
		local apRequiredForAttack = attackSkill != null ? attackSkill.getActionPointCost() : 4;
		local canAttackNext = this.m.Skill.getActionPointCost() + apRequiredForAttack <= _entity.getActionPointsMax();
		local bestTarget;
		local bestScore = 0.0;
		local isDisarm = ::Legends.S.oneOf(_skill.getID(), ::Legends.Active.Disarm, ::Legends.Active.GolemGrapple);
		local zoc = myTile.getZoneOfControlCountOtherThan(_entity.getAlliedFactions());
		local isEntityRangedUnit = this.isRangedUnit(_entity);
		local bestTargetValue = 0.0;
		local opponents = this.getAgent().getKnownOpponents();

		foreach (target in _targets) {
			local targetValue = this.queryTargetValue(_entity, target, null);

			if (targetValue > bestTargetValue) {
				bestTargetValue = targetValue;
			}
		}

		local knownAllies = this.getAgent().getKnownAllies();
		local navigator = ::Tactical.getNavigator();

		foreach (target in _targets) {
			if (this.isAllottedTimeReached(time)) {
				yield null;
				time = ::Time.getExactTime();
			}

			if (_skill.onVerifyTarget(_entity.getTile(), target.getTile()) && (target.getFatigue() < target.getFatigueMax() - 5)) {
				local c = target.getCurrentProperties();
				if ((isDisarm && (c.IsImmuneToDisarm || !c.IsAbleToUseWeaponSkills || target.getItems().getItemAtSlot(::Const.ItemSlot.Mainhand) == null || target.getMoraleState() == ::Const.MoraleState.Fleeing)) || (!isDisarm && (c.IsStunned || c.IsImmuneToStun))) {
					continue;
				}

				if (isDisarm) {
					local hasTarget = false;

					foreach (ally in knownAllies) {
						if (target.getTile().getDistanceTo(ally.getTile()) <= target.getIdealRange()) {
							hasTarget = true;
							break;
						}
					}

					if (!hasTarget) {
						continue;
					}
				}

				if (!isDisarm && !canAttackNext && c.TargetAttractionMult <= 1.0 && target.getTile().getZoneOfControlCountOtherThan(target.getAlliedFactions()) <= 1) {
					continue;
				}

				local expectedDamage = attackSkill.getExpectedDamage(target);

				if (target.getHitpoints() <= expectedDamage.HitpointDamage + expectedDamage.DirectDamage) {
					continue;
				}

				local targetTile = target.getTile();
				local score = target.getHitpoints() / target.getHitpointsMax() * (_skill.getHitchance(target) * 0.01);
				score *= c.TargetAttractionMult * c.AggroMult;

				if (target.getMoraleState() == ::Const.MoraleState.Fleeing) {
					score *= ::Const.AI.Behavior.KnockoutFleeingMult;
				}

				if (::Legends.Effects.has(target, ::Legends.Effect.Distracted)) {
					score *= ::Const.AI.Behavior.KnockoutDistractedMult;
				}

				if (::Legends.Effects.has(target, ::Legends.Effect.Dazed)) {
					score *= ::Const.AI.Behavior.KnockoutDazedMult;
				}

				if (target.isTurnDone() && ::Legends.Effects.has(target, ::Legends.Effect.Adrenaline)) {
					score *= ::Const.AI.Behavior.KnockoutPriorityMult;
				}

				if (target.getItems().getItemAtSlot(::Const.ItemSlot.Mainhand) != null && target.getItems().getItemAtSlot(::Const.ItemSlot.Mainhand).isItemType(::Const.Items.ItemType.TwoHanded) && target.getItems().getItemAtSlot(::Const.ItemSlot.Mainhand).isItemType(::Const.Items.ItemType.MeleeWeapon)) {
					score *= ::Const.AI.Behavior.KnockoutPriorityMult;
				}

				if (target.getItems().getItemAtSlot(::Const.ItemSlot.Mainhand) != null && target.getItems().getItemAtSlot(::Const.ItemSlot.Mainhand).isAoE()) {
					score *= ::Const.AI.Behavior.KnockoutPriorityMult;
				}

				if (isDisarm && ::Legends.Perks.has(target, ::Legends.Perk.QuickHands)) {
					score *= ::Const.AI.Behavior.KnockoutTargetWithQuickHandsMult;
				}

				local targetTileEffect = target.getTile().Properties.Effect;
				if (!isDisarm && targetTileEffect != null && !targetTileEffect.IsPositive) {
					score *= ::Const.AI.Behavior.KnockoutPriorityMult;
				}

				if (isEntityRangedUnit) {
					score *= ::Const.AI.Behavior.KnockoutPriorityMult;
				}

				local highValueAlliesAdjacentToTarget = [0, 1, 2, 3, 4, 5];
				highValueAlliesAdjacentToTarget = highValueAlliesAdjacentToTarget.filter(@(_, _direction) targetTile.hasNextTile(_direction)).map(@(_direction) targetTile.getNextTile(_direction)).filter(@(_, _tile)(_tile.IsOccupiedByActor && _tile.getEntity().isAlliedWith(_entity)));
				foreach (adjacent in highValueAlliesAdjacentToTarget) {
					if (adjacent.getEntity().getCurrentProperties().TargetAttractionMult > 1.0) {
						score *= ::Const.AI.Behavior.KnockoutPriorityMult;
					}

					if (::Legends.Actives.has(adjacent, ::Legends.Active.Deathblow)) {
						score *= ::Const.AI.Behavior.KnockoutSetupDeathblowMult;
					}
				}

				if (targetTile.getZoneOfControlCount(_entity.getFaction()) == 0) {
					foreach (_ in knownAllies.filter((@(_, _ally)((_ally.getCurrentProperties().TargetAttractionMult > 1.0 || this.isRangedUnit(_ally)) && this.queryActorTurnsNearTarget(target, _ally.getTile(), target).Turns <= 1.0)).bindenv(this))) {
						score *= ::Const.AI.Behavior.KnockoutProtectPriorityTargetMult;
					}
				}

				if (!isDisarm && zoc == 1 && targetTile.getDistanceTo(myTile) == 1 && target.isExertingZoneOfControl() && _entity.getActionPoints() - _skill.getActionPointCost() >= 2) {
					local settings = navigator.createSettings();
					settings.ActionPointCosts = _entity.getActionPointCosts();
					settings.FatigueCosts = _entity.getFatigueCosts();
					settings.FatigueCostFactor = 0.0;
					settings.ActionPointCostPerLevel = _entity.getLevelActionPointCost();
					settings.FatigueCostPerLevel = _entity.getLevelFatigueCost();
					settings.AllowZoneOfControlPassing = false;
					settings.ZoneOfControlCost = 0;
					settings.AlliedFactions = _entity.getAlliedFactions();
					settings.Faction = _entity.getFaction();
					local bestValue = 0.0;

					foreach (opponent in opponents.filter(@(_, _opponent)(!::Legends.S.isEntityNullOrDead(_opponent.Actor) && _opponent.Actor.getID() != target.getID()))) {
						local opponentTile = opponent.Actor.getTile();
						local opponentZOCs = opponentTile.getZoneOfOccupationCountOtherThan(opponent.Actor.getAlliedFactions());

						if (opponentZOCs > 2 || (opponentTile.getDistanceTo(myTile) <= this.getProperties().EngageRangeIdeal && this.Math.abs(opponentTile.Level - myTile.Level) <= 1)) {
							continue;
						}

						local value = this.queryTargetValue(_entity, opponent.Actor, null);
						if (value > bestValue) {
							settings.TileToConsiderEmpty = target.getTile();

							if (navigator.findPath(myTile, opponentTile, settings, 1) && navigator.getTurnsRequiredForPath(_entity, settings, _entity.getActionPoints() - _skill.getActionPointCost(), opponentTile, _entity.getFaction()) <= 1.0) {
								bestValue = value;
							}
						}
					}

					if (bestValue > bestTargetValue * ::Const.AI.Behavior.KnockBackBetterTargetPct) {
						score *= ::Const.AI.Behavior.KnockBackEngageBetterTargetMult;
					}
				}

				if (score > bestScore) {
					bestTarget = target;
					bestScore = score;
				}
			}
		}

		if (isDisarm) {
			bestScore *= ::Const.AI.Behavior.KnockoutDisarmMult;
		}

		this.m.BestTarget = {
			Target = bestTarget,
			Score = bestScore
		};

		while (resume getBestTarget == null) {
			yield null;
		}

		return true;
	};
});
