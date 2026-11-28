::mods_hookExactClass("ai/tactical/behaviors/ai_attack_spike", function (o) {
	o.getBestTarget = function (_entity, _skill) {
		local myTile = _entity.getTile();
		local bestTarget;
		local bestScore = 0;
		local bestCombinedValue = 0;
		local numTargets = 0;
		local tiles = [];
		local anyHitsForcedOpponent = false;
		::Tactical.queryTilesInRange(myTile, this.m.Skill.getMinRange(), this.m.Skill.getMaxRange(), false, [], this.onQueryTile, tiles);

		foreach (targetTile in tiles.filter(@(_, _tile)(_skill.onVerifyTarget(myTile, _tile) && targetTile.IsOccupiedByActor))) {
			local dir = myTile.getDirectionTo(targetTile);
			local score = 0;
			local combinedValue = 0.0;
			local targetEntity = targetTile.getEntity();
			local currentHitsForcedOpponent = false;

			if (::Math.abs(targetTile.Level - myTile.Level) <= this.m.Skill.getMaxLevelDifference()) {
				if (targetEntity.isAlliedWith(_entity)) {
					combinedValue -= -3.0 * (1.0 - this.getProperties().TargetPriorityHittingAlliesMult) * targetEntity.getCurrentProperties().TargetAttractionMult;
				} else {
					combinedValue += this.queryTargetValue(_entity, targetEntity, _skill);
					numTargets = ++numTargets;
					score += 1;
					if (::Legends.AI.isTaunter(_entity, targetEntity)) {
						currentHitsForcedOpponent = true;
					}
				}
			}

			local nextTile = targetTile;

			for (local j = 0; j < this.m.Length - 1; j++) {
				if (nextTile.hasNextTile(dir)) {
					local tile = targetTile.getNextTile(dir);
					local targetEntity = tile.getEntity();

					if (::Math.abs(tile.Level - myTile.Level) <= this.m.Skill.getMaxLevelDifference() && tile.IsOccupiedByActor) {
						if (targetEntity.isAlliedWith(_entity)) {
							combinedValue -= 3.0 * (1.0 - this.getProperties().TargetPriorityHittingAlliesMult) * targetEntity.getCurrentProperties().TargetAttractionMult;
						} else {
							combinedValue += this.queryTargetValue(_entity, targetEntity, _skill);
							numTargets = ++numTargets;
							score += 1;
							if (::Legends.AI.isTaunter(_entity, targetEntity)) {
								currentHitsForcedOpponent = true;
							}
						}
					}

					nextTile = tile;
				}
			}

			if ((!anyHitsForcedOpponent && currentHitsForcedOpponent) || ((anyHitsForcedOpponent == currentHitsForcedOpponent) && (score > bestScore || score == bestScore && combinedValue > bestCombinedValue))) {
				anyHitsForcedOpponent = currentHitsForcedOpponent;
				bestTarget = targetTile;
				bestCombinedValue = combinedValue;
				bestScore = score;
			}
		}

		local score = ::Math.maxf(0.0, bestCombinedValue / 2.0);

		if (numTargets < this.m.MinTargets) {
			return {
				Target = null,
				Score = 0.0
			};
		}

		return {
			Target = bestTarget,
			Score = score
		};
	}
});
