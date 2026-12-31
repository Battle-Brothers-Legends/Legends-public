this.legend_purge_infection_action <- this.inherit("scripts/factions/faction_action", {
	m = {},

	function create() {
		this.m.ID = "legend_purge_infection_action";
		this.m.Cooldown = ::World.getTime().SecondsPerDay * 12;
		this.m.IsStartingOnCooldown = false;
		this.m.IsSettlementsRequired = true;
		this.faction_action.create();
	}

	// civilian settlements of the faction with an attached location that can be purged
	function getSettlements(_faction) {
		local ret = [];
		foreach (s in _faction.getSettlements()) {
			if (!s.isMilitary() && s.getOwner().getID() == _faction.getID() && this.getLocations(s).len() != 0) {
				ret.push(s);
			}
		}
		return ret;
	}

	function getLocations(_settlement) {
		local ret = [];
		foreach (a in _settlement.getAttachedLocations()) {
			if (a.isActive() && a.isUsable() && !a.isMilitary()) {
				ret.push(a);
			}
		}
		return ret;
	}

	function onUpdate(_faction) {
		if (!_faction.isReadyForContract()) {
			return;
		}

		if (_faction.getPlayerRelation() <= 60) {
			return;
		}

		if (::World.Assets.getMoralReputation() >= 85) {
			return;
		}

		if (!::World.Ambitions.getAmbition("ambition.make_nobles_aware").isDone()) {
			return;
		}

		if (::Math.rand(1, 100) > 13) {
			return;
		}

		if (this.getSettlements(_faction).len() == 0) {
			return;
		}

		this.m.Score = 1;
	}

	function onClear() {}

	function onExecute(_faction) {
		local settlement = ::MSU.Array.rand(this.getSettlements(_faction));
		if (settlement == null) {
			return;
		}

		// the location furthest out of town
		local location = null;
		local bestDist = -1;
		foreach (a in this.getLocations(settlement)) {
			local d = a.getTile().getDistanceTo(settlement.getTile());
			if (d > bestDist) {
				bestDist = d;
				location = a;
			}
		}

		local contract = ::new("scripts/contracts/contracts/legend_purge_infection_contract");
		contract.setFaction(_faction.getID());
		contract.setEmployerID(_faction.getRandomCharacter().getID());
		contract.setOrigin(settlement);
		contract.setSettlement(settlement);
		contract.setLocation(location);
		::World.Contracts.addContract(contract);
	}
});
