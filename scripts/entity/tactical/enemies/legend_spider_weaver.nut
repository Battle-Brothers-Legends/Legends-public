this.legend_spider_weaver <- this.inherit("scripts/entity/tactical/legend_spider_abstract", {
	m = {},

	function create() {
		this.m.Type = ::Const.EntityType.LegendSpiderWeaver;
		this.m.Stats = ::Const.Tactical.Actor.LegendSpiderWeaver;
		this.m.Brush = "bust_spider_weaver";
		this.m.CorpseName = "A Webmeister";
		this.m.SizeRange = [85, 100];
		this.legend_spider_abstract.create();
		this.m.AIAgent = ::new("scripts/ai/tactical/agents/legend_spider_weaver_agent");
		this.m.AIAgent.setActor(this);

		local rolls = ::Legends.Items.extraLootChance(1);
		for (local i = 0; i < rolls; i++) {
			this.m.OnDeathLootTable.extend([
				[100, "scripts/items/misc/spider_silk_item"]
			]);
		}
	}

	function hasRangedWeapon(_trueRangedOnly = false) {
		return true;
	}

	function onInit() {
		this.legend_spider_abstract.onInit();
		local web = this.getSprite("body_detail");
		web.setBrush("bust_spider_weaver_body_01_web");
		web.Visible = true;
		::Legends.Actives.grant(this, ::Legends.Active.LegendSpiderWeaverShootWeb);
		::Legends.Actives.grant(this, ::Legends.Active.LegendSpiderWeaverDragWeb);
		::Legends.Actives.grant(this, ::Legends.Active.LegendSpiderWeaverStab);
		::Legends.Perks.grant(this, ::Legends.Perk.Footwork);
		::Legends.Perks.grant(this, ::Legends.Perk.Pathfinder);
		::Legends.Perks.grant(this, ::Legends.Perk.LegendNetCasting);
		::Legends.Traits.grant(this, ::Legends.Trait.RacialSpider);

		if (::Legends.isLegendaryDifficulty()) {
			::Legends.Effects.grant(this, ::Legends.Effect.Dodge);
			::Legends.Effects.grant(this, ::Legends.Perk.LegendTumble); // :evilgrin:
			::Legends.Traits.grant(this, ::Legends.Trait.Fearless);
		}
	}

});
