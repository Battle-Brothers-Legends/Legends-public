this.legend_spider_leaper <- this.inherit("scripts/entity/tactical/legend_spider_abstract", {
	m = {},

	function create() {
		this.m.Type = ::Const.EntityType.LegendSpiderLeaper;
		this.m.Stats = ::Const.Tactical.Actor.LegendSpiderLeaper;
		this.m.Brush = "bust_spider_leaper";
		this.m.CorpseName = "A Webknecht Leaper";
		this.m.SizeRange = [85, 100];
		this.legend_spider_abstract.create();
		this.m.AIAgent = ::new("scripts/ai/tactical/agents/legend_spider_leaper_agent");
		this.m.AIAgent.setActor(this);

		local rolls = ::Legends.Items.extraLootChance(1);
		for (local i = 0; i < rolls; i++) {
			this.m.OnDeathLootTable.extend([
				[60, "scripts/items/misc/spider_silk_item"],
				[40, "scripts/items/misc/poison_gland_item"]
			]);
		}
	}

	function onInit() {
		this.legend_spider_abstract.onInit();
		::Legends.Actives.grant(this, ::Legends.Active.LegendSpiderLeaperBite);
		::Legends.Actives.grant(this, ::Legends.Active.LegendSpiderLeaperJump);
		::Legends.Perks.grant(this, ::Legends.Perk.Pathfinder);
		::Legends.Perks.grant(this, ::Legends.Perk.Backstabber);
		::Legends.Perks.grant(this, ::Legends.Perk.FastAdaption);
		::Legends.Traits.grant(this, ::Legends.Trait.RacialSpider);

		if (::Legends.isLegendaryDifficulty()) {
			::Legends.Effects.grant(this, ::Legends.Effect.Dodge);
			::Legends.Traits.grant(this, ::Legends.Trait.Fearless);
		}
	}

});
