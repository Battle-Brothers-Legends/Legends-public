this.legend_eradicate_nest_action <- this.inherit("scripts/factions/faction_action", {
	m = {
		Origin = null
	},

	function create() {
		this.m.ID = "legend_eradicate_nest_action";
		this.m.Cooldown = ::World.getTime().SecondsPerDay * 14;
		this.m.IsStartingOnCooldown = false;
		this.m.IsSettlementsRequired = true;
		this.faction_action.create();
	}

	function onUpdate(_faction) {
		if (!_faction.isReadyForContract()) {
			return;
		}

		if (_faction.getPlayerRelation() <= 25) {
			return;
		}

		if (!::World.Ambitions.getAmbition("ambition.make_nobles_aware").isDone()) {
			return;
		}

		if (::World.Assets.getBusinessReputation() < 1500) {
			return;
		}

		if (::Math.rand(1, 100) > 10) {
			return;
		}

		// the nest needs enough forest around the settlement to hide in
		local types = [::Const.World.TerrainType.Forest, ::Const.World.TerrainType.LeaveForest, ::Const.World.TerrainType.AutumnForest];
		local candidates = _faction.getSettlements().filter(@(_, _s) !_s.isIsolated() && _s.getSurroundingTileTypeProportion(types, 10) >= 0.1 && _s.getSurroundingTileTypeCount(types, 10, 6) > 10);

		if (candidates.len() == 0) {
			return;
		}

		this.m.Origin = ::Legends.Array.rand(candidates);
		this.m.Score = 1;
	}

	function onClear() {
		this.m.Origin = null;
	}

	function onExecute(_faction) {
		local contract = ::new("scripts/contracts/contracts/legend_eradicate_nest_contract");
		contract.setFaction(_faction.getID());
		contract.setEmployerID(_faction.getRandomCharacter().getID());
		contract.setOrigin(this.m.Origin);
		::World.Contracts.addContract(contract);
	}
});
