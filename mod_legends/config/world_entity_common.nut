::Const.World.Common.getMinibossChances <- function(_template, _minibossify) {
	local minibossChanceMap = {};
	foreach (troop in _template.Troops) {
		if (troop.Type.ID in minibossChanceMap) continue;

		local chance = _minibossify;
		chance += ::World.getTime().Days > 100 ? 0 : -1;
		chance += ::Legends.FavoriteEnemy.getFavEnemyBossChance(troop.Type.ID);
		chance += ::World.Assets.m.ChampionChanceAdditional; // used in party scenario
		chance += ::World.Assets.m.ProfessionEffect.LegendBountyHunter;
		minibossChanceMap[troop.Type.ID] <- chance;
	}
	return minibossChanceMap;
};

local vanillaAssignTroops = ::Const.World.Common.assignTroops;
::Const.World.Common.assignTroops = function(_party, _partyList, _resources, _minibossify = 0, _weightMode = 1) {
	if (typeof(_partyList) == "table") {
		//New Legends Dynamic Spawn lists
		local p = ::Legends.DynamicTroops.buildDynamicTroopList(_partyList, _resources);

		_party.setMovementSpeed(p.MovementSpeedMult * ::Const.World.MovementSettings.Speed);
		_party.setVisibilityMult(p.VisibilityMult);
		_party.setVisionRadius(::Const.World.Settings.Vision * p.VisionMult);
		_party.getSprite("body").setBrush(p.Body);

		local minibossChanceMap = this.getMinibossChances(p, _minibossify);
		foreach (t in p.Troops) {
			for (local i = 0; i != t.Num; i++) {
				::Const.World.Common.addTroop(_party, t, false, minibossChanceMap[t.Type.ID]);
			}
		}
		_party.updateStrength();
		return p;
	}
	return vanillaAssignTroops(_party, _partyList, _resources, _minibossify, _weightMode);
};

local vanillaAddUnitsToCombat = ::Const.World.Common.addUnitsToCombat;
::Const.World.Common.addUnitsToCombat = function(_into, _partyList, _resources, _faction, _minibossify = 0) {
	if (typeof(_partyList) == "table") {
		local p = ::Legends.DynamicTroops.buildDynamicTroopList(_partyList, _resources);
		local minibossChanceMap = this.getMinibossChances(p, _minibossify);
		foreach (t in p.Troops) {
			for (local i = 0; i != t.Num; i++) {
				local unit = clone t.Type;
				unit.Faction <- _faction;
				unit.Name <- "";

				if (unit.Variant > 0) {
					local upperBound = ("DieRoll" in unit) ? unit.DieRoll : 100;
					if (::Math.rand(1, upperBound) > unit.Variant + minibossChanceMap[t.Type.ID]) {
						unit.Variant = 0;
					} else {
						unit.Strength = ::Math.round(unit.Strength * 1.35);
						unit.Variant = ::Math.rand(1, 255);

						if ("NameList" in unit) {
							unit.Name = this.generateName(unit.NameList) + (unit.TitleList != null ? " " + unit.TitleList[::Math.rand(0, unit.TitleList.len() - 1)] : "");
						}
					}
				}
				_into.push(unit);
			}
		}
	} else {
		vanillaAddUnitsToCombat(_into, _partyList, _resources, _faction, _minibossify);
	}
};

::Const.World.Common.addTroop = function(_party, _troop, _updateStrength = true, _minibossify = 0) {
	local troop = clone _troop.Type;
	troop.Party <- this.WeakTableRef(_party);
	troop.Faction <- _party.getFaction();
	troop.Name <- "";
	if (("Credits" in _troop))
		troop.Credits <- _troop.Credits;

	if (troop.Variant > 0) {
		local upperBound = ("DieRoll" in troop) ? troop.DieRoll : 100;
		if (!::Const.DLC.Wildmen || ::Math.rand(1, upperBound) > troop.Variant + _minibossify) {
			troop.Variant = 0;
		} else {
			troop.Strength = ::Math.round(troop.Strength * 1.35);
			troop.Variant = ::Math.rand(1, 255);

			if ("NameList" in _troop.Type) {
				troop.Name = this.generateName(_troop.Type.NameList) + ((_troop.Type.TitleList != null) ? " " + _troop.Type.TitleList[::Math.rand(0, _troop.Type.TitleList.len() - 1)] : "");
			}
		}
	}

	_party.getTroops().push(troop);

	if (_updateStrength) {
		_party.updateStrength();
	}

	return troop;
};


/*
* Types used in spawnlists
*
* <Template> is any template field defined in ::Legends.DynamicTroops.FixedTemplates, or by composition if handler allows
*
* @class TroopFixed
* @field Type  ref to troop definition
* @field Cost  int
* @field MinR  Optional<int>
* @field MaxR  Optional<int>
* @field MinCount  Optional<int>
* @field MaxCount  Optional<int>
* @field Weight  Optional<int>
* @field Roll  Optional<bool>
* @field <Template> Optional<Template>
*
*
* @class TroopTypeDynamic
* @field Type  ref to troop definition
* @field Cost  int
* @field MinR  Optional<int>
* @field MaxR  Optional<int>
* @field <Template> Optional<Template>
*
*
* @class TroopDynamic
* @field Types list<TroopTypeDynamic>
* @field Weight int
* @field MinR  Optional<int>
* @field MaxR  Optional<int>
*/
::Legends.DynamicTroops <- {
	serializeTroop = function(_out, _troop) {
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
				if (o.len() == 3) _out.writeString(o[2]);
			}
		} else {
			_out.writeBool(false);
		}
		_out.writeI32(this.IO.scriptHashByFilename(_troop.Script));
		_out.writeI16(("Credits" in _troop) ? _troop.Credits : 0);
		_out.writeI8(("DieRoll" in _troop) ? _troop.DieRoll : 100);
	},
	deserializeTroop = function(_in) {
		local troop = clone ::Const.World.Spawn.Unit;
		troop.ID = _in.readU16();
		troop.Variant = _in.readU8();
		troop.Strength = _in.readF32();
		troop.Row = _in.readI8();
		troop.Name = _in.readString();

		if (_in.readBool()) {
			local outfits = [];
			local outfitLength = _in.readU8();
			for (local i = 0; i < outfitLength; i++) {
				if (_in.readU8() == 2) {
					outfits.push([_in.readU8(), _in.readString()]);
				} else {
					outfits.push([_in.readU8(), _in.readString(), _in.readString()]);
				}
			}
			troop.Outfits <- clone outfits;
		}

		local hash = _in.readI32();
		if (hash != 0) troop.Script = this.IO.scriptFilenameByHash(hash);
		troop.Credits <- _in.readI16();
		troop.DieRoll <- _in.readI8();
		return troop;
	},
	// Defines how much party has to spend on units
	getCredits = function(_template, _resources) {
		local credits = _resources;
		if ("MinR" in _template) {
			credits = ::Math.max(_template.MinR, credits);
		}
		return credits;
	},
	// Defines scaling of party composition
	getScale = function(_template, _resources) {
		if ("MaxR" in _template) {
			return _resources.tofloat() / _template.MaxR.tofloat();
		}
		return 1.0;
	},
	// Defines how excess credits should be spent after fixed units are added
	selectDynamicTroops = function(_template, _resources, _scale, _troopMap, _credits, _limit) {
		local credits = _credits;
		if ("Troops" in _template && _template.Troops.len() > 0) {
			local tries = _limit;
			while (credits > 0 && tries > 0) {
				credits = this.spawnDynamic(_template.Troops, _troopMap, _resources, _scale, credits);
				tries--;
			}
		}
		return credits;
	},
	// --- HELPERS ---
	// grabs raw value or calls function to get value
	get_value = function(_f, _arg = null) {
		if (typeof(_f) != "function")
			return _f;
		if (_arg == null)
			return _f();
		return _f(_arg);
	},
	fails_max_r = @(_resources, _t) "MaxR" in _t && _resources > get_value(_t.MaxR),
	fails_min_r = @(_resources, _t) "MinR" in _t && _resources < get_value(_t.MinR),
	fails_roll = function(_t, _number) {
		if (typeof(_t.Roll) == "function") {
			return !_t.Roll(_number);
		} else {
			local chance = 100.0 / (1.0 + ::Math.pow(_number, 0.5));
			return ::Math.rand(1, 100) > chance;
		}
	},
	/**
	* Filters troops with MinR, MaxR checks
	* @param _list list<AnyTroop>
	* @param _scale float scaling factor
	* @return filtered list<AnyTroop>, shuffled
	*/
	filterTroops = function(_list, _resources, _scale) {
		local candidates = [];
		local T = [];

		foreach (t in _list) {
			// foreach (k,v in t) { ::logInfo("K " + k + ": " +v); }
			if (this.fails_max_r(_resources, t) || this.fails_min_r(_resources, t)) {
				continue;
			}
			local w = get_value(t.Weight, _scale);
			if (w == 0) {
				T.push(t);
				continue;
			}
			candidates.push([w, t]);
		}

		T.extend(::Legends.Array.shuffleWeighted(candidates));
		return T;
	}
	/**
	* Makes sure troop exists in map
	* @param _map out map<Script, table<Type, Num>>
	* @param _key string - script path
	* @param _type string - troop id
	* @return _map[_key] - single troop entry ref
	*/
	ensureTroopInMap = function(_map, _key, _type) {
		if (!(_key in _map)) {
			_map[_key] <- {
				Type = _type,
				Num = 0
			};
		}
		return _map[_key];
	},
};

/**
* Spawns troops with `TroopFixed` pattern
* @param _troops list<TroopFixed>
* @param _map out map<Script, table<Type, Num>>
* @param _scale float scaling factor
* @param _credits int - available credits
* @return int available credits after spawning
*/
::Legends.DynamicTroops.spawnFixed <- function (_troop, _map, _resources, _scale, _credits) {
	foreach (troop in this.filterTroops(_troop.Fixed, _resources, _scale)) {
		local entry = this.ensureTroopInMap(_map, troop.Type.Script, troop.Type);

		local count = ::Math.max(1, "MinCount" in troop ? troop.MinCount : 1);
		// spawn at least one unit here, regardless the cost
		for (local i = count; i > 0; i--) {
			_credits -= troop.Cost;
			entry.Num += 1;
			if (_credits < 0)
				break;
		}

		if ("MaxCount" in troop) {
			for (local i = count; i < troop.MaxCount; i++) {
				if (_credits < 0)
					break;

				if ("Roll" in troop && this.fails_roll(troop, entry.Num)) {
					continue;
				}

				local weight = 100;
				if ("Weight" in troop) {
					weight = this.get_value(troop.Weight, _scale);
				}
				if (::Math.rand(0, 99) < weight) {
					_credits -= troop.Cost;
					entry.Num += 1;
				}
			}
		}

		_credits = this.applyTemplates(troop, _map, _resources, _scale, _credits);
	}
	return _credits;
};

/**
* Spawns guards
* @param _troop AnyTroop with Guards list
* @param _map out map<Script, table<Type, Num>>
* @param _scale float scaling factor
* @param _credits int - available credits
* @return int available credits after spawning
*
* By composition, supported fields:
* @field MinGuards Optional<int>
* @field MaxGuards Optional<int>
* @field MaxGuardsWeight Optional<int>
* @field Guards list<TroopTypeDynamic>
*/
::Legends.DynamicTroops.spawnGuards <- function (_troop, _map, _resources, _scale, _credits) {
	if (!("Guards" in _troop) || typeof _troop.Guards != "array") {
		return _credits;
	}

	local maxCount = "MaxGuards" in _troop ? _troop.MaxGuards : 1;
	local minCount = "MinGuards" in _troop ? _troop.MinGuards : 1;
	for (local i = 0; i < maxCount; i = ++i) {
		local weight = 100;
		if ("MaxGuardsWeight" in _troop) {
			weight = _troop.MaxGuardsWeight;
		}

		if (weight < ::Math.rand(0, 100) && i >= minCount) {
			continue;
		}

		local troops = this.filterTroops(_troop.Guards, _resources, _scale);
		if (troops.len() < 1) {
			break;
		}

		foreach (troop in [troops[0]]) {
			local entry = this.ensureTroopInMap(_map, troop.Type.Script, troop.Type);

			local count = ::Math.max(1, "MinCount" in troop ? troop.MinCount : 1);
			// spawn at least one unit here, regardless the cost
			for (local i = count; i > 0; i--) {
				_credits -= troop.Cost;
				entry.Num += 1;
				if (_credits < 0)
					break;
			}

			if ("MaxCount" in troop) {
				for (local i = count; i < troop.MaxCount; i++) {
					if (_credits < 0)
						break;

					if ("Roll" in troop && this.fails_roll(troop, entry.Num)) {
						continue;
					}

					local weight = 100;
					if ("Weight" in troop) {
						weight = this.get_value(troop.Weight, _scale);
					}
					if (::Math.rand(0, 99) < weight) {
						_credits -= troop.Cost;
						entry.Num += 1;
					}
				}
			}
		}

		if (_credits < 0) {
			break;
		}
	}
	return _credits;
};

/**
* Spawns troops with `TroopDynamic` pattern
* @param _troops list<TroopDynamic>
* @param _map out map<Script, table<Type, Num>>
* @param _scale float scaling factor
* @param _credits int - available credits
* @return int available credits after spawning
*/
::Legends.DynamicTroops.spawnDynamic <- function (_troops, _map, _resources, _scale, _credits) {
	if (_credits <= 0) {
		return _credits;
	}

	foreach (troop in this.filterTroops(_troops, _resources, _scale)) {
		if (_credits <= 0) {
			return _credits;
		}

		if (!("SortedTypes" in troop)) {
			continue;
		}

		local points = troop.SortedTypes[0].Cost;
		if (troop.SortedTypes.len() > 1) {
			local meanScaled = troop.MinMean + _scale * (troop.MaxMean - troop.MinMean);
			points = ::Math.max(points, ::Legends.BoxMuller.BoxMuller(meanScaled, troop.Deviation));
			//::logInfo(cat + " Mean " + meanScaled + " : Deviation " + troops.Deviation + " : Points " + points)
		}

		//Always purchase the most expensive unit we can
		for (local i = troop.SortedTypes.len() - 1; i >= 0; i--) {
			if (troop.SortedTypes[i].Cost > points) {
				continue;
			}

			local index = ::Math.rand(0, troop.SortedTypes[i].Types.len() - 1);
			local troop_type = troop.SortedTypes[i].Types[index];
			if (this.fails_max_r(_resources, troop_type) || this.fails_min_r(_resources, troop_type)) {
				continue;
			}

			local entry = this.ensureTroopInMap(_map, troop_type.Type.Script, troop_type.Type);

			if ("MaxCount" in troop_type && entry.Num >= ::Legends.DynamicTroops.get_value(troop_type.MaxCount)) {
				continue;
			}

			if ("Roll" in troop) {
				if (this.fails_roll(troop, entry.Num)) {
					continue;
				}
			} else if ("Roll" in troop_type) {
				if (this.fails_roll(troop_type, entry.Num)) {
					continue;
				}
			}

			_credits -= troop_type.Cost;
			entry.Num += 1;

			_credits = this.applyTemplates(troop_type, _map, _resources, _scale, _credits);

			return _credits;
		}
	}
	return _credits;
};

/**
* Expandable list of fixed field templates,
* keys are same fields spawnlists can have
* values are pointers to functions with (_obj, _map, _resources, _scale, _credits) signature, that will handle logic
*/
::Legends.DynamicTroops.FixedTemplates <- {
	Fixed = ::Legends.DynamicTroops.spawnFixed,
	Guards = ::Legends.DynamicTroops.spawnGuards
};

/**
* Applies FixedTemplates where applicable
*/
::Legends.DynamicTroops.applyTemplates <- function(_template, _map, _resources, _scale, _credits) {
	foreach (key, fn in ::Legends.DynamicTroops.FixedTemplates) {
		if (key in _template) {
			_credits = fn(_template, _map, _resources, _scale, _credits);
		}
	}
	return _credits;
};

/**
* Creates party from template
*/
::Legends.DynamicTroops.buildDynamicTroopList <- function(_template, _resources) {
//	::logInfo("*DynamicTroopList : template = " + _template.Name + " : resources = " + _resources);
	local credits = ::Legends.DynamicTroops.getCredits(_template, _resources);
	local scale = ::Legends.DynamicTroops.getScale(_template, _resources);
	local troopMap = {};
//	::logInfo("*DynamicTroopList : credits = " + credits + " : scale = " + scale);

	credits = this.applyTemplates(_template, troopMap, _resources, scale, credits);

	local count = 0;
	foreach (_, v in troopMap) count += v.Num;
	local partySizeLimit = 200 - count;

	credits = this.selectDynamicTroops(_template, _resources, scale, troopMap, credits, partySizeLimit);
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
	};
};

::Const.World.Common.getArenaBros <- function() {
	return ::World.getPlayerRoster().getAll().filter(function(bro) {
		local item = bro.getItems().getItemAtSlot(::Const.ItemSlot.Accessory);
		return item != null && item.getID() == "accessory.legend_arena_collar";
	});
};

::Legends.DynamicTroops.addHostileUnitsToCombat <- function(_into, _partyList, _resources, _faction, _minibossify = 0) {
	local fact = _faction;
	if (::World.FactionManager.isAlliedWithPlayer(_faction)) {
		fact = ::World.FactionManager.getFactionOfType(::Const.FactionType.DummyFaction).getID();
	}
	::Const.World.Common.addUnitsToCombat(_into, _partyList, _resources, fact, _minibossify);
};

//Perks array is [weight, perk name, cost]
//Returns array of perks
//You could modify this too by changing the perk name to be an array of perks (which is what trees are), and add that for a cost instead + iterate thru that tree
//This has no "smart" selecting meaning you could theoretically get wildly random perks, but because I'm using this currently for themed units it's not an issue in that scenario
//THIS CANNOT AND WILL NOT CHECK IF THE PERK ALREADY EXISTS ON THE ENTITY YOU SHOULD PROBABLY NOT THROW IN RANDOMIZED PERKS THAT THE UNIT ALREADY HAS BE ETHICAL PLEASE
::Const.World.Common.pickPerks <- function(_perks, _power) {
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
		local selected = candidates.filter(@(idx, t) (r -= t[0]) <= 0);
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
};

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
