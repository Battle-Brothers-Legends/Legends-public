::Const.World.Common.WorldEconomy <- {};

::Const.World.Common.WorldEconomy.Settlement <- {
	UpgradeResourceCost = 50,
}

::Const.World.Common.WorldEconomy.Trade <- {
	// the table to look up the price of an item, unrecorded one will be filled up automatically the first time it shows up
	PriceLookUp = {},

	// the max products should be generated
	PreferProduceNumMax = 9,

	// the maximum stash size of 'this.m.ImportedGoodsInventory' of any settlement
	ImportedGoodsInventorySizeMax = 50,

	// price of filler goods, the raw price of bread is ~52 crowns, so this is a bit overpriced
	// also net cost 50 so funnily it's not a bad filler goods
	PriceOfFillerGoods = 55,

	// don't want a single item to take up a large portion of the budget
	ExpensiveLimitMult = 0.90,

	// percentage of acceptable overbudget
	OverBudgetPct = 0.10,

	// percentage of profit make from investment
	ProfitPct = 0.40,

	// willing percentage of resources to invest on a trade
	PreferInvestmentMin = 1,
	PreferInvestmentMax = 2,

	DecisionID = {
		TradeGoods   = 0,
		Foods       = 1,
		Supplies   = 2,
		Weapons   = 3,
		Armors   = 4,
		Exotic  = 5,
		Misc   = 6,
		COUNT = 7,
	},

	// const for the list of possible decisions and to deciding which goods should be gathered, more can be added if you can specify the conditions
	Decisions = [
		{
			Weight = 2,
			Name = "TradeGoods",
			PreferShops = [],
			PreferNum = 2,
			PreferMax = 6,
			function IsValid( _item, _shopID )
			{
				if (!_item.isItemType(::Const.Items.ItemType.TradeGood))
					return 0;

				return _item.getValue() * 0.65;
			}
		},
		{
			Weight = 1,
			Name = "Foods",
			PreferShops = [],
			PreferNum = 5,
			PreferMax = 20,
			function IsValid( _item, _shopID )
			{
				// must be a food_item and hasn't been bought by player
				if (!::MSU.isKindOf(_item, "food_item") || _item.m.BestBefore != 0.0)
					return 0;

				return _item.getValue();
			}
		},
		{
			Weight = 1,
			Name = "Supplies",
			PreferShops = [],
			PreferNum = 3,
			PreferMax = 10,
			function IsValid( _item, _shopID )
			{
				if (!_item.isItemType(::Const.Items.ItemType.Supply))
					return 0;

				return _item.getValue() * 1.25;
			}
		},
		{
			Weight = 1,
			Name = "Weapons",
			PreferShops = ["building.weaponsmith", "building.fletcher", "building.blackmarket"],
			PreferNum = 2,
			PreferMax = 8,
			function IsValid( _item, _shopID )
			{
				if (_item.isItemType(::Const.Items.ItemType.Ammo))
					return _item.getValue() * 1.33;

				if (_item.isItemType(::Const.Items.ItemType.Weapon))
					return _item.getValue() * 0.70;

				return 0;
			}
		},
		{
			Weight = 1,
			Name = "Armors",
			PreferShops = ["building.armorsmith", "building.marketplace", "building.blackmarket"],
			PreferNum = 2,
			PreferMax = 8,
			function IsValid( _item, _shopID )
			{
				if (_item.isItemType(::Const.Items.ItemType.Armor) || _item.isItemType(::Const.Items.ItemType.Helmet))
					return _item.getValue() * 0.70;

				if (_item.isItemType(::Const.Items.ItemType.Shield))
					return _item.getValue() * 0.82;

				return 0;
			},
		},
		{
			Weight = 2,
			Name = "Exotic",
			PreferShops = ["building.alchemist", "building.kennel", "building.blackmarket"],
			PreferNum = 2,
			PreferMax = 10,
			function IsValid( _item, _shopID )
			{
				if (_shopID == "building.alchemist" && _item.isItemType(::Const.Items.ItemType.Tool))
					return _item.getValue() * 0.70;

				return _item.getValue();
			}
		},
		{
			Weight = 1,
			Name = "Misc",
			PreferShops = [],
			PreferNum = 2,
			PreferMax = 8,
			function IsValid( _item, _shopID )
			{
				return _item.getValue() >= 200 ? _item.getValue() : 0;
			}
		},
	],

	CaravanHistoryType = {
		Initiated = 0,
		Completed = 1,
		Destroyed = 2,
	},

	CaravanHistoryData = {
		type = null,
		originID = "",
		destinationID = "",
		investment = 0,
		profit = 0,
		itemHashes = [],
		coordinates = [],
	},

	function createCaravanHistoryData( _type, _originID, _destinationID, _investment, _profit, _items, _coordinates )
	{
		local data = clone this.CaravanHistoryData;
		data.type = _type;
		data.originID = _originID;
		data.destinationID = _destinationID;
		data.investment = _investment;
		data.profit = _profit;
		data.itemHashes = _items.map(function(item){return item.ClassNameHash;});
		data.coordinates = _coordinates; // an array of length 2 for X, Y hexagonal coordinates; when type is: Initiated->origin settlement, Completed->destination settlement, Destroyed->location of death
		return data;
	}

	function getCaravanHistoryDataItems( _data )
	{
		return _data.itemHashes.map(function(hash){return this.new(::IO.scriptFilenameByHash(hash));});
	}

	function calculateTradingBudget( _settlement, _min = -1, _max = -1 )
	{
		local isMilitary = _settlement.isMilitary();
		local mult = 6.0 * (_settlement.getSize() + 1);

		if (isMilitary) mult *= 2.0;

		if (_settlement.isSouthern()) mult *= 1.75;

		local budget = ::Math.round(::Math.rand(50, 75 + (!isMilitary ? 10 : 0)) * mult);

		if (_min != -1) budget = ::Math.max(_min, budget); // budget shouldn't be smaller than _min

		if (_max != -1) budget = ::Math.min(_max, budget); // budget shouldn't be higher than _max

		return budget;
	}

	function setupTrade( _party, _settlement, _destination, _fixedBudget = -1, _minBudget = -1, _maxBudget = -1 )
	{
		local budget = _fixedBudget != -1 ? _fixedBudget : this.calculateTradingBudget(_settlement, _minBudget, _maxBudget);
		local result = this.makeTradingDecision(_settlement, budget);
		local finance = this.getExpectedFinancialReport(_settlement);

		// spend resources
		_settlement.addWorldEconomyResources(-finance.Investment);

		// set origin settlement
		_party.setOrigin(_settlement);

		// loading goods
		foreach (item in result.Items)
		{
			if (item.getTradeHistorySettlementIDs().len() == 0)
			{
				item.setOriginSettlement(_settlement);
			}
		}

		_party.getStashInventory().assign(result.Items);

		// setup financial flag
		_party.getFlags().set("CaravanProfit", finance.Profit); // expected profit made from this trade
		_party.getFlags().set("CaravanInvestment", finance.Investment); // investment on this trade :)
		_party.getFlags().set("CaravanDestinationID", _destination.getID());

		// record caravan history
		local coords = _settlement.getTile().Coords;
		local caravanHistoryData = this.createCaravanHistoryData(this.CaravanHistoryType.Initiated, _settlement.getID(), _destination.getID(), finance.Investment, finance.Profit, result.Items, [coords.X, coords.Y]);
		_settlement.updateCaravanSentHistory(caravanHistoryData);

		// print log to declare action
		//this.logWarning("Exporting " + _party.getStashInventory().getItems().len() + " items (" + result.Value + " crowns), focusing on trading \'" + result.Decision + "\', investing " + finance.Investment + " resources," /*expecting at least " + finance.Profit + " resouces as profit,*/ + " from " + _settlement.getName() + " via a caravan bound for " + _destination.getName() + " town");
	}

	function getExpectedFinancialReport( _settlement )
	{
		local result = {};
		result.Investment <- ::Math.max(1, ::Math.round(_settlement.getWealthBaseLevel() * ::Math.rand(this.PreferInvestmentMin, this.PreferInvestmentMax) * 0.01));
		result.Profit <- ::Math.round(result.Investment * this.ProfitPct);
		return result;
	}

	function makeTradingDecision( _settlement, _budget )
	{
		local decisions = this.compileTradingDecision(_settlement, _budget);

		if (decisions.Potential.len() == 0) return this.addFillerGoods(_settlement, _budget, null, false, "tools/throwing_net");

		local result;
		local name = ::Legends.Array.rollWeighted(decisions.Potential)[1];

		if (name == "FreshlyProduced")
			result = this.gatherProduce(_settlement, _budget);
		else
			result = this.gatherItems(_settlement, this.DecisionID[name], decisions.ItemList, _budget);

		result.Items.sort(function(_item1, _item2){
			if (_item1.getValue() > _item2.getValue()) return -1;
			else if (_item1.getValue() < _item2.getValue()) return 1;
			else return 0;
		});

		result.Decision <- name; // declare decision to trade what kind of goods
		return result;
	}

	function compileTradingDecision( _settlement, _budget )
	{
		local result = {};
		result.Potential <- [];
		result.ItemList <- [];

		// 1% to just straight up exporting nets \(>-<)/ instead of compiling any data
		if (::Math.rand(1, 100) == 1) return result;

		local acceptableBudget = ::Math.round(_budget * (1.0 + this.OverBudgetPct));
		local tooExpensiveLimit = ::Math.round(_budget * this.ExpensiveLimitMult);

		for(local i = 0; i < this.DecisionID.COUNT; ++i)
		{
			result.ItemList.push({
				Items = [],
				Average = 0,
				Total = 0,
			});
		}

		foreach(building in _settlement.getBuildings())
		{
			local stash = building.getStash();
			local shopID = building.getID();

			if (stash == null)
				continue;

			foreach(d in this.Decisions)
			{
				if (d.PreferShops.len() > 0 && d.PreferShops.find(shopID) == null)
					continue;

				foreach(_item in stash.getItems())
				{
					if (_item == null)
						continue;

					local v = ::Math.floor(d.IsValid(_item, shopID));

					if (v < 1 || // check if the item meets the condition of this 'choice of goods'
						v >= tooExpensiveLimit) // a single item should not cost a large portion of the available budget
						continue;

					result.ItemList[this.DecisionID[d.Name]].Total += v;
					result.ItemList[this.DecisionID[d.Name]].Items.push({
						Item = _item,
						Stash = stash,
					});
				}
			}
		}

		foreach(i, list in result.ItemList)
		{
			local num = list.Items.len();

			if (num == 0) continue;

			list.Average = ::Math.floor(list.Total / num);

			local a = ::Math.floor(acceptableBudget / list.Average);

			if (a <= 0) continue;

			// the buy power is less than the prefer number of goods to gather
			if (a < this.Decisions[i].PreferNum)
			{
				// when the goods num is too low
				if (this.Decisions[i].PreferNum - 2 <= 0) continue;

				// chance to discard this decision
				//if (::Math.rand(1, 3) == 1) continue;

				// chance to discard this decision
				if (::Math.rand(a, this.Decisions[i].PreferNum) > this.Decisions[i].PreferNum + ::Math.floor((a - this.Decisions[i].PreferNum) / 2)) continue;
			}

			result.Potential.push([this.Decisions[i].Weight, this.Decisions[i].Name]);
		}

		if (_settlement.getProduce().len() > 0) result.Potential.push([1, "FreshlyProduced"]);

		return result;
	}

	function addFillerGoods( _settlement, _budget, _target = null, _isFull = false, _itemScript = "supplies/bread_item" )
	{
		local max = 15;

		if (_target == null) {
			_target = { Items = [], Value = 0, Decision = "FillerGoods" };
		} else max -= _target.Items.len();

		if (max <= 0) return _target;

		if (_isFull) max = ::Math.min(2, max);

		local num = ::Math.min(max, ::Math.max(1, ::Math.floor(_budget / this.PriceOfFillerGoods)));

		for (local i = 0; i < num; ++i)
		{
			_target.Items.push(::new("scripts/items/" + _itemScript));
			_target.Value += this.PriceOfFillerGoods;
		}

		return _target;
	}

	function gatherProduce( _settlement, _budget )
	{
		local map = {}; // to gather data for the weighted container
		local array = []; // for the weighted container
		local extra = ::Math.round(_budget * this.OverBudgetPct);
		local min = 9999999;

		foreach(p in _settlement.getProduce())
		{
			if (p in map)
			{
				map[p][0] += 1;
				continue;
			}

			map[p] <- [1, p];

			if (!(p in this.PriceLookUp)) this.PriceLookUp[p] <- ::new("scripts/items/" + p).getValue();

			if (min > this.PriceLookUp[p]) min = this.PriceLookUp[p];
		}

		// fill up the weighted array
		foreach(_, pair in map)
		{
			array.push(pair);
		}

		local tries = 0;
		local isOverBudget = false;
		local result = { Items = [], Value = 0 };

		while(tries < 25 && array.len() > 0)
		{
			local r = ::Legends.Array.rollWeighted(array)[1];

			if (this.PriceLookUp[r] > _budget)
			{
				if (isOverBudget || this.PriceLookUp[r] > _budget + extra)
				{
					++tries;
					// remove from selection list when the price can no longer be affordable
					for (local i = array.len() - 1; i >= 0; --i) {
						if (array[i][1] == r) {
							array.remove(i);
							break;
						}
					}
					continue;
				}

				// willing to go over budget for a little bit
				isOverBudget = true;
				_budget += extra;
			}

			// adds to the list
			result.Items.push(::new("scripts/items/" + r));

			// adds up the total cost
			result.Value += this.PriceLookUp[r];

			// reduces the remaining budget
			_budget -= this.PriceLookUp[r];

			// see if it exceeds the threshold
			if (result.Items.len() >= this.PreferProduceNumMax) break;

			// check if the remaining budget can still be enough to buy the cheapest product
			if (_budget < min) break;
		}

		// spend the last remaining budget for breads, who wouldn't want bread :)
		if (_budget >= this.PriceOfFillerGoods) this.addFillerGoods(_settlement, _budget, result, result.Items.len() >= this.PreferProduceNumMax);

		return result;
	}

	function gatherItems( _settlement, _index, _array, _budget )
	{
		local result = { Items = [], Value = 0 };
		local extra = ::Math.round(_budget * this.OverBudgetPct);
		local data = _array[_index];
		local isOverBudget = false;
		local tries = 0;

		while(tries < 50 && _budget > data.Average && data.Items.len() > 0)
		{
			local _i = data.Items.remove(::Math.rand(0, data.Items.len() - 1));
			local v = _i.Item.getValue();

			// check if the budget is enough to buy
			if (v > _budget)
			{
				if (isOverBudget || v > _budget + extra)
				{
					++tries;
					continue;
				}

				// willing to go over budget for a little bit
				isOverBudget = true;
				_budget += extra;
			}

			// adds to the list
			result.Items.push(_i.Item);

			// adds up the total cost
			result.Value += v;

			// removes from origin stash
			_i.Stash.remove(_i.Item);

			// reduces the remaining budget
			_budget -= v;

			if (result.Items.len() >= this.Decisions[_index].PreferMax) break;

			data.Total -= v;
			// recalculate the average price
			data.Average = ::Math.floor(data.Total / data.Items.len());
		}

		// spend the last remaining budget for breads, who wouldn't want bread :)
		if (_budget >= this.PriceOfFillerGoods) this.addFillerGoods(_settlement, _budget, result, result.Items.len() >= this.Decisions[_index].PreferMax);

		return result;
	}
};
