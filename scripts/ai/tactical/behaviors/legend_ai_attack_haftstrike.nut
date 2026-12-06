this.legend_ai_attack_haftstrike <- this.inherit("scripts/ai/tactical/behaviors/ai_attack_default", {
	m = {},

	function create() {
		this.m.ID = ::Const.AI.Behavior.ID.LegendHaftstrike;
		this.m.Order = ::Const.AI.Behavior.Order.LegendHaftstrike;
		this.m.PossibleSkills = [::Legends.Actives.getID(::Legends.Active.LegendHaftstrike)];
		this.behavior.create();
	}

	function onEvaluate(_entity) {
		local skills = this.getAgent().getActor().getSkills().getAllSkillsOfType(::Const.SkillType.Active);
		local hasOtherSkills = false;
		foreach (skill in skills) {
			if (skill != null && skill.isAttack() && skill.isUsable() && skill.isAffordable()) {
				hasOtherSkills = true;
				break;
			}
		}

		return ((!hasOtherSkills && this.selectSkill(this.m.PossibleSkills) != null) ? 0 : this.onlyHaftstrikeEvaluate(_entity));
	}

	function onlyHaftstrikeEvaluate(_entity) {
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

		local bestTarget = this.m.Skill.isRanged() ? this.queryBestRangedTarget(_entity, this.m.Skill, targets) : this.queryBestMeleeTarget(_entity, this.m.Skill, targets);

		if (bestTarget.Target == null) {
			return ::Const.AI.Behavior.Score.Zero;
		}

		if (this.getAgent().getIntentions().IsChangingWeapons) {
			score *= ::Const.AI.Behavior.AttackAfterSwitchWeaponMult;
		}

		this.m.TargetTile = bestTarget.Target.getTile();
		return ::Math.max(0, ::Const.AI.Behavior.Score.Attack * bestTarget.Score * score); // using regular attack score rather than haftstrike since its our only attack
	}
});
