::mods_hookExactClass("ai/tactical/behaviors/ai_engage_ranged", function (o) {
	o.m.PossibleSkills.extend([
		::Legends.Actives.getID(::Legends.Active.LegendMagicMissile),
		::Legends.Actives.getID(::Legends.Active.LegendSpiderWeaverShootWeb),
		::Legends.Actives.getID(::Legends.Active.LegendChainLightning),
		::Legends.Actives.getID(::Legends.Active.LegendCatapultBoulder),
		::Legends.Actives.getID(::Legends.Active.LegendSlingHeavyStone),
		::Legends.Actives.getID(::Legends.Active.LegendShootStone),
		::Legends.Actives.getID(::Legends.Active.LegendShootPreciseStone),
		::Legends.Actives.getID(::Legends.Active.LegendPiercingJavelin),
		::Legends.Actives.getID(::Legends.Active.LegendPiercingBolt),
		::Legends.Actives.getID(::Legends.Active.ThrowJavelin),
		::Legends.Actives.getID(::Legends.Active.ThrowAxe),
		::Legends.Actives.getID(::Legends.Active.ThrowSpear),
		::Legends.Actives.getID(::Legends.Active.LegendThrowKnife),
	]);

	o.compileTargets = function (_entity, _targets, _maxRange) {
		// Function is a generator.
		this.m.ValidTargets = [];
		this.m.PotentialDanger = [];
		this.m.CurrentDanger = 0.0;
		local myTile = _entity.getTile();
		local time = ::Time.getExactTime();

		foreach (target in _targets) {
			if (this.isAllottedTimeReached(time)) {
				yield null;
				time = ::Time.getExactTime();
			}

			// checked after the yield, the target can die while this waits for the next frame
			if (::Legends.S.isEntityNullOrDead(target.Actor) || !target.Actor.isPlacedOnMap()) {
				continue;
			}

			local targetTile = target.Actor.getTile();
			local realDist = myTile.getDistanceTo(targetTile);

			if (realDist <= ::Const.AI.Behavior.RangedEngageMaxDangerDist
				&& target.Actor.getMoraleState() != ::Const.MoraleState.Fleeing
				&& !this.isRangedUnit(target.Actor)
				&& !target.Actor.isNonCombatant()
				&& target.Actor.getHitpoints() / target.Actor.getHitpointsMax() >= ::Const.AI.Behavior.RangedEngageMinDangerHitpointsPct
				&& targetTile.getZoneOfControlCountOtherThan(target.Actor.getAlliedFactions()) < ::Const.AI.Behavior.RangedEngageIgnoreDangerMinZones)
			{
				this.m.PotentialDanger.push(target.Actor);
				local danger = this.getDangerFromActor(target.Actor, myTile, _entity);
				this.m.CurrentDanger += danger;
			}

			local alliesAdjacent = 0;
			local opponentsAdjacent = 0;
			local score = this.queryTargetValue(_entity, target.Actor, null);

			for (local i = 0; i < ::Const.Direction.COUNT; i = ++i) {
				if (!targetTile.hasNextTile(i)) {
				} else {
					local tile = targetTile.getNextTile(i);

					if (tile.IsEmpty) {
					} else if (tile.IsOccupiedByActor) {
						if (tile.getEntity().isAlliedWith(_entity)) {
							if (this.getProperties().TargetPriorityHittingAlliesMult < 1.0) {
								score = score - 1.0 / 6.0 * (1.0 - this.getProperties().TargetPriorityHittingAlliesMult) * tile.getEntity().getCurrentProperties().TargetAttractionMult;
							}

							alliesAdjacent = ++alliesAdjacent;
						} else {
							score = score + 1.0 / 6.0 * this.queryTargetValue(_entity, tile.getEntity(), null) * ::Const.AI.Behavior.AttackRangedHitBystandersMult;
							opponentsAdjacent = ++opponentsAdjacent;
						}
					}
				}
			}

			if (targetTile.getZoneOfControlCount(_entity.getFaction()) < ::Const.AI.Behavior.RangedEngageIgnoreDangerMinZones) {
				score = score * (1.0 + (1.0 - ::Math.minf(1.0, this.queryActorTurnsNearTarget(target.Actor, myTile, _entity).Turns)) * ::Const.AI.Behavior.AttackDangerMult);
			}

			this.m.ValidTargets.push({
				Actor = target.Actor,
				Tile = targetTile,
				Distance = realDist,
				IsRangedUnit = this.isRangedUnit(target.Actor),
				Score = ::Math.maxf(0.01, score),
				OpponentsAdjacent = opponentsAdjacent,
				AlliesAdjacent = alliesAdjacent
			});
		}

		return true;
	}

	// selectBestTargetTile() thinks over several frames, someone on its danger list can be dead by the time it asks about him and his getTile() crashes the game
	local getDangerFromActor = o.getDangerFromActor;
	o.getDangerFromActor = function (_actor, _target, _entity) {
		if (::Legends.S.isEntityNullOrDead(_actor) || !_actor.isPlacedOnMap()) {
			return 0.0;
		}

		return getDangerFromActor(_actor, _target, _entity);
	}

	o.evaluate <- function (_entity) {
		if (this.m.Thread != null) {
			foreach (target in this.m.ValidTargets) {
				if (::Legends.S.isEntityNullOrDead(target.Actor) || !target.Actor.isPlacedOnMap()) {
					this.m.Thread = null;
					break;
				}
			}
		}

		return this.behavior.evaluate(_entity);
	}
});
