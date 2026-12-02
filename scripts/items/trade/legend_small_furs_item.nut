this.legend_small_furs_item <- this.inherit("scripts/items/trade/trading_good_item", {
	m = {},

	function create() {
		this.trading_good_item.create();
		this.m.ID = "misc.legend_small_furs";
		this.m.Name = "Fur Scraps";
		this.m.Description = "Furs from small wild animals, and offcuts from larger skins";
		this.m.Icon = "trade/legend_small_furs.png";
		this.m.Culture = ::Const.World.Culture.Northern;
		this.m.ProducingBuildings = [
			"attached_location.trapper",
			"attached_location.hunters_cabin"
		];
		this.m.Value = 30;
		this.m.ResourceValue = 1;
	}
});
