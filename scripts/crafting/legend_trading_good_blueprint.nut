this.legend_trading_good_blueprint <- this.inherit("scripts/crafting/blueprint", {
	m = {},

	function onCraft(_stash) {
		local crafts = this.getCrafts();
		local price = ::World.State.getCurrentTown() != null ? ::Math.round(this.getCost() / crafts.tofloat()) : 0;
		for (local i = 0; i < crafts; i++) {
			local item = ::new(this.m.ItemScript);
			item.setCraftedTradeGood(price);
			_stash.add(item);
		}
	}
});