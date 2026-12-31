// Beasts and hexen that can spawn as champions, by entity type.
// Stats are added to the base properties, Perks are always granted, PerksByDay from that day on, TailPerks go to a wurm's tail.
// Equip is named gear the champion wears, Loot named gear it drops.
// Each champion gets one of the Affixes, its effect and its name in front of its own, NoAffixes lists the ones a beast has no use for.
::Legends.Champions <- {
	Beasts = {},
	Affixes = [
		{ Name = "Colossal", Effect = ::Legends.Effect.LegendChampionColossus },
		{ Name = "Savage", Effect = ::Legends.Effect.LegendChampionSavage },
		{ Name = "Swift", Effect = ::Legends.Effect.LegendChampionSwift },
		{ Name = "Ironhide", Effect = ::Legends.Effect.LegendChampionIronhide },
		{ Name = "Cunning", Effect = ::Legends.Effect.LegendChampionCunning },
		{ Name = "Elusive", Effect = ::Legends.Effect.LegendChampionElusive }
	],

	function getDef(_actor) {
		local type = _actor.getType();
		return type in this.Beasts ? this.Beasts[type] : null;
	}

	// called by actor.makeMiniboss() once the champion racial is added
	function onMadeChampion(_actor) {
		local def = this.getDef(_actor);
		if (def == null || ::MSU.isKindOf(_actor, "player")) {
			return;
		}

		if (_actor.hasSprite("miniboss") && !_actor.getSprite("miniboss").HasBrush) {
			_actor.getSprite("miniboss").setBrush("bust_miniboss");
		}

		if (_actor.getFlags().has("tail")) {
			this.grantPerks(_actor, "TailPerks" in def ? def.TailPerks : []);
			this.copyAffix(this.getField(_actor, "Body"), _actor);
			return;
		}

		if ("Stats" in def) {
			local b = _actor.getBaseProperties();
			foreach (stat, bonus in def.Stats) {
				b[stat] += bonus;
			}
		}

		if ("Perks" in def) {
			this.grantPerks(_actor, def.Perks);
		}

		if ("PerksByDay" in def && !::Tactical.State.isScenarioMode()) {
			foreach (entry in def.PerksByDay) {
				if (::World.getTime().Days >= entry[0]) {
					::Legends.Perks.grant(_actor, entry[1]);
				}
			}
		}

		// a tentacle shares the affix of its kraken
		local parent = this.getField(_actor, "Parent");
		if (::MSU.isNull(parent)) {
			this.grantAffix(_actor);
		} else {
			this.copyAffix(parent, _actor);
		}

		// a wurm's tail and the kraken's tentacles are champions with it
		local tail = this.getField(_actor, "Tail");
		if (!::MSU.isNull(tail) && !tail.m.IsMiniboss) {
			tail.makeMiniboss();
		}

		local tentacles = this.getField(_actor, "Tentacles");
		if (typeof tentacles == "array") {
			foreach (t in tentacles) {
				if (!::MSU.isNull(t) && t.isAlive() && !t.m.IsMiniboss) {
					t.makeMiniboss();
				}
			}
		}

		if ("Equip" in def) {
			foreach (script in def.Equip) {
				local item = ::new(script);
				local current = _actor.getItems().getItemAtSlot(item.getSlotType());
				if (current != null) {
					_actor.getItems().unequip(current);
				}
				_actor.getItems().equip(item);
			}
		}

		if ("Loot" in def) {
			foreach (script in def.Loot) {
				_actor.m.OnDeathLootTable.push([100, script]);
			}
		}

		_actor.getSkills().update();
		_actor.setHitpointsPct(1.0);
	}

	function getAffixes(_type) {
		local excluded = _type in this.Beasts && "NoAffixes" in this.Beasts[_type] ? this.Beasts[_type].NoAffixes : [];
		local ret = [];
		foreach (affix in this.Affixes) {
			if (excluded.find(affix.Name) == null) {
				ret.push(affix);
			}
		}
		return ret;
	}

	function getNames(_type) {
		local ret = [];
		foreach (affix in this.getAffixes(_type)) {
			ret.push(affix.Name + " " + ::Const.Strings.EntityName[_type]);
		}
		return ret;
	}

	function grantAffix(_actor) {
		local affix = null;
		foreach (a in this.Affixes) {
			if (_actor.getName().find(a.Name + " ") == 0) {
				affix = a;
				break;
			}
		}

		if (affix == null) {
			affix = ::Legends.Array.rand(this.getAffixes(_actor.getType()));
			_actor.setName(affix.Name + " " + ::Const.Strings.EntityName[_actor.getType()]);
		}

		::Legends.Effects.grant(_actor, affix.Effect);
	}

	function copyAffix(_from, _to) {
		if (::MSU.isNull(_from)) {
			return;
		}

		foreach (affix in this.Affixes) {
			if (::Legends.Effects.has(_from, affix.Effect)) {
				::Legends.Effects.grant(_to, affix.Effect);
				return;
			}
		}
	}

	function getField(_actor, _key) {
		try {
			return _actor.m[_key];
		} catch (error) {
			return null;
		}
	}

	function grantPerks(_actor, _perks) {
		foreach (perk in _perks) {
			::Legends.Perks.grant(_actor, perk);
		}
	}
};

local P = ::Legends.Perk;
local T = ::Const.EntityType;
local B = ::Legends.Champions.Beasts;

B[T.Direwolf] <- {
	Stats = { MeleeSkill = 10, MeleeDefense = 10, Bravery = 15 },
	Perks = [P.Fearsome],
	PerksByDay = [[100, P.Overwhelm], [150, P.Nimble]]
};
B[T.LegendWhiteDirewolf] <- {
	Perks = [P.Fearsome]
};
B[T.Hyena] <- {
	Stats = { ActionPoints = 2, MeleeSkill = 10, MeleeDefense = 10, Bravery = 25 },
	PerksByDay = [[75, P.Overwhelm], [100, P.Nimble]]
};
B[T.Ghoul] <- {
	Stats = { MeleeSkill = 5, MeleeDefense = 5, DamageRegularMax = 5 },
	Perks = [P.SunderingStrikes],
	PerksByDay = [[100, P.Fearsome], [200, P.Nimble]]
};
B[T.LegendSkinGhoul] <- {
	Stats = { MeleeSkill = 5, RangedDefense = 5 },
	Perks = [P.SunderingStrikes]
};
B[T.Spider] <- {
	Stats = { ActionPoints = 1, Hitpoints = 40, MeleeSkill = 10, MeleeDefense = 10, RangedDefense = 10 },
	Perks = [P.Dodge, P.Nimble],
	PerksByDay = [[75, P.LegendPushTheAdvantage], [150, P.LegendUnburdened]]
};
B[T.LegendRedbackSpider] <- {
	Stats = { MeleeDefense = 5 },
	Perks = [P.LegendPushTheAdvantage, P.Fearsome, P.Dodge]
};
B[T.Serpent] <- {
	Stats = { ActionPoints = 1, Hitpoints = 25, MeleeSkill = 10, MeleeDefense = 5, RangedDefense = 15 },
	Perks = [P.Nimble],
	PerksByDay = [[100, P.Fearsome], [200, P.LegendUnburdened]]
};
B[T.Alp] <- {
	NoAffixes = ["Savage", "Cunning"],
	Stats = { MeleeDefense = 10, RangedDefense = 15 },
	PerksByDay = [[125, P.Nimble], [250, P.FortifiedMind]]
};
B[T.LegendDemonAlp] <- {};
B[T.UnholdFrost] <- {
	Stats = { RangedSkill = 15 },
	Perks = [P.Colossus, P.Underdog]
};
B[T.Unhold] <- {
	Perks = [P.Colossus, P.Underdog]
};
B[T.UnholdBog] <- B[T.Unhold];
B[T.LegendRockUnhold] <- {
	Perks = [P.LegendVengeance, P.Colossus]
};
B[T.Lindwurm] <- {
	Stats = { ActionPoints = 1 },
	Perks = [P.LegendBloodyHarvest],
	PerksByDay = [[150, P.Colossus]],
	TailPerks = [P.LegendBloodyHarvest]
};
B[T.LegendStollwurm] <- {
	Perks = [P.Colossus, P.LegendRebound],
	TailPerks = [P.Colossus, P.LegendRebound]
};
B[T.Schrat] <- {};
B[T.LegendGreenwoodSchrat] <- {};
B[T.LegendBasiliskDrone] <- {
	Stats = { MeleeSkill = 10, MeleeDefense = 5, Bravery = 20 }
};
B[T.LegendBasiliskSentry] <- {
	Stats = { MeleeSkill = 10, RangedDefense = 10, Bravery = 20 }
};
B[T.LegendBear] <- {};
B[T.Kraken] <- {};
B[T.KrakenTentacle] <- {};
B[T.Hexe] <- {
	NoAffixes = ["Savage", "Cunning"],
	Perks = [P.Nimble],
	Equip = ["scripts/items/accessory/named/legend_named_hexen_trophy_item"]
};
B[T.LegendHexeLeader] <- {
	NoAffixes = ["Savage", "Cunning"],
	Perks = [P.Dodge, P.Nimble],
	Equip = ["scripts/items/accessory/named/legend_named_hexen_leader_trophy_item"],
	Loot = ["scripts/items/legend_armor/named/legend_named_hexen_leader_cloak"]
};

// troops that can spawn as champions
foreach (name in [
	"Direwolf", "DirewolfHIGH", "LegendWhiteDirewolf",
	"Hyena", "HyenaHIGH", "LegendEnragedHyena",
	"Ghoul", "GhoulHIGH", "LegendSkinGhoulMED", "LegendSkinGhoulHIGH",
	"Spider", "LegendRedbackSpider",
	"Serpent",
	"Alp", "LegendDemonAlp",
	"Unhold", "UnholdBog", "UnholdFrost", "LegendRockUnhold",
	"Lindwurm", "LegendStollwurm",
	"Schrat", "LegendGreenwoodSchrat",
	"LegendBasiliskDrone", "LegendBasiliskSentry",
	"LegendBear",
	"Kraken",
	"Hexe", "LegendHexeLeader"
]) {
	local troop = ::Const.World.Spawn.Troops[name];
	troop.Variant = 1;
	troop.NameList <- ::Legends.Champions.getNames(troop.ID);
	troop.TitleList <- null;
}
