this.legend_spider_weaver_agent <- this.inherit("scripts/ai/tactical/agent", {
	m = {},

	function create() {
		this.agent.create();
		this.m.ID = ::Const.AI.Agent.ID.Spider;
		this.m.Properties.BehaviorMult[::Const.AI.Behavior.ID.EngageMelee] = 0.0;
		this.m.Properties.IsRangedUnit = true;
		this.m.Properties.TargetPriorityHitchanceMult = 0.5;
		this.m.Properties.TargetPriorityHitpointsMult = 0.25;
		this.m.Properties.TargetPriorityRandomMult = 0.0;
		this.m.Properties.TargetPriorityDamageMult = 0.25;
		this.m.Properties.TargetPriorityFleeingMult = 0.5;
		this.m.Properties.TargetPriorityHittingAlliesMult = 0.1;
		this.m.Properties.TargetPriorityCounterSkillsMult = 0.5;
		this.m.Properties.OverallDefensivenessMult = 1.15;
		this.m.Properties.OverallFormationMult = 1.0;
		this.m.Properties.EngageTargetMultipleOpponentsMult = 1.35;
	}

	function onAddBehaviors() {
		this.addBehavior(::new("scripts/ai/tactical/behaviors/ai_roam"));
		this.addBehavior(::new("scripts/ai/tactical/behaviors/ai_flee"));
		this.addBehavior(::new("scripts/ai/tactical/behaviors/ai_retreat"));
		this.addBehavior(::new("scripts/ai/tactical/behaviors/ai_break_free"));
		this.addBehavior(::new("scripts/ai/tactical/behaviors/ai_disengage"));
		this.addBehavior(::new("scripts/ai/tactical/behaviors/ai_engage_ranged"));
		this.addBehavior(::new("scripts/ai/tactical/behaviors/ai_attack_throw_net"));
		this.addBehavior(::new("scripts/ai/tactical/behaviors/legend_ai_spider_drag_web"));
		this.addBehavior(::new("scripts/ai/tactical/behaviors/ai_attack_default"));
	}

});
