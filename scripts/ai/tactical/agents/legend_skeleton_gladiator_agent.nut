this.legend_skeleton_gladiator_agent <- this.inherit("scripts/ai/tactical/agent", {
	m = {},

	function create() {
		this.agent.create();
		this.m.ID = ::Const.AI.Agent.ID.GoblinWolfrider; //needs to be changed //this.m.ID = ::Const.AI.Agent.ID.SkeletonMelee;
		this.m.IsUsingHeat = true;
		this.m.Properties.TargetPriorityHitchanceMult = 0.4;
		this.m.Properties.TargetPriorityHitpointsMult = 0.2;
		this.m.Properties.TargetPriorityRandomMult = 0.0;
		this.m.Properties.TargetPriorityDamageMult = 0.4;
		this.m.Properties.TargetPriorityFleeingMult = 1.0;
		this.m.Properties.TargetPriorityHittingAlliesMult = 0.1;
		this.m.Properties.TargetPriorityFinishOpponentMult = 3.0;
		this.m.Properties.TargetPriorityCounterSkillsMult = 0.5;
		this.m.Properties.TargetPriorityArmorMult = 0.75;
		this.m.Properties.OverallDefensivenessMult = 0.9;
		this.m.Properties.OverallFormationMult = 0.1;
		this.m.Properties.EngageFlankingMult = 5.0;
		this.m.Properties.EngageTargetMultipleOpponentsMult = 2.5;
		this.m.Properties.EngageTargetAlreadyBeingEngagedMult = 0.5;
		this.m.Properties.EngageTargetArmedWithRangedWeaponMult = 2.0;
		this.m.Properties.PreferCarefulEngage = true;
	}

	function onAddBehaviors() {
		this.addBehavior(::new("scripts/ai/tactical/behaviors/ai_engage_melee"));
		this.addBehavior(::new("scripts/ai/tactical/behaviors/ai_engage_ranged"));
		this.addBehavior(::new("scripts/ai/tactical/behaviors/ai_attack_throw_net"));
		this.addBehavior(::new("scripts/ai/tactical/behaviors/ai_disengage"));
		this.addBehavior(::new("scripts/ai/tactical/behaviors/ai_defend"));
		this.addBehavior(::new("scripts/ai/tactical/behaviors/ai_break_free"));
		this.addBehavior(::new("scripts/ai/tactical/behaviors/ai_wake_up_ally"));
		this.addBehavior(::new("scripts/ai/tactical/behaviors/ai_attack_default"));
		this.addBehavior(::new("scripts/ai/tactical/behaviors/ai_attack_splitshield"));
		this.addBehavior(::new("scripts/ai/tactical/behaviors/ai_attack_puncture"));
		this.addBehavior(::new("scripts/ai/tactical/behaviors/ai_switchto_melee"));
		this.addBehavior(::new("scripts/ai/tactical/behaviors/ai_switchto_ranged"));
		this.addBehavior(::new("scripts/ai/tactical/behaviors/ai_defend_shieldwall"));
		this.addBehavior(::new("scripts/ai/tactical/behaviors/ai_defend_knock_back"));
		this.addBehavior(::new("scripts/ai/tactical/behaviors/ai_defend_rotation"));
	}

	function onUpdate() {
		this.setEngageRangeBasedOnWeapon();
		this.m.IsUsingHeat = !this.getStrategy().getStats().IsEngaged;
	}
});
