::mods_hookExactClass("entity/world/settlement", function(o)
{
	o.m.FemaleDraftList <- [];
	o.m.StablesList <- [];
	o.m.LastStablesUpdate <- 0.0;
	o.m.StablesSeed <- 0;
	o.m.ImportedGoodsInventory <- null;
	o.m.IsUpgrading <- false;
	o.m.CaravanReceivedHistory <- array(7,[]); // 7-day rolling window recording all caravans received
	o.m.CaravanSentHistory <- array(7,[]); // 7-day rolling window recording all caravans sent
	o.m.SurroundingTileData <- null;
	o.m.SurroundingTileDataDefaultRadius <- 10;
	o.m.TempBuildSettings <- null;
	o.m.SettlementEncountersCooldownUntil <- 0.0;
	o.m.SettlementEncounters <- [];

	o.setUpgrading <- function ( _v )
	{
		this.m.IsUpgrading = _v;
	}

	o.isUpgrading <- function ()
	{
		return this.m.IsUpgrading;
	}

	o.setSize <- function ( _v )
	{
		this.m.Size = _v;

		if (this.m.Name == "")
		{
			this.m.Name = this.getRandomName(this.m.Names[_v - 1]);

			if (this.hasLabel("name"))
			{
				this.getLabel("name").Text = this.m.Name;
			}
		}

		this.updateSprites();

		if (this.m.IsActive) {
			this.m.HousesType = this.getHousesType();
			foreach (h in this.m.HousesTiles) {
				local tile = ::World.getTileSquare(h.X, h.Y);
				tile.clear(::Const.World.DetailType.Houses);
				local d = tile.spawnDetail("world_houses_0" + this.m.HousesType + "_0" + h.V, ::Const.World.ZLevel.Object - 3, ::Const.World.DetailType.Houses);
				d.Scale = 0.85;
			}
		}
	}

	o.changeSupportedOrAbandonedAttachedLocations <- function () {
		local attachedLocations = this.getAttachedLocations();
		local limit = this.getAttachedLocationsMax();
		// The settlement is shrinking and will have to abandon attached locations that exceed the Tier limit
		local active = this.getActiveAttachedLocations().len();
		local activeNonAbandoned = this.getActiveNonAbandonedAttachedLocations().len();
		while (activeNonAbandoned > limit) {
			foreach (location in attachedLocations) {
				if (!location.isAbandoned()) {
					location.setAbandoned(true);
					break;
				}
			}
			local newActiveNonAbandoned = this.getActiveNonAbandonedAttachedLocations().len();
			if (newActiveNonAbandoned == activeNonAbandoned) {
				::logError("Failed to abandon an attached location for settlement " + this.getName() + " when reducing its size to " + limit);
				break;
			}
			activeNonAbandoned = newActiveNonAbandoned;
		}
		// Check if we can repopulate attached locations that were previously abandoned
		for (local i = 0; i < ::Math.min(attachedLocations.len(), limit); i++) {
			attachedLocations[i].setAbandoned(false);
		}
	}

	o.getActiveNonAbandonedAttachedLocations <- function () {
		local ret = [];
		foreach (loc in this.getAttachedLocations()) {
			if (loc.isActive() && !loc.isAbandoned()) {
				ret.push(loc);
			}
		}
		return ret;
	}

	o.changeSize <- function ( _v )
	{
		this.setUpgrading(false);
		_v = ::Math.max(1, _v);
		this.setSize(::Math.min(3, _v));
		this.changeSupportedOrAbandonedAttachedLocations();
	}

	o.getDraftList <- function ()
	{
		local L = clone this.m.DraftList;

		if (::Legends.Mod.ModSettings.getSetting("FemaleGenderPercent").getValue() > 0) {
			L.extend(this.m.FemaleDraftList);
		}

		return L;
	}

	o.getStablesList <- function ()
	{
		return this.m.StablesList;
	}

	o.getHousesMin <- function ()
	{
		return this.m.HousesMin;
	}

	o.getHousesMax <- function ()
	{
		return this.m.HousesMax;
	}

	o.getHousesType <- function ()
	{
		return this.m.HousesType;
	}

	o.getAttachedLocationsMax <- function ()
	{
		return this.m.AttachedLocationsMax;
	}

	// It will be easier to search for usages of "getSettlementTier" rather than "getSize"
	o.getSettlementTier <- function ()
	{
		return this.m.Size;
	}

	local getTooltip = o.getTooltip;
	o.getTooltip = function ()
	{
		local ret = getTooltip();
		// add noble house flavor tooltip
		foreach (i in this.m.Factions) {
			local f = ::World.FactionManager.getFaction(i);
			if (f == null || f.getType() != ::Const.FactionType.NobleHouse) {
				continue;
			}

			local icon = f.getUIBanner();
			foreach (entry in ret) {
				if ("icon" in entry && entry.icon == icon) {
					entry.text += ::Const.GetFactionNobleFlavorText(f);
					break;
				}
			}
		}

		if (!this.m.IsActive)
			return ret;

		if (this.m.IsVisited && this.isUpgrading())
			ret.insert(2, {
				id = 3,
				type = "text",
				icon = "ui/icons/special.png",
				text = "Is currently being upgraded"
			});


		local scouted = false;
		if (::World.Assets.m.ProfessionEffect.LegendOnTheGrapevine > 0) {
			local towns = ::World.EntityManager.getSettlements();
			local playerTile = ::World.State.getPlayer().getTile();
			towns.sort(@(a, b) playerTile.getDistanceTo(a.getTile()) <=> playerTile.getDistanceTo(b.getTile()));

			for (local i = 0; i < ::Math.min(::World.Assets.m.ProfessionEffect.LegendOnTheGrapevine, towns.len()); i++) {
        		if (towns[i].getID() == this.getID()) {
            		scouted = true;
            		break;
        		}
			}
		}

		local contracts = this.getContracts();
		if (scouted || ::Legends.Mod.ModSettings.getSetting("ShowSettlementContracts").getValue()) {
			foreach(i, c in contracts) {
				if (!c.isActive()) {
					ret.push({
						id = 10 + i,
						type = "text",
						icon = "ui/icons/contract_scroll.png",
						text = c.getName()
					});
				}
			}
		}

		if (scouted || ::Legends.Mod.ModSettings.getSetting("ShowSettlementSituations").getValue()) {
			local situations = this.getSituations();
			local addedSituations = {};
			foreach(i, s in situations) {
				if (s.isValid() && !(s.getValidUntil() == 0 && !::World.Contracts.hasContractWithSituation(s.getInstanceID()))) {
					local id = s.getID();

					if (!(id in addedSituations)) {
						ret.push({
							id = 10 + contracts.len() + i,
							type = "text",
							icon = s.getIcon(),
							text = s.getName()
						});
						addedSituations[id] <- true;
					}
				}
			}
		}
		else if (::World.Assets.m.ProfessionEffect.LegendOnTheGrapevine <= 0 && ::World.State.getDistantVisionBonus()) {
			foreach( s in this.m.Situations )
			{
				ret.push({
					id = 6,
					type = "text",
					text = "Has current event: " + s.getName()
				});
			}
		}

		if (scouted || ::Legends.Mod.ModSettings.getSetting("ShowSettlementPrices").getValue()) {
			ret.push({
				id = 100,
				type = "text",
				icon = "ui/icons/bag.png",
				text = "Buy Price: [color=%positive%]" + ::Math.ceil(this.getBuyPriceMult() * ::Const.World.Assets.BaseBuyPrice * ::Const.Difficulty.BuyPriceMult[::World.Assets.getEconomicDifficulty()] * 100) + "%[/color]"
			});

			ret.push({
				id = 101,
				type = "text",
				icon = "ui/icons/automation_sell_item.png",
				text = "Sell Price: [color=%negative%]" + ::Math.floor(this.getSellPriceMult() * ::Const.World.Assets.BaseSellPrice * ::Const.Difficulty.SellPriceMult[::World.Assets.getEconomicDifficulty()] * 100) + "%[/color]"
			});
		}

		if (::Const.LegendMod.DebugMode)
			ret.push({
				id = 6,
				type = "hint",
				text = "Resources: " + this.getResources()
			});

		if (::Const.LegendMod.DebugMode)
			ret.push({
				id = 6,
				type = "hint",
				text = "Generating Resources: " + this.getNewResources()
			});

		if (::Const.LegendMod.DebugMode || this.m.IsVisited)
			ret.extend([
				{
					id = 6,
					type = "hint",
					icon = "ui/icons/settlement_tier_icon.png",
					divider = "top",
					text = "Settlement Tier: " + this.getSize()
				},
				{
					id = 6,
					type = "hint",
					icon = "ui/icons/asset_money_small.png",
					text = "Wealth " + this.getWealth() + " %"
				}
			]);

		return ret;
	}

	// Use addWorldEconomyResources instead so it is easier to search for usages. Keeping this here for compatibility
	o.addResources <- function ( _v )
	{
		this.setResources(this.getResources() + _v);
	}

	// Use this instead of addResources so it is easier to search for usages
	o.addWorldEconomyResources <- function ( _v )
	{
		this.setResources(this.getResources() + _v);
	}


	o.getWealth <- function ()
	{
		return ::Math.round(100.0 * (1.0 * this.getResources() / this.getWealthBaseLevel()));
	}

	o.getWealthBaseLevel <- function ()
	{
		local baseLevel = 50 + this.getSize() * 50;
		if (this.isMilitary())
			baseLevel += 50.0;

		if (this.isSouthern())
			baseLevel += 100;
		return baseLevel;
	}


	o.getSpriteName <- function () {
		return "legend_" + this.m.Sprite + (this.isUpgrading() ? "_upgrade" : "");
	}

	local getUIContractInformation = o.getUIContractInformation;
	o.getUIContractInformation = function ()
	{
		local result = getUIContractInformation();

		foreach(contract in this.getContracts() )
		{
			foreach (entry in result.Contracts)
			{
				if (entry.ID != contract.getID())
					continue;

				entry.CategoryIcon <- contract.getUICategoryIcon();
				entry.Alignment <- ::Legends.Mod.ModSettings.getSetting("ContractCategoryIconAlignment").getValue().tolower();
				break;
			}
		}

		return result;
	}

	o.getUIDescription <- function()
	{
		return this.m.UIDescription;
	}

	o.getUIBackground <- function()
	{
		return this.m.UIBackground;
	}

	o.getUIBackgroundCenter <- function()
	{
		return this.m.UIBackgroundCenter;
	}

	o.getUIBackgroundLeft <- function()
	{
		return this.m.UIBackgroundLeft;
	}

	o.getUIBackgroundRight <- function()
	{
		return this.m.UIBackgroundRight;
	}

	o.getUIRamp <- function()
	{
		return this.m.UIRamp;
	}

	o.getUIRampPathway <- function()
	{
		return this.m.UIRampPathway;
	}

	o.getUIMood <- function()
	{
		return this.m.UIMood;
	}

	o.getUIForeground <- function()
	{
		return this.m.UIForeground;
	}

	o.getLighting <- function()
	{
		return this.m.Lighting;
	}

	local getUIInformation = o.getUIInformation;
	o.getUIInformation = function ()
	{
		this.m.UIDescription = this.getUIDescription();
		this.m.UIBackground = this.getUIBackground();
		this.m.UIBackgroundCenter = this.getUIBackgroundCenter();
		this.m.UIBackgroundLeft = this.getUIBackgroundLeft();
		this.m.UIBackgroundRight = this.getUIBackgroundRight();
		this.m.UIRamp = this.getUIRamp();
		this.m.UIRampPathway = this.getUIRampPathway();
		this.m.UIMood = this.getUIMood();
		this.m.UIForeground = this.getUIForeground();

		local result = getUIInformation();

		foreach(contract in this.getContracts())
		{
			foreach (entry in result.Contracts)
			{
				if (entry.ID != contract.getID())
					continue;

				entry.CategoryIcon <- contract.getUICategoryIcon();
				entry.Alignment <- ::Legends.Mod.ModSettings.getSetting("ContractCategoryIconAlignment").getValue().tolower();
				break;
			}
		}

		for (local i = this.m.Buildings.len() - 1; i >= 0 ; --i)
		{
			if (i >= result.Slots.len() || this.m.Buildings[i] == null || this.m.Buildings[i].isHidden())
				continue;

			if (this.m.Buildings[i].m.IsClosedAtDay && ::World.getTime().IsDaytime)
				result.Slots[i] = null;
		}

		result.Encounters <- [];
		foreach(encounter in this.m.SettlementEncounters) {
			if (encounter != null && encounter.isVisible()) {
				result.Encounters.push({
					Icon = encounter.m.Icon,
					Type = encounter.getType(),
				});
			}
		}

		return result;
	}

	local getUIPreloadInformation = o.getUIPreloadInformation;
	o.getUIPreloadInformation = function()
	{
		this.m.UIDescription = this.getUIDescription();
		this.m.UIBackground = this.getUIBackground();
		this.m.UIBackgroundCenter = this.getUIBackgroundCenter();
		this.m.UIBackgroundLeft = this.getUIBackgroundLeft();
		this.m.UIBackgroundRight = this.getUIBackgroundRight();
		this.m.UIRamp = this.getUIRamp();
		this.m.UIRampPathway = this.getUIRampPathway();
		this.m.UIMood = this.getUIMood();
		this.m.UIForeground = this.getUIForeground();

		local result = getUIPreloadInformation();

		for (local i = this.m.Buildings.len() - 1; i >= 0 ; --i)
		{
			if (i >= result.Slots.len() || this.m.Buildings[i] == null || this.m.Buildings[i].isHidden())
				continue;

			if (this.m.Buildings[i].m.IsClosedAtDay && ::World.getTime().IsDaytime)
				result.Slots[i] = null;
		}

		return result;
	}

	o.getImportedGoodsInventory <- function()
	{
		return this.m.ImportedGoodsInventory;
	}

	local getBuyPriceMult = o.getBuyPriceMult;
	o.getBuyPriceMult = function() {
		local p = getBuyPriceMult();
		p *= ::Math.maxf(0.01, (this.m.Modifiers.BuyPriceMult - ::World.State.getPlayer().getHaggleMult()) / this.m.Modifiers.BuyPriceMult);
		return p;
	}

	local getSellPriceMult = o.getSellPriceMult;
	o.getSellPriceMult = function () {
		local p = getSellPriceMult();
		p *= (this.m.Modifiers.SellPriceMult + ::World.State.getPlayer().getHaggleMult()) / this.m.Modifiers.SellPriceMult;
		return p;
	}

	local create = o.create;
	o.create = function ()
	{
		create();
		this.m.ImportedGoodsInventory = this.new("scripts/items/stash_container");
		this.m.ImportedGoodsInventory.setID("imported_inventory");
		this.m.ImportedGoodsInventory.setResizable(true);
		this.m.IsShowingStrength = true;
		this.m.IsScalingDefenders = true;
	}

	local addSituation = o.addSituation;
	o.addSituation = function ( _s, _validForDays = 0 )
	{
		_s.m.IsSouthern = this.isSouthern();
		return addSituation( _s, _validForDays);
	}

	o.resolveSituationByInstance <- function ( _instanceID )
	{
		foreach( i, e in this.m.Situations )
		{
			if (e.getInstanceID() == _instanceID)
			{
				e.onResolved(this);
				this.m.Situations.remove(i);
				this.m.Modifiers.reset();

				foreach( s in this.m.Situations )
				{
					s.onUpdate(this.m.Modifiers);
				}

				return 0;
			}
		}

		return _instanceID;
	}

	local addBuilding = o.addBuilding;
	o.addBuilding = function ( _building, _slot = null )
	{
		addBuilding(_building, _slot);

		if (_building.getID() == "building.blackmarket")
		{
			++::Const.World.Buildings.Blackmarket;
		}
		else if (_building.getID() == "building.stables")
		{
			++::Const.World.Buildings.Stables;
		}
	}

	o.buildNewLocation <- function ()
	{
		return null;
	}

	// A helper function to filter out any existing attached locations from possible candidates in buildNewLocation()
	o.filterNewLocation <- function ( _items )
	{
		// ::MSU.Log.printData(_items.map(function(item){return item[1].Script;}));
		local ret = clone _items;
		local existingLocations = this.getAttachedLocations().map(function(location){ return location.ClassName; });
		local garbage = [];
		// Find any candidate locations in _items that have already been built
		for (local i=0; i < _items.len(); i++)
		{
			local arr = this.split(_items[i][1].Script, "/");
			local location = arr[arr.len() - 1];
			if (existingLocations.find(location) != null)
			{
				garbage.push(i);
			}
		}

		// Now remove any locations that have already been built from ret
		garbage.reverse();
		foreach ( index in garbage )
		{
			ret.remove(index);
		}

		// Just in case all candidate locations have already be built, then allow duplicates
		if ( ret == null || ret.len() < 1 )
		{
			ret = _items;
		}

		// ::MSU.Log.printData(ret.map(function(item){ return item[1].Script;}));
		return ret;
	}

	local buildAttachedLocation = o.buildAttachedLocation;
	o.buildAttachedLocation = function ( _num, _script, _terrain, _nearbyTerrain, _additionalDistance = 0, _mustBeNearRoad = false, _clearTile = true, _force = false )
	{
		local currentNum = this.m.AttachedLocations.len();

		if (_force) this.m.AttachedLocationsMax = currentNum + _num;
		else this.m.AttachedLocationsMax = this.getAttachedLocationsMax();

		buildAttachedLocation(_num, _script, _terrain, _nearbyTerrain, _additionalDistance, _mustBeNearRoad, _clearTile);

		if (_force) this.m.AttachedLocationsMax = this.getAttachedLocationsMax();

		return this.m.AttachedLocations.len() > currentNum ? this.m.AttachedLocations.top() : null;
	}

	o.getBuilding <- function ( _id )
	{
		foreach( b in this.m.Buildings )
		{
			if (b != null && b.getID() == _id)
			{
				return b;
			}
		}

		return null;
	}

	o.setTempBuildSettings <- function(_settings)
	{
		this.m.TempBuildSettings = _settings;
	}

	local build = o.build;
	o.build = function ( _settings = null )
	{
		this.setTempBuildSettings(_settings);
		build();
	}

	local updateRoster = o.updateRoster;
	o.updateRoster = function ( _force = false )
	{
		local originalRosterMin = ::World.Assets.m.RosterSizeAdditionalMin;
		local originalRosterMax = ::World.Assets.m.RosterSizeAdditionalMax;
		if (_force || this.m.LastRosterUpdate == 0 || ((::Time.getVirtualTimeF() - this.m.LastRosterUpdate) / ::World.getTime().SecondsPerDay) >= 2) {
			this.m.DraftList = this.getDraftList(); // apply the draftlist
			::World.getTemporaryRoster().clear(); // using this to store the stabled
			::World.Assets.getOrigin().setCurrentSettlement(this); // new thing added by Hanter, so i put it here
			local stable = ::World.getTemporaryRoster(), roster = ::World.getRoster(this.getID());
			foreach(bro in roster.getAll())
			{
				if (bro.isStabled()) {
					stable.add(bro); // store in temp, this is also a way to help them dodge the background purge in noble or militia origin
					roster.remove(bro); // temporarily remove them so they won't be considered in the original function
					continue;
				}

				bro.getFlags().set("Legend_onGenerateBroPass", true);
			}

			::World.Assets.m.RosterSizeAdditionalMin += ::World.Assets.m.ProfessionEffect.LegendBraggart;
			::World.Assets.m.RosterSizeAdditionalMax += 2 * ::World.Assets.m.ProfessionEffect.LegendBraggart;

			updateRoster(_force); // run the original function

			::World.Assets.m.RosterSizeAdditionalMin = originalRosterMin;
			::World.Assets.m.RosterSizeAdditionalMax = originalRosterMax;

			foreach (bro in roster.getAll())
			{
				if (bro.getFlags().get("Legend_onGenerateBroPass")) {
					bro.getFlags().remove("Legend_onGenerateBroPass"); // remove this flag, no need to serialize it afterward
					continue; // flag found so this isn't a newly generated brother
				}

				::World.Assets.getOrigin().onGenerateBro(bro); // call this new function added by Hanter
			}

			foreach (bro in stable.getAll())
			{
				roster.add(bro); // return the donkey
				stable.remove(bro);
			}

			::World.getTemporaryRoster().clear(); // clean up
		}

		this.updateStables(_force);
	}

	o.updateStables <- function ( _force = false )
	{
		if (!this.hasBuilding("building.stables"))
			return;

		local daysPassed = (::Time.getVirtualTimeF() - this.m.LastStablesUpdate) / ::World.getTime().SecondsPerDay;

		if (!_force && this.m.LastStablesUpdate != 0 && daysPassed < 2)
			return;

		if (this.m.StablesSeed != 0)
			::Math.seedRandom(this.m.StablesSeed);

		this.m.StablesSeed = ::Math.floor(::Time.getRealTime() + ::Math.rand());
		this.m.LastStablesUpdate = ::Time.getVirtualTimeF();
		local current = [], roster = ::World.getRoster(this.getID());
		local iterations = ::Math.max(1, daysPassed / 2), activeLocations = 0;

		foreach( loc in this.getAttachedLocations() )
		{
			if (loc.isActive())
				++activeLocations;
		}

		foreach (bro in roster.getAll())
		{
			if (bro.isStabled())
				current.push(bro);
		}

		local minRosterSizes = [0,1,3,5];
		local rosterMin = minRosterSizes[this.m.Size];
		local rosterMax = minRosterSizes[this.m.Size] + activeLocations;

		if (::World.FactionManager.getFaction(this.m.Factions[0]).getPlayerRelation() < 50) {
			rosterMin *= (::World.FactionManager.getFaction(this.m.Factions[0]).getPlayerRelation() / 50.0);
			rosterMax *= (::World.FactionManager.getFaction(this.m.Factions[0]).getPlayerRelation() / 50.0);
		}

		rosterMin *= this.m.Modifiers.StablesMult;
		rosterMax *= this.m.Modifiers.StablesMult;

		if (iterations < 5) {
			for( local i = 0; i < iterations; ++i )
			{
				for( local maxRecruits = ::Math.rand(::Math.max(0, rosterMax / 2 - 1), rosterMax - 1); current.len() > maxRecruits;  )
				{
					local n = ::Math.rand(0, current.len() - 1);
					roster.remove(current.remove(n));
				}
			}
		}
		else {
			foreach( bro in current )
			{
				roster.remove(bro);
			}

			current.clear();
		}

		local maxRecruits = ::Math.rand(rosterMin, rosterMax);
		local draftList = [::Legends.Background.LegendDonkey]; //getStablesList();

		/* stable list currently only contains donkey so there is no need to update in other places
		foreach( loc in getAttachedLocations() )
		{
			loc.onUpdateStablesList(draftList);
		}

		foreach( b in m.Buildings )
		{
			if (b != null)
				b.onUpdateStablesList(draftList);
		}

		foreach( s in getSituations() )
		{
			s.onUpdateStablesList(draftList);
		}

		::World.Assets.getOrigin().onUpdateStablesList(draftList);
		*/

		while (maxRecruits > current.len())
		{
			local bro = roster.create("scripts/entity/tactical/player");
			bro.setStartValuesEx(draftList);
			current.push(bro);
		}
	}

	local updateImportedProduce = o.updateImportedProduce;
	o.updateImportedProduce = function ()
	{
		if (this.m.ProduceImported.len() == 0 && this.m.ImportedGoodsInventory.getItems().len() == 0)
			return;

		local marketplace = this.getBuilding("building.marketplace");

		if (marketplace != null) {
			foreach( p in this.m.ImportedGoodsInventory.getItems() )
				marketplace.getStash().add(p);

			this.m.ImportedGoodsInventory.clear();
		}

		updateImportedProduce();
	}

	local setActive = o.setActive;
	o.setActive = function ( _a, _burn = true )
	{
		if (_a == this.m.IsActive)
			return;

		this.m.Sprite = this.getSpriteName();
		this.m.HousesType = this.getHousesType();
		setActive(_a, _burn = true);
	}

	local destroy = o.destroy;
	o.destroy = function()
	{
		this.m.Sprite = this.getSpriteName();
		destroy();
	}

	local onUpdate = o.onUpdate;
	o.onUpdate = function()
	{
		this.m.HousesType = this.getHousesType();
		onUpdate();
	}

	local onInit = o.onInit;
	o.onInit = function ()
	{
		this.m.HousesMax = this.getHousesMax();
		this.m.HousesType = this.getHousesType();
		this.m.Sprite = this.getSpriteName();
		onInit();
		this.updateSurroundingTileData();
	}

	o.onLeave <- function ()
	{
		foreach (item in ::World.Assets.getStash().getItems()) {
			if (item == null)
				continue;
			if (item.isBought() && !item.isSold()) {
				if (item.isItemType(::Const.Items.ItemType.TradeGood)) {
					::World.Statistics.getFlags().increment("TradeGoodsBought");
					this.setResources(this.getResources() + item.getResourceValue());
				}
			}
			item.setBought(false);
			item.setTransactionPrice(null);
		}

		foreach (bro in ::World.getPlayerRoster().getAll())
			foreach (item in bro.getItems().getAllItems())
				if (item.isBought()) {
					item.setBought(false);
					item.setTransactionPrice(null);
				}

		foreach (building in this.getBuildings())
		{
			local stash = building.getStash();
			if (stash != null)
			{
				foreach (item in stash.getItems())
				{
					if (item == null) continue;
					if (item.isSold() && !item.isBought())
					{
						if (item.isItemType(::Const.Items.ItemType.TradeGood) && !item.m.WasSoldAlready) {
							::World.Statistics.getFlags().increment("TradeGoodsSold");
							::World.Assets.addBusinessReputation(::World.Assets.m.ProfessionEffect.LegendTradesman * item.getValue() * 0.01);
							this.setResources(this.getResources() + item.getResourceValue());
							item.m.WasSoldAlready = true;
						}
					}
					item.setSold(false);
					item.setTransactionPrice(null);
				}
			}
		}

		if (::World.Statistics.getFlags().has("TradeGoodsSold") && ::World.Statistics.getFlags().get("TradeGoodsSold") >= 10)
		{
			this.updateAchievement("Trader", 1, 1);
		}

		if (::World.Statistics.getFlags().has("TradeGoodsSold") && ::World.Statistics.getFlags().get("TradeGoodsSold") >= 50)
		{
			this.updateAchievement("MasterTrader", 1, 1);
		}
	}

	o.isBuilding <- function ()
	{
		foreach( s in this.getSituations() )
		{
			if(::Legends.S.oneOf(s.getID(),
				"situation.rebuilding_effort",
				"situation.legend_degrading_effort",
				"situation.legend_upgrading_effort",
				"situation.legend_upgrading_locations_effort"
			)) return true;
		}

		return false;
	}

	o.getBuildings <- function ()
	{
		local ret = [];
		foreach (b in this.m.Buildings) {
			if (b != null)
				ret.push(b);
		}
		return ret;
	}

	o.getBaseResourceLevel <- function ()
	{
		local minResources = 50 + this.getSize() * 50;
		if (this.isMilitary())
			minResources = minResources + 50;
		if (this.isSouthern())
			minResources = minResources + 100;
		return minResources;
	}

	o.canUpgrade <- function ()
	{
		if (this.m.Size >= 3)
			return false;

		if (this.isUpgrading())
			return false;

		foreach( a in this.getAttachedLocations() )
		{
			if (a.isBuilding())
				return false;
		}

		return this.getResources() >= this.getBaseResourceLevel();
	}

	o.canBuildLocation <- function ()
	{
		if (this.isUpgrading())
			return false;

		if (this.m.AttachedLocations.len() >= this.getAttachedLocationsMax())
			return false;

		foreach( a in this.getAttachedLocations() )
		{
			if (a.isBuilding())
				return false;
		}

		return this.getResources() >= this.getBaseResourceLevel();
	}

	o.canUpgradeLocations <- function ()
	{
		if (this.isUpgrading())
			return false;

		if (this.m.AttachedLocations.len() < this.getAttachedLocationsMax())
			return false;

		foreach( a in this.getAttachedLocations() )
		{
			if (a.isBuilding())
				return false;
		}

		return this.getResources() >= this.getBaseResourceLevel();
	}

	o.numShips <- function ()
	{
		local f = ::World.FactionManager.getFaction(this.m.Factions[0]);

		if (f == null)
			return 0;

		local num = 0;

		foreach( u in f.getUnits() )
		{
			if (u.m.Name == "Ship")
				num++;
		}

		return num;
	}

	o.getNewResources <- function ()
	{
		local resources = 0;

		foreach( loc in this.getAttachedLocations() )
		{
			resources += loc.getNewResources();
		}

		resources += this.m.HousesTiles.len() * 2;
		// this.logWarning("Adding a total of: " + resources + " : to a town that has " + this.m.HousesTiles.len() + " total tiles.")
		::Legends.Mod.Debug.printLog(format("%s adding %s resources",::Const.LegendMod.Debug.Utils.settlementSummaryStr(this, true, true),resources.tostring()), ::Const.LegendMod.Debug.Flags.WorldEconomy);
		return resources;
	}

	o.addNewResources <- function()
	{
		if (!this.m.IsActive)
			return;

		this.addWorldEconomyResources(this.getNewResources());
	}

	o.getCaravanReceivedHistory <- function ()
	{
		return this.m.CaravanReceivedHistory;
	}

	o.getCaravanSentHistory <- function ()
	{
		return this.m.CaravanSentHistory;
	}

	o.getCaravanReceivedCount <- function ()
	{
		local sums = this.m.CaravanReceivedHistory.map(function(arr){return arr.len();});
		return sums.reduce(function(prev, curr){return prev + curr;});
	}

	// Get the total number of caravans sent from this settlement over the past 7 days
	o.getCaravanSentCount <- function ()
	{
		local sums = this.m.CaravanSentHistory.map(function(arr){return arr.filter(function(index, data){return data.type == ::Const.World.Common.WorldEconomy.Trade.CaravanHistoryType.Initiated;}).len();});
		return sums.reduce(function(prev, curr){return prev + curr;});
	}

	// Get the total number of caravans sent from this settlement and successfully reached their destination over the past 7 days
	o.getCaravanCompletedCount <- function ()
	{
		local sums = this.m.CaravanSentHistory.map(function(arr){return arr.filter(function(index, data){return data.type == ::Const.World.Common.WorldEconomy.Trade.CaravanHistoryType.Completed;}).len();});
		return sums.reduce(function(prev, curr){return prev + curr;});
	}

	// Get the total number of caravans sent from this settlement and were destroyed along the way over the past 7 days
	o.getCaravanDestroyedCount <- function ()
	{
		local sums = this.m.CaravanSentHistory.map(function(arr){return arr.filter(function(index, data){return data.type == ::Const.World.Common.WorldEconomy.Trade.CaravanHistoryType.Destroyed;}).len();});
		return sums.reduce(function(prev, curr){return prev + curr;});
	}

	o.updateCaravanReceivedHistory <- function ( _data )
	{
		this.m.CaravanReceivedHistory[0].push(_data);
	}

	o.updateCaravanSentHistory <- function ( _data )
	{
		this.m.CaravanSentHistory[0].push( _data );
	}

	o.onNewDay <- function ()
	{
		this.refreshCaravanHistory();
	}

	o.refreshCaravanHistory <- function ()
	{
		this.updateRollingWindow(this.getCaravanReceivedHistory());
		this.updateRollingWindow(this.getCaravanSentHistory());
	}

	o.updateRollingWindow <- function ( _arr )
	{
		_arr.pop();
		_arr.insert(0,[]);
	}

	o.updateSurroundingTileData <- function ( _radius = null )
	{
		_radius = _radius == null ? this.m.SurroundingTileDataDefaultRadius : _radius;
		this.m.SurroundingTileData = ::Const.LegendMod.Hex.World.getTilesWithinRadiusOrganizedByRadiusAndType(this.getTile(), _radius);
	}

	o.getSurroundingTilesOfType <- function ( _types, _maxRadius, _minRadius = 0)
	{
		if (_maxRadius > this.m.SurroundingTileData.Data.len())
			this.updateSurroundingTileData(_maxRadius);

		return this.m.SurroundingTileData.getTilesOfTypesBetweenRadius(_types, _maxRadius, _minRadius);
	}

	o.getSurroundingTileTypeProportion <- function ( _types, _maxRadius, _minRadius = 0)
	{
		if (_maxRadius > this.m.SurroundingTileData.Data.len() )
			this.updateSurroundingTileData(_maxRadius);

		return this.m.SurroundingTileData.getProportionOfTypesBetweenRadius(_types, _maxRadius, _minRadius);
	}

	o.getSurroundingTileTypeCount <- function ( _types, _maxRadius, _minRadius = 0)
	{
		if (_maxRadius > this.m.SurroundingTileData.Data.len() )
			this.updateSurroundingTileData(_maxRadius);

		return this.m.SurroundingTileData.getCountOfTypesBetweenRadius(_types, _maxRadius, _minRadius);
	}

	o.updateSprites <- function( _burn = true )
	{
		if (this.m.IsActive)
		{
			this.getSprite("location_banner").Visible = true;
			this.getLabel("name").Visible = true;
			this.getSprite("body").setBrush(this.getSpriteName());
		}
		else
		{
			::World.getRoster(this.getID()).clear();
			this.getSprite("location_banner").Visible = false;
			this.getLabel("name").Visible = false;
			this.getSprite("body").setBrush(this.getSpriteName() + "_ruins");
			this.getSprite("lighting").Alpha = 0;

			if (_burn)
			{
				this.spawnFireAndSmoke();
			}

			foreach( h in this.m.HousesTiles )
			{
				local tile = ::World.getTileSquare(h.X, h.Y);
				tile.clear(::Const.World.DetailType.Houses | ::Const.World.DetailType.Lighting);
				local d = tile.spawnDetail("world_houses_0" + this.m.HousesType + "_0" + h.V + "_ruins", ::Const.World.ZLevel.Object - 3, ::Const.World.DetailType.Houses);
				d.Scale = 0.85;
				this.spawnFireAndSmoke(tile.Pos);
			}

			foreach( loc in this.m.AttachedLocations )
			{
				if (loc.isActive())
				{
					loc.setActive(false);
				}

				loc.setSettlement(null);
			}
		}
	}

	o.onEncounterClicked <- function(_i, _townScreen){
		local selectedEncounter = this.m.SettlementEncounters.filter(@(_, _enc) _enc.isVisible())[_i];
		::World.Encounters.fireEncounter(selectedEncounter);
    	this.m.SettlementEncounters.remove(this.m.SettlementEncounters.find(selectedEncounter));
	}

	/**
	 * On settlement enter, check if it should show event.
	 */
	local onEnter = o.onEnter;
	o.onEnter = function () {
		local ret = onEnter();
		this.updateEncounters();
		if (this.hasBuilding("building.arena")) {
			this.getBuilding("building.arena").refreshTooltip();
		}
		return ret;
	}

	/**
	 * Updates encounters in the town.
	 */
	o.updateEncounters <- function() {
		local self = this;
		local time = ::Time.getVirtualTimeF();
		if (time >= this.m.SettlementEncountersCooldownUntil) {
			this.m.SettlementEncounters = ::World.Encounters.m.SettlementEncounters.filter(@(_, _encounter) (_encounter.isValid(self) && _encounter.isVisible() && _encounter.checkAvailability(true)));
			this.m.SettlementEncountersCooldownUntil = time + (::Legends.Encounters.SettlementCooldown * ::World.getTime().SecondsPerDay);
		} else {
			this.m.SettlementEncounters = this.m.SettlementEncounters.filter(@(_, _encounter) _encounter.isValid(self) && _encounter.isVisible());
		}
		// below can be removed if above turns out to work fine
		/*if (this.m.SettlementEncountersCooldownUntil > ::Time.getVirtualTimeF()) {
			local notValid = [];
			foreach (e in this.m.SettlementEncounters) {
				if (!e.isValid(this))
					notValid.push(e);
			}
			foreach (e in notValid) {
//				::logInfo("encounter became non valid " + e.getType());
				::MSU.Array.removeByValue(this.m.SettlementEncounters, e);
			}
			return;
		}

		local list = [];
		foreach (e in ::World.Encounters.m.SettlementEncounters) {
			if (e.isValid(this) && e.isVisible() && e.checkAvailability()) {
				list.push(e);
			}
		}

		local count = ::Math.rand(::Legends.Encounters.SettlementMin, ::Legends.Encounters.SettlementMax);
		while(list.len() > count) {
			local r = ::Math.rand(0, list.len() - 1);
			list.remove(r);
		}
		this.m.SettlementEncounters.clear();
		foreach (e in list) {
			this.m.SettlementEncounters.push(e);
		}
		this.m.SettlementEncountersCooldownUntil = ::Time.getVirtualTimeF() + (::Legends.Encounters.SettlementCooldown * ::World.getTime().SecondsPerDay);*/
	}

	local onSerialize = o.onSerialize;
	o.onSerialize = function ( _out )
	{
		onSerialize(_out);
		_out.writeU8(this.m.Size);
		_out.writeBool(this.m.IsUpgrading);
		_out.writeF32(this.m.LastStablesUpdate);
		_out.writeI32(this.m.StablesSeed);
		this.m.ImportedGoodsInventory.onSerialize(_out);
		::MSU.Serialization.serialize(this.m.CaravanReceivedHistory, _out);
		::MSU.Serialization.serialize(this.m.CaravanSentHistory, _out);

		_out.writeF32(this.m.SettlementEncountersCooldownUntil);
		foreach(e in this.m.SettlementEncounters) {
			if (e.isValid(this)) {
				_out.writeBool(true);
				_out.writeString(e.getType());
			}
		}
		_out.writeBool(false);
	}

	local onDeserialize = o.onDeserialize;
	o.onDeserialize = function ( _in )
	{
		onDeserialize(_in);
		this.m.Size = _in.readU8();
		this.m.IsUpgrading = _in.readBool();
		this.m.LastStablesUpdate = _in.readF32();
		this.m.StablesSeed = _in.readI32();

		this.m.ImportedGoodsInventory.onDeserialize(_in);
		this.m.CaravanReceivedHistory = ::MSU.Serialization.deserialize(_in);
		this.m.CaravanSentHistory = ::MSU.Serialization.deserialize(_in);

		this.m.SettlementEncountersCooldownUntil = _in.readF32();
		while(_in.readBool()) {
			local e = ::World.Encounters.getEncounter(_in.readString());
			if(e != null) {
				this.m.SettlementEncounters.push(e);
			}
		}
		this.updateSprites();
	}
});
