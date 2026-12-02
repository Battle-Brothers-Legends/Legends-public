::Const.World.Common.getMinibossChances <- function (_template, _minibossify) {
	local minibossChanceMap = {};
	foreach (troop in _template.Troops) {
		if (troop.Type.ID in minibossChanceMap)
			continue;

		local chance = _minibossify;
		chance += ::World.getTime().Days > 100 ? 0 : -1;
		chance += ::Legends.FavoriteEnemy.getFavEnemyBossChance(troop.Type.ID);
		chance += ::World.Assets.m.ChampionChanceAdditional; // used in party scenario
		chance += ::World.Assets.m.ProfessionEffect.LegendBountyHunter;
		minibossChanceMap[troop.Type.ID] <- chance;
	}
	return minibossChanceMap;
}

::Const.World.Common.assignTroops = function( _party, _partyList, _resources, _minibossify = 0, _weightMode = 1 )
{
	local p;
	//New Legends Dynamic Spawn lists
	if (typeof(_partyList) == "table")
	{
		p = ::Const.World.Common.buildDynamicTroopList(_partyList, _resources);
	}
	//Vanilla partlyList spawnlists
	else
	{

		if (_partyList[_partyList.len() - 1].Cost < _resources * 0.7)
		{
			_resources = _partyList[_partyList.len() - 1].Cost;
		}

		local total_weight = 0;
		local best;
		local bestCost = _weightMode == this.WeightMode.Strongest ? -9000.0 : 9000;
		local potential = [];


		foreach( party in _partyList )
		{
			if (party.Cost < _resources * 0.7)
			{
				continue;
			}

			if (party.Cost > _resources)
			{
				break;
			}

			if (_weightMode == this.WeightMode.Weighted || _weightMode == this.WeightMode.Random)
			{
				potential.push(party);
				total_weight = total_weight + party.Cost;
			}
			else if (_weightMode == this.WeightMode.Strongest)
			{
				if (party.Cost > bestCost)
				{
					best = party;
					bestCost = party.Cost;
				}
			}
			else if (_weightMode == this.WeightMode.Weakest)
			{
				if (party.Cost < bestCost)
				{
					best = party;
					bestCost = party.Cost;
				}
			}
		}

		if (potential.len() == 0 && best == null)
		{
			bestCost = 9000;
			foreach( party in _partyList )
			{
				best = party;
				if (::Math.abs(_resources - party.Cost) > bestCost)
				{
					break;
				}
				bestCost = ::Math.abs(_resources - party.Cost);
			}
			p = best;
		}
		else if (_weightMode == this.WeightMode.Random)
		{
			p = potential[::Math.rand(0, potential.len() - 1)];
		}
		else if (_weightMode == this.WeightMode.Strongest || _weightMode == this.WeightMode.Weakest)
		{
			p = best;
		}
		else if (_weightMode == this.WeightMode.Weighted)
		{
			p = best;
			local pick = ::Math.rand(1, total_weight);
			foreach( party in potential )
			{
				p = party;
				if (pick <= party.Cost)
				{
					break;
				}

				pick = pick - party.Cost;
			}
		}
	}

	_party.setMovementSpeed(p.MovementSpeedMult * ::Const.World.MovementSettings.Speed);
	_party.setVisibilityMult(p.VisibilityMult);
	_party.setVisionRadius(::Const.World.Settings.Vision * p.VisionMult);
	_party.getSprite("body").setBrush(p.Body);

	local minibossChanceMap = this.getMinibossChances(p, _minibossify);
	foreach( t in p.Troops ) {
		for( local i = 0; i != t.Num; i = ++i ) {
			::Const.World.Common.addTroop(_party, t, false, minibossChanceMap[t.Type.ID]);
		}
	}
	_party.updateStrength();
	return p;
}

::Const.World.Common.addTroop = function ( _party, _troop, _updateStrength = true, _minibossify = 0 )
{
	local troop = clone _troop.Type;
	troop.Party <- this.WeakTableRef(_party);
	troop.Faction <- _party.getFaction();
	troop.Name <- "";
	if (("Credits" in _troop))
		troop.Credits <- _troop.Credits;

	if (troop.Variant > 0)
	{
		local upperBound = ("DieRoll" in troop) ? troop.DieRoll : 100;
		if (!::Const.DLC.Wildmen || ::Math.rand(1, upperBound) > troop.Variant + _minibossify)
		{
			troop.Variant = 0;
		}
		else
		{
			troop.Strength = ::Math.round(troop.Strength * 1.35);
			troop.Variant = ::Math.rand(1, 255);

			if ("NameList" in _troop.Type)
			{
				troop.Name = this.generateName(_troop.Type.NameList) + ((_troop.Type.TitleList != null) ? " " + _troop.Type.TitleList[::Math.rand(0, _troop.Type.TitleList.len() - 1)] : "");
			}
		}
	}

	_party.getTroops().push(troop);

	if (_updateStrength)
	{
		_party.updateStrength();
	}

	return troop;
}

::Const.World.Common.serializeTroop <- function (_out, _troop) {
	_out.writeU16(_troop.ID);
	_out.writeU8(_troop.Variant);
	_out.writeF32(_troop.Strength);
	_out.writeI8(_troop.Row);
	_out.writeString(_troop.Name);
	if ("Outfits" in _troop) {
		_out.writeBool(true);
		_out.writeU8(_troop.Outfits.len());
		foreach (o in _troop.Outfits) {
			_out.writeU8(o.len());
			_out.writeU8(o[0]);
			_out.writeString(o[1]);
			if (o.len() == 3)
				_out.writeString(o[2]);
		}
	} else {
		_out.writeBool(false);
	}
	_out.writeI32(this.IO.scriptHashByFilename(_troop.Script));
	_out.writeI16(("Credits" in _troop) ? _troop.Credits : 0);
	_out.writeI8(("DieRoll" in _troop) ? _troop.DieRoll : 100);
}

::Const.World.Common.deserializeTroop <- function (_in) {
	local troop = clone ::Const.World.Spawn.Unit;
	troop.ID = _in.readU16();
	troop.Variant = _in.readU8();
	troop.Strength = _in.readF32();
	troop.Row = _in.readI8();
	troop.Name = _in.readString();

	if (_in.readBool())
	{
		local outfits = [];
		local outfitLength = _in.readU8();
		for (local i = 0; i < outfitLength; i++) {
			if (_in.readU8() == 2) {
				outfits.push( [_in.readU8(), _in.readString()] );
			} else {
				outfits.push( [_in.readU8(), _in.readString(), _in.readString()] );
			}
		}
		troop.Outfits <- clone outfits;
	}

	local hash = _in.readI32();
	if (hash != 0)
		troop.Script = this.IO.scriptFilenameByHash(hash);
	troop.Credits <- _in.readI16();
	troop.DieRoll <- _in.readI8();
	return troop;
}

::Const.World.Common.addUnitsToCombat = function( _into, _partyList, _resources, _faction, _minibossify = 0 )
{
	local p;

	if (typeof(_partyList) == "table")
	{
		p = ::Const.World.Common.buildDynamicTroopList(_partyList, _resources);
	}
	else
	{
		local total_weight = 0;
		local potential = [];

		foreach( party in _partyList )
		{
			if (party.Cost < _resources * 0.7)
			{
				continue;
			}

			if (party.Cost > _resources)
			{
				break;
			}

			potential.push(party);
			total_weight = total_weight + party.Cost;
		}

		if (potential.len() == 0)
		{
			local best;
			local bestCost = 9000;

			foreach( party in _partyList )
			{
				if (::Math.abs(_resources - party.Cost) <= bestCost)
				{
					best = party;
					bestCost = ::Math.abs(_resources - party.Cost);
				}
			}

			p = best;
		}
		else
		{
			local pick = ::Math.rand(1, total_weight);

			foreach( party in potential )
			{
				if (pick <= party.Cost)
				{
					p = party;
					break;
				}

				pick = pick - party.Cost;
			}
		}
	}

	local minibossChanceMap = this.getMinibossChances(p, _minibossify);
	foreach( t in p.Troops )
	{
		for( local i = 0; i != t.Num; i = ++i )
		{
			local unit = clone t.Type;
			unit.Faction <- _faction;
			unit.Name <- "";

			if (unit.Variant > 0)
			{
				local upperBound = ("DieRoll" in unit) ? unit.DieRoll : 100;
				if (::Math.rand(1, upperBound) > unit.Variant + minibossChanceMap[t.Type.ID])
				{
					unit.Variant = 0;
				}
				else
				{
					unit.Strength = ::Math.round(unit.Strength * 1.35);
					unit.Variant = ::Math.rand(1, 255);

					if ("NameList" in unit)
					{
						unit.Name = this.generateName(unit.NameList) + (unit.TitleList != null ? " " + unit.TitleList[::Math.rand(0, unit.TitleList.len() - 1)] : "");
					}
				}
			}

			_into.push(unit);
		}
	}
}

::Const.World.Common.dynamicSelectTroop <- function (_list, _resources, _scale, _map, _credits)
{
	local startingCredits = _credits;
	local candidates = [];
	local T = [];
	local totalWeight = 0;
	//local dateToSkip = ::Legends.Difficulty.DayScaling[::World.Assets.getCombatDifficulty()];

	/*if (::Legends.Mod.ModSettings.getSetting("DynamicDayToSkip").getValue() < 150)
		dateToSkip = ::Legends.Mod.ModSettings.getSetting("DynamicDayToSkip").getValue();*/

	//Go through each Item in the spawn list (which are structures defining enemies)
	foreach (t in _list)
	{
		// foreach (k,v in t) {
		//  	this.logInfo("K " + k + ": " +v)
		// }
		//Don't pick if resources are greater than threshold
		if ("MaxR" in t && _resources > t.MaxR)
		{
			continue;
		}

		//Don't pick if resources are less than threshold AND we have not surpassed
		//the given days in game based on Difficulty
		if ("MinR" in t)
		{
			local minr = 0;
			if (typeof(t.MinR) == "function")
			{
				minr = t.MinR();
			}
			else
			{
				minr = t.MinR;
			}

			if (_resources < minr)
			{
				continue;
			}
		}

		local w = 0;
		if (typeof(t.Weight) == "function")
		{
			w = t.Weight(_scale);
		}
		else
		{
			w = t.Weight;
		}

		if (w == 0)
		{
			T.push(t);
			continue;
		}
		totalWeight += w;
		candidates.push(t);
	}

	local r = ::Math.rand(1, totalWeight);
	foreach (t in candidates)
	{
		local w = 0;
		if (typeof(t.Weight) == "function")
		{
			w = t.Weight(_scale);
		}
		else
		{
			w = t.Weight;
		}
		r = r - w;
		if (r > 0)
		{
			continue;
		}
		T.push(t);
		break;
	}

	foreach (troop in T)
	{
		if ("Type" in troop)
		{

			local key = troop.Type.Script;
			if (!(key in _map))
			{
				_map[key] <- {
					Type = troop.Type,
					Num = 0
				}
			}

			if ("Roll" in troop)
			{
				if (typeof(troop.Roll) == "function")
				{
					if (!troop.Roll(_map[key].Num))
					{
						continue;
					}
				}
				else
				{
					local chance = 1.0 / (1.0 + ::Math.pow(_map[key].Num, 0.5)) * 100;
					if (::Math.rand(1, 100) > chance)
					{
						continue;
					}
				}
			}

			_credits -= troop.Cost;
			_map[key].Num += 1;


			if ("MaxCount" in troop)
			{
				for (local i = 1; i < troop.MaxCount; i = ++i)
				{
					if (_credits < 0)
					{
						break;
					}

					local w = 100;
					if (typeof(troop.Weight) == "function")
					{
						w = troop.Weight(_scale);
					}
					else
					{
						w = troop.Weight;
					}

					if (::Math.rand(0, 100) < w)
					{
						_credits -= troop.Cost;
						local key = troop.Type.Script;
						if (!(key in _map))
						{
							_map[key] <- {
								Type = troop.Type,
								Num = 0
							}
						}
						_map[key].Num += 1;
					}
				}
			}

		}


		if ("Guards" in troop)
		{
			local maxCount = "MaxGuards" in troop ? troop.MaxGuards : 1;
			local minCount = "MinGuards" in troop ? troop.MinGuards : 1;
			for (local i = 0; i < maxCount; i = ++i)
			{
				local weight = 100;
				if ("MaxGuardsWeight" in troop)
				{
					weight = troop.MaxGuardsWeight;
				}
				local r = ::Math.rand(0, 100);
				if (weight < r && i >= minCount)
				{
					continue;
				}

				_credits = ::Const.World.Common.dynamicSelectTroop(troop.Guards, _resources, _scale, _map, _credits);

				if (_credits < 0)
				{
					break;
				}
			}
		}

		if (_credits < 0)
		{
			return _credits;
		}

		if (!("SortedTypes" in troop))
		{
			continue;
		}

		local points = troop.SortedTypes[0].Cost;
		if (troop.SortedTypes.len() > 1)
		{
			local meanScaled = troop.MinMean + _scale * (troop.MaxMean - troop.MinMean);
			points = ::Math.max(points, ::Const.LegendMod.BoxMuller.BoxMuller(meanScaled, troop.Deviation));
			//this.logInfo(cat + " Mean " + meanScaled + " : Deviation " + troops.Deviation + " : Points " + points)
		}

		//Always purchase the most expensive unit we can
		for (local i = troop.SortedTypes.len() - 1; i >= 0; i = --i)
		{
			if (troop.SortedTypes[i].Cost > points)
			{
				continue;
			}

			local index = ::Math.rand(0, troop.SortedTypes[i].Types.len() - 1);

			if ("MaxR" in troop.SortedTypes[i].Types[index] && _resources > troop.SortedTypes[i].Types[index].MaxR)
			{
				continue;
			}

			if ("MinR" in  troop.SortedTypes[i].Types[index])
			{
				local minr = 0;
				if (typeof(troop.SortedTypes[i].Types[index].MinR) == "function")
				{
					minr = troop.SortedTypes[i].Types[index].MinR();
				}
				else
				{
					minr = troop.SortedTypes[i].Types[index].MinR;
				}

				if (_resources < minr)
				{
					continue;
				}
			}

			local key = troop.SortedTypes[i].Types[index].Type.Script;
			if (!(key in _map))
			{
				_map[key] <- {
					Type = troop.SortedTypes[i].Types[index].Type,
					Num = 0
				}
			}

			if ("Roll" in troop)
			{
				if (typeof(troop.Roll) == "function")
				{
					if (!troop.Roll(_map[key].Num))
					{
						continue;
					}
				}
				else
				{
					local chance = 1.0 / (1.0 + ::Math.pow(_map[key].Num, 0.5)) * 100;
					if (::Math.rand(1, 100) > chance)
					{
						continue;
					}
				}
			} else if ("Roll" in troop.SortedTypes[i].Types[index]) {
				if (typeof(troop.SortedTypes[i].Types[index].Roll) == "function")
				{
					if (!troop.SortedTypes[i].Types[index].Roll(_map[key].Num))
					{
						continue;
					}
				}
				else
				{
					local chance = 1.0 / (1.0 + ::Math.pow(_map[key].Num, 0.5)) * 100;
					if (::Math.rand(1, 100) > chance)
					{
						continue;
					}
				}
			}



			_credits -= troop.SortedTypes[i].Types[index].Cost;
			_map[key].Num += 1;

			if ("Guards" in troop.SortedTypes[i].Types[index])
			{
				_credits = ::Const.World.Common.dynamicSelectTroop(troop.SortedTypes[i].Types[index].Guards, _resources, _scale, _map, _credits);
			}
			break;
		}
	}
//	if (startingCredits == _credits && T.len() > 0) {
//		throw "dynamicSelectTroop didn't change credits"
//	}
	return _credits;
}

::Const.World.Common.DynamicTroops <- {
	// Array with 'fixed' templates
	Templates = ["Fixed"],
	// Defines how much party has to spend on units
	getCredits = function(_template, _resources) {
		local credits = _resources;
		if ("MinR" in _template)
			credits = ::Math.max(_template.MinR, credits);
		return credits;
	},
	// Defines scaling of party composition
	getScale = function (_template, _resources) {
		return "MaxR" in _template ? (_resources * 1.0) / (_template.MaxR * 1.0) : 1.0;
	},
	// Defines how excess credits should be spent after fixed units are added
	selectDynamicTroops = function(_template, _resources, _scale, _troopMap, _credits, _limit) {
		local credits = _credits;
		if ("Troops" in _template && _template.Troops.len() > 0)
		{
			local tries = _limit;
			while (credits > 0 && tries > 0)
			{
				credits = ::Const.World.Common.dynamicSelectTroop(_template.Troops, _resources, _scale, _troopMap, credits);
				tries--;
			}
		}
		return credits;
	}
}

::Const.World.Common.buildDynamicTroopList <- function( _template, _resources)
{
//	::logInfo("*DynamicTroopList : template = " + _template.Name + " : resources = " + _resources);
	local credits = ::Const.World.Common.DynamicTroops.getCredits(_template, _resources);
	local scale = ::Const.World.Common.DynamicTroops.getScale(_template, _resources);
	local troopMap = {};
//	::logInfo("*DynamicTroopList : credits = " + credits + " : scale = " + scale);

	foreach(name in ::Const.World.Common.DynamicTroops.Templates) {
		if (name in _template) {
			credits = ::Const.World.Common.dynamicSelectTroop(_template[name], _resources, scale, troopMap, credits);
		}
	}

	local count = 0;
	foreach (_, v in troopMap)
		count += v.Num;
	local partySizeLimit = 200 - count;

	credits = ::Const.World.Common.DynamicTroops.selectDynamicTroops(_template, _resources, scale, troopMap, credits, partySizeLimit);
	credits = ::Math.max(0, credits);

	local T = [];
	foreach (_, v in troopMap) {
		v.Credits <- credits;
		T.push(v);
	}

//	::MSU.Log.printData(T, 100); // test

	return {
		MovementSpeedMult = _template.MovementSpeedMult,
		VisibilityMult = _template.VisibilityMult,
		VisionMult = _template.VisionMult,
		Body = _template.Body,
		Troops = T
	}
}

::Const.World.Common.getArenaBros <- function()
{
	return ::World.getPlayerRoster().getAll().filter(function (bro) {
		local item = bro.getItems().getItemAtSlot(::Const.ItemSlot.Accessory);
		return item != null && item.getID() == "accessory.legend_arena_collar";
	});
}

::Const.LegendMod.BoxMuller <- {
	UseLast = false,
	NextValue = 0.0,
	function generate()
	{
		if (this.UseLast)
		{
			this.UseLast = false;
			return this.NextValue;
		}
		local s = 0.0;
		local v1 = 0.0;
		local v2 = 0.0;
		while (s >= 1.0 || s == 0.0)
		{
			v1 = 2.0 * ::Math.rand(0, 1000) / 1000 - 1.0;
			v2 = 2.0 * ::Math.rand(0, 1000) / 1000 - 1.0;
			s = v1 * v1 + v2 * v2;
		}

		s = ::Math.pow(-2.0 * log(s) / s, 0.5);
		this.NextValue = v2 * s;
		this.UseLast = true;
		return v1 * s;
	}

	function BoxMuller( _mean, _deviation )
	{
		local g = this.generate();
		return _mean + g * _deviation;
	}

	function Next( _min, _max )
	{
		local deviations = 3.5;
		local r = _max + 1; //so we iterate at least once
		while (r > _max || r < _min)
		{
			r = this.BoxMuller(_min + (_max - _min) / 2.0, (_max - _min) / 2.0 / deviations);
		}
		return r;
	}
}

::Const.World.Common.addHostileUnitsToCombat <- function ( _into, _partyList, _resources, _faction, _minibossify = 0)
{
	local fact = _faction;
	if (::World.FactionManager.isAlliedWithPlayer(_faction)) {
		fact = ::World.FactionManager.getFactionOfType(::Const.FactionType.DummyFaction).getID();
	}
	::Const.World.Common.addUnitsToCombat(_into, _partyList, _resources, fact, _minibossify);
}

//Perks array is [weight, perk name, cost]
//Returns array of perks
//You could modify this too by changing the perk name to be an array of perks (which is what trees are), and add that for a cost instead + iterate thru that tree
//This has no "smart" selecting meaning you could theoretically get wildly random perks, but because I'm using this currently for themed units it's not an issue in that scenario
//THIS CANNOT AND WILL NOT CHECK IF THE PERK ALREADY EXISTS ON THE ENTITY YOU SHOULD PROBABLY NOT THROW IN RANDOMIZED PERKS THAT THE UNIT ALREADY HAS BE ETHICAL PLEASE
::Const.World.Common.pickPerks <- function (_perks, _power) {
	if (_perks.len() == 0) {
		return [];
	}
	if (_power == 0) {
		return [];
	}

	local candidates = _perks.filter(@(idx, t) t[0] != 0 && t[2] <= _power);
	local totalWeight = candidates.map(@(t) t[0]).reduce(@(p, c) p + c);

	local ret = [];
	while (_power > 0 && candidates.len() > 0) {
		local r = ::Math.rand(0, totalWeight);
		local selected = candidates.filter(@(idx, t)(r -= t[0]) <= 0);
		if (!selected.len()) {
			break;
		}
		local t = selected[0];

		if (typeof t[1] == "integer") {
			ret.push(t[1]);
		} else if (typeof t[1] == "array") {
			ret.extend(t[1]);
		} else {
			::logWarning("Attempted to select perks from something that isn't a number or an array: typeof=" + typeof t[1] + " value=" + t[1]);
		}

		totalWeight -= t[0];
		_power -= t[2];
		candidates = candidates.filter(@(idx, t) t[2] <= _power);
	}
	return ret;
}

//testing for perk selector
// local testArray = [
// 	// [1, "perk_nimble", 2],
// 	[1, "perk_relentless", 1],
// 	[1, "perk_brawny", 1],
// 	[1, "perk_steel_brow", 3],
// 	// [1, "perk_battle_forged", 2],
// 	[1, "perk_lookout", 1],
// 	[1, ["perk_battle_forged", "perk_nimble"], 3]
// ]

// local perksPicked = ::Const.World.Common.pickPerks(testArray, 5)
// foreach(p in perksPicked)
// {
// 	this.logInfo("Selected the perk: " + p.getID())
// }
// this.logInfo("----------------------")
// local perksPicked = ::Const.World.Common.pickPerks(testArray, 20)
// foreach(p in perksPicked)
// {
// 	this.logInfo("Selected the perk: " + p.getID())
// }
// this.logInfo("----------------------")
// local perksPicked = ::Const.World.Common.pickPerks(testArray, 0)
// foreach(p in perksPicked)
// {
// 	this.logInfo("Selected the perk: " + p.getID())
// }


// TESTING
// foreach(k,v in ::Const.World.Spawn)
// {
// 	if (k == "Troops" || k == "Unit" || k == "TroopsMap")
// 	{
// 		continue;
// 	}

// 	if (typeof(v) != "table")
// 	{
// 		continue
// 	}

// 	if (!("MaxR" in v))
// 	{
// 		continue;
// 	}

// 	local P = [0.15, 0.25, 0.50, 0.75, 1];

// 	this.logInfo("****** " + k + " ******")
// 	foreach (p in P)
// 	{
// 		this.logInfo(" >>> Percent:  " + p + " <<<")
// 		for (local i = 0; i < 3; i = ++i)
// 		{
// 			this.logInfo(" RUN  " + i)
// 			local res = ::Const.World.Common.buildDynamicTroopList(v, p * v.MaxR)
// 			foreach (t in res.Troops)
// 			{
// 				this.logInfo(t.Type.Script + " : " + t.Num)
// 			}
// 		}

// 	}
// }

// local weight = [30, 100, 160, 200];
// local pList = [

// 	::Const.World.Spawn.Peasants

// ];
// foreach ( p in pList )
// {
// 	foreach ( w in weight )
// 	{
// 		for (local i = 0; i < 25; i = ++i)
// 		{

// 			this.logWarning(" RUNNING ON TROOP: " + p);
// 			this.logInfo(" RUN: " + i + ", OF WEIGHT: " + w);

// 			local res = ::Const.World.Common.buildDynamicTroopList(p, w);
// 			foreach (t in res.Troops)
// 				this.logInfo(t.Type.Script + " : " + t.Num);

// 		}
// 	}
// }
