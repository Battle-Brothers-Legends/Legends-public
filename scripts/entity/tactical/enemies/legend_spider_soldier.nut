this.legend_spider_soldier <- this.inherit("scripts/entity/tactical/legend_spider_abstract", {
	m = {},

	function create() {
		this.m.Type = ::Const.EntityType.LegendSpiderSoldier;
		this.m.Stats = ::Const.Tactical.Actor.LegendSpiderSoldier;
		this.m.Brush = "bust_spider_soldier";
		this.m.BodyBrush = "bust_spider";
		this.m.Bodies = 4;
		this.m.BodyScale = 1.25;
		this.m.CorpseName = "A Webkampfer";
		this.legend_spider_abstract.create();
		this.m.AIAgent = ::new("scripts/ai/tactical/agents/spider_agent");
		this.m.AIAgent.setActor(this);

		local rolls = ::Legends.Items.extraLootChance(1);
		for (local i = 0; i < rolls; i++) {
			this.m.OnDeathLootTable.extend([
				[60, "scripts/items/misc/spider_silk_item"],
				[40, "scripts/items/misc/poison_gland_item"]
			]);
		}
		this.m.OnDeathLootTable.push([1, "scripts/items/loot/webbed_valuables_item"]);
	}

	function onInit() {
		this.legend_spider_abstract.onInit();
		local b = this.m.BaseProperties;

		if (!::Tactical.State.isScenarioMode() && ::World.getTime().Days >= ::Const.World.Scaling.Beasts.WebknechtDamageIncreaseDay) {
			b.DamageDirectAdd += 0.05;

			if (::World.getTime().Days >= ::Const.World.Scaling.Beasts.WebknechtStatIncreaseDay) {
				b.DamageDirectAdd += 0.05;
				b.MeleeDefense += 5;
				b.RangedDefense += 5;
			}
		}

		::Legends.Actives.grant(this, ::Legends.Active.SpiderBite);
		::Legends.Actives.grant(this, ::Legends.Active.Web);
		::Legends.Actives.grant(this, ::Legends.Active.Footwork);
		::Legends.Perks.grant(this, ::Legends.Perk.Footwork);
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
