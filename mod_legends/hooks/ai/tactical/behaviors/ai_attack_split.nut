::mods_hookExactClass("ai/tactical/behaviors/ai_attack_split", function (o) {
	o.getBestTarget = function (_entity, _skill) {
		local myTile = _entity.getTile();
		local bestTarget;
		local bestScore = 0;
		local bestCombinedValue = 0;
		local tiles = [];
		local anyHitsForcedOpponent = false;
		::Tactical.queryTilesInRange(myTile, this.m.Skill.getMinRange(), this.m.Skill.getMaxRange(), false, [], this.onQueryTile, tiles);

		foreach (targetTile in tiles.filter(@(_, _tile)(_skill.onVerifyTarget(myTile, _tile)))) {
			local dir = myTile.getDirectionTo(targetTile);
			local score = 0;
			local combinedValue = 0.0;
			local currentHitsForcedOpponent = false;
			local tilesHit = [targetTile];
			for (local i = 0; i < this.m.Length - 1; i++) {
				if (tilesHit[i].hasNextTile(dir)) {
					tilesHit.push(tilesHit[i].getNextTile(dir));
				} else {
					break;
				}
			}

			foreach (tile in tilesHit) {
				if (::Math.abs(tile.Level - myTile.Level) <= this.m.Skill.getMaxLevelDifference() && tile.IsOccupiedByActor) {
					local targetEntity = tile.getEntity();
					if (targetEntity.isAlliedWith(_entity)) {
						combinedValue -= 3.0 * (1.0 - this.getProperties().TargetPriorityHittingAlliesMult) * tile.getEntity().getCurrentProperties().TargetAttractionMult;
					} else {
						combinedValue += this.queryTargetValue(_entity, targetEntity, _skill);
						score += 1.0;
						if (::Legends.AI.isTaunter(_entity, targetEntity)) {
							currentHitsForcedOpponent = true;
						}
					}
				}
			}

			if (score < this.m.MinTargets) {
				continue;
			}

			if ((!anyHitsForcedOpponent && currentHitsForcedOpponent) || ((anyHitsForcedOpponent == currentHitsForcedOpponent) && (score > bestScore || score == bestScore && combinedValue > bestCombinedValue))) {
				anyHitsForcedOpponent = currentHitsForcedOpponent;
				bestTarget = targetTile;
				bestCombinedValue = combinedValue;
				bestScore = score;
			}
		}

		local score = ::Math.maxf(0.0, bestCombinedValue / 2.0);
		return {
			Target = bestTarget,
			Score = score
		};
	}
});
