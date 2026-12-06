::mods_hookExactClass("factions/actions/send_nomad_roamers_action", function (o) {
	o.onExecute = function (_faction) {
		local settlements = [];

		foreach (s in _faction.getSettlements()) {
			if (s.getLastSpawnTime() + this.getTimeBetweenSpawns() > ::Time.getVirtualTimeF()) {
				continue;
			}
			local activeContract = ::World.Contracts.getActiveContract();
			if (activeContract != null && "Destination" in activeContract.m && activeContract.m.Destination == s) {
				continue;
			}
			settlements.push({ D = s, P = 10 });
		}

		local settlement = this.pickWeightedRandom(settlements);
		settlement.setLastSpawnTimeToNow();
		local difficulty = ::Math.min(settlement.getResources(), ::Math.rand(60, 110) * ::Const.World.Scaling.getDistanceScaling(settlement.getTile(), true));
		local party = this.getFaction().spawnEntity(settlement.getTile(), "Nomads", false, ::Const.World.Spawn.NomadRoamers, difficulty);
		party.getSprite("banner").setBrush(settlement.getBanner());
		party.setDescription("A band of nomads scouting the area.");
		party.setFootprintType(::Const.World.FootprintsType.Nomads);
		party.getFlags().set("IsRandomlySpawned", true);
		party.getLoot().Money = ::Math.rand(0, 100);
		party.getLoot().ArmorParts = ::Math.rand(0, 5);
		party.getLoot().Medicine = ::Math.rand(0, 3);
		party.getLoot().Ammo = ::Math.rand(10, 30);

		local numFood = ::Math.rand(1, 2);
		for( local i = 0; i != numFood; i = ++i ) {
			party.addToInventory("supplies/rice_item");
		}

		local c = party.getController();
		local roam = ::new("scripts/ai/world/orders/roam_order");
		roam.setAllTerrainAvailable();
		roam.setTerrain(::Const.World.TerrainType.Ocean, false);
		roam.setTerrain(::Const.World.TerrainType.Mountains, false);
		roam.setPivot(settlement);
		roam.setAvoidHeat(true);
		roam.setTime(::World.getTime().SecondsPerDay * 2);
		c.addOrder(roam);
		local move = ::new("scripts/ai/world/orders/move_order");
		move.setDestination(settlement.getTile());
		c.addOrder(move);
		c.addOrder(::new("scripts/ai/world/orders/despawn_order"));
		return true;
	}
});
