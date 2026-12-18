::mods_hookBaseClass("items/trade/trading_good_item", function ( o ) {
	
	o.m.IsCraftedTradeGood <- false;
	o.m.CraftedPrice <- 0;

	o.setBoughtAtPrice <- function( _price ) {
		this.m.BoughtAtPrice = _price;
	}

	o.setCraftedTradeGood <- function( _price ) {
		this.m.BoughtAtPrice = 0;
		this.m.IsCraftedTradeGood = true;
		this.m.CraftedPrice = _price;
	}

	o.isProducedInTown <- function( _town ) {
		if (this.getOriginSettlementID() > 0 && this.getOriginSettlementID() == _town.getID()) {
			return true;
		}

		foreach (b in this.m.ProducingBuildings) {
			if (_town.hasAttachedLocation(b)) {
				return true;
			}
		}

		return false;
	}

	o.getBuyPrice = function() {
		if (this.m.IsSold) {
			return this.getSellPrice();
		}

		if (("State" in ::World) && ::World.State != null && ::World.State.getCurrentTown() != null) {
			local town = ::World.State.getCurrentTown();
			local isLocalCulture = this.m.Culture == ::Const.World.Culture.Neutral || town.getCulture() == this.m.Culture || town.hasBuilding("building.port");
			local producedMult = this.isProducedInTown(town) ? ::Const.World.Assets.BaseBuyPrice : ::Const.World.Assets.BuyPriceNotProducedHere;
			local cultureMult = isLocalCulture ? 1.0 : ::Const.World.Assets.BuyPriceNotLocalCulture;
			return ::Math.max(this.getSellPrice(), ::Math.ceil(this.getValue() * this.getBuyPriceMult() * ::World.Assets.m.BuyPriceTradeMult * this.getPriceMult() * town.getBuyPriceMult() * producedMult * cultureMult));
		}

		return this.item.getBuyPrice();
	}

	o.getSellPrice = function() {
		if (this.m.IsBought) {
			return this.getBuyPrice();
		}

		if (("State" in ::World) && ::World.State != null && ::World.State.getCurrentTown() != null) {
			local town = ::World.State.getCurrentTown();
			local isLocalCulture = this.m.Culture == ::Const.World.Culture.Neutral || town.getCulture() == this.m.Culture || town.hasBuilding("building.port");
			local producedMult = this.isProducedInTown(town) ? ::Const.World.Assets.BaseSellPrice : ::Const.World.Assets.SellPriceNotProducedHere;
			local cultureMult = isLocalCulture ? 1.0 : ::Const.World.Assets.SellPriceNotLocalCulture;
			return ::Math.floor(this.getValue() * this.getSellPriceMult() * ::World.Assets.m.SellPriceTradeMult * town.getSellPriceMult() * producedMult * cultureMult);
		}

		return this.item.getSellPrice();
	}

	local getTooltip = o.getTooltip;
	o.getTooltip = function() {
		local result = getTooltip();

		if (this.m.IsCraftedTradeGood) {
			result.push({
				id = 7,
				type = "text",
				text = "Crafted %craftHistory%",
				param = [
					["craftHistory", this.m.CraftedPrice > 0 ? "for [img]gfx/ui/tooltips/money.png[/img]" + this.m.CraftedPrice : " in camp"] // Assumes that 0 crafted price means it was crafted in camp instead of at a settlement taxidermist
				]
			});
		}

		return result;
	}
});