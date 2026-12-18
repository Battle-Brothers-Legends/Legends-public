::mods_hookExactClass("ai/tactical/behaviors/ai_hex", function (o) {

	o.findBestTarget = function (_entity, _targets) {
		local bestScore = 0.0;
		local bestTarget;
		local dotDamage = 0;
		local effects = _entity.getSkills().getAllSkillsOfType(::Const.SkillType.DamageOverTime);

		foreach (dot in effects) {
			dotDamage += dot.getDamage();
		}

		foreach (opponent in _targets) {
			local target = opponent.Actor;
			local opponentTile = opponent.Actor.getTile();

			if (!this.m.Skill.isUsableOn(opponentTile)) {
				continue;
			}

			local score = 10.0;

			if (::Legends.Effects.has(target, ::Legends.Effect.HexSlave)) {
				continue;
			}

			score *= (target.getHitpointsPct() * (100.0 / target.getHitpoints())) * (1.0 + target.getLevel() * ::Const.AI.Behavior.HexCharacterLevelMult);

			if (target.getHitpoints() <= dotDamage) {
				score *= ::Const.AI.Behavior.HexDOTCanKillMult;
			}

			if (target.isPlayerControlled()) {
				if (target.getLevel() <= 2 && this.getStrategy().getAveragePlayerLevel() >= 6 && target.getArmorMax(::Const.BodyPart.Body) + target.getArmorMax(::Const.BodyPart.Head) <= this.getStrategy().getAveragePlayerArmor() * 0.4) {
					score *= ::Const.AI.Behavior.LikelyPlayerBaitMult;
				}
			}

			local taunter = this.getAgent().getForcedOpponent();
			if (taunter != null && taunter.getID() == target.getID()) {
				score *= 100.0;
			}

			if (::Legends.Actives.has(target, ::Legends.Active.Indomitable)) {
				score *= ::Const.AI.Behavior.HexAgainstIndomitable;
			}

			if (::MSU.isKindOf(target, "player") || ::MSU.isKindOf(target, "firstborn") || ::MSU.isKindOf(target, "envoy")) {
				score *= ::Const.AI.Behavior.HexPreferPlayerMult;
			}

			if ((::Legends.Effects.has(target, ::Legends.Effect.Charmed) || ::Legends.Effects.has(target, ::Legends.Effect.LegendInfatuated)) && !::MSU.isKindOf(target, "player")) {
				score *= ::Const.AI.Behavior.HexNotAGoodTargetMult;
			}

			score *= target.getCurrentProperties().TargetAttractionMult * target.getCurrentProperties().AggroMult;

			if (score > bestScore) {
				bestScore = score;
				bestTarget = target;
			}
		}

		return {
			Target = bestTarget,
			Score = bestScore * 0.1
		};
	}
});
