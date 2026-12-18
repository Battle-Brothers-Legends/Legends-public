this.legend_bronze_ingots_item <- this.inherit("scripts/items/trade/trading_good_item", {
	m = {},

	function create() {
		this.trading_good_item.create();
		this.m.ID = "misc.legend_bronze_ingots";
		this.m.Name = "Bronze Ingots";
		this.m.Description = "Copper and Tin smelted together and cast into ingots of hardened bronze. Traders will pay good coin for this.";
		this.m.Icon = "trade/legend_bronze_ingots.png";
		this.m.Culture = ::Const.World.Culture.Neutral;
		this.m.ProducingBuildings = [
			"attached_location.ore_smelters"
		];
		this.m.Value = 400;
		this.m.ResourceValue = 2;
	}
});
