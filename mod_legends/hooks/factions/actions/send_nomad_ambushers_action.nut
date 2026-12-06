::mods_hookExactClass("factions/actions/send_nomad_ambushers_action", function (o) {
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
		local party = this.getFaction().spawnEntity(settlement.getTile(), "Nomads", false, ::Const.World.Spawn.NomadRaiders, difficulty);
		party.getSprite("banner").setBrush(settlement.getBanner());
		party.setDescription("A band of desert raiders preying on anyone trying to cross the seas of sand.");
		party.setFootprintType(::Const.World.FootprintsType.Nomads);
		party.getFlags().set("IsRandomlySpawned", true);
		party.getLoot().Money = ::Math.rand(50, 200);
		party.getLoot().ArmorParts = ::Math.rand(0, 10);
		party.getLoot().Medicine = ::Math.rand(0, 2);
		party.getLoot().Ammo = ::Math.rand(10, 20);

		party.addToInventory(::Legends.Array.rollWeighted([
			[1, "supplies/bread_item"],
			[1, "supplies/dates_item"],
			[1, "supplies/rice_item"],
			[1, "supplies/dried_lamb_item"]
		])[1]);

		local c = party.getController();
		c.addOrder(::new("scripts/ai/world/orders/ambush_order"));
		local move = ::new("scripts/ai/world/orders/move_order");
		move.setDestination(settlement.getTile());
		c.addOrder(move);
		c.addOrder(::new("scripts/ai/world/orders/despawn_order"));
		return true;
	}
});
