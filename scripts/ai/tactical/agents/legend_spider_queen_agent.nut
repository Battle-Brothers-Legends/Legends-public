this.legend_spider_queen_agent <- this.inherit("scripts/ai/tactical/agents/spider_agent", {
	m = {},

	function onAddBehaviors() {
		this.spider_agent.onAddBehaviors();
		this.addBehavior(::new("scripts/ai/tactical/behaviors/legend_ai_spider_spawn"));
	}

});
