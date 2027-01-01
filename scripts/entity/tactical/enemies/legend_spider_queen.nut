this.legend_spider_queen <- this.inherit("scripts/entity/tactical/legend_spider_abstract", {
	m = {},

	function create() {
		this.m.Type = ::Const.EntityType.LegendSpiderQueen;
		this.m.Stats = ::Const.Tactical.Actor.LegendSpiderQueen;
		this.m.Brush = "bust_spider_queen";
		this.m.Bodies = 2;
		this.m.Heads = 2;
		this.m.Injuries = 2;
		this.m.CorpseName = "A Webherrin";
		this.m.SizeRange = [95, 105];
		this.legend_spider_abstract.create();
		this.m.AIAgent = ::new("scripts/ai/tactical/agents/legend_spider_queen_agent");
		this.m.AIAgent.setActor(this);

		local rolls = ::Legends.Items.extraLootChance(2);
		for (local i = 0; i < rolls; i++) {
			this.m.OnDeathLootTable.extend([
				[100, "scripts/items/misc/spider_silk_item"],
				[60, "scripts/items/misc/poison_gland_item"]
			]);
		}
		this.m.OnDeathLootTable.push([25, "scripts/items/loot/webbed_valuables_item"]);
	}

	function onInit() {
		this.legend_spider_abstract.onInit();
		this.m.BaseProperties.IsImmuneToKnockBackAndGrab = true;
		::Legends.Actives.grant(this, ::Legends.Active.LegendSpiderQueenBite);
		::Legends.Actives.grant(this, ::Legends.Active.LegendSpiderQueenSpawn);
		::Legends.Actives.grant(this, ::Legends.Active.LegendSpiderQueenSpitWeb);
		::Legends.Perks.grant(this, ::Legends.Perk.Pathfinder);
		::Legends.Perks.grant(this, ::Legends.Perk.FastAdaption);
		::Legends.Perks.grant(this, ::Legends.Perk.BattleForged);
		::Legends.Perks.grant(this, ::Legends.Perk.SteelBrow);
		::Legends.Traits.grant(this, ::Legends.Trait.RacialSpider);

		if (::Legends.isLegendaryDifficulty()) {
			::Legends.Perks.grant(this, ::Legends.Perk.LegendBattleheart);
			::Legends.Traits.grant(this, ::Legends.Trait.Fearless);
		}
	}

});
