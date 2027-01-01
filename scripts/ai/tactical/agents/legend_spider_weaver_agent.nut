this.legend_spider_weaver_agent <- this.inherit("scripts/ai/tactical/agents/spider_agent", {
	m = {},

	function create() {
		this.spider_agent.create();
		this.m.Properties.OverallFormationMult = 1.0;
		this.m.Properties.EngageTargetMultipleOpponentsMult = 0.5;
		this.m.Properties.PreferCarefulEngage = true;
	}

	function onUpdate() {
		this.spider_agent.onUpdate();
		this.m.Properties.EngageRangeMin = 1;
		this.m.Properties.EngageRangeMax = 2;
		this.m.Properties.EngageRangeIdeal = 2;
	}

});
