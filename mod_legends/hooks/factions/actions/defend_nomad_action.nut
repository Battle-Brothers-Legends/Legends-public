::mods_hookExactClass("factions/actions/defend_nomad_action", function (o) {
	o.onExecute = function (_faction) {
		local spawnpoints = [];
		spawnpoints.push(this.m.Settlement.getTile());

		for (local i = 0; i < spawnpoints.len(); i++) {
			local difficulty = this.m.Settlement.getResources() * 0.66 * ::Const.World.Scaling.getDistanceScaling(this.m.Settlement.getTile());
			local party = this.getFaction().spawnEntity(spawnpoints[i], "Nomads", false, ::Const.World.Spawn.NomadDefenders, difficulty);
			party.getSprite("banner").setBrush(this.m.Settlement.getBanner());
			party.setDescription("A band of desert raiders preying on anyone trying to cross the seas of sand.");
			party.setFootprintType(this.Const.World.FootprintsType.Nomads);
			party.getFlags().set("IsRandomlySpawned", true);

			local c = party.getController();
			local guard = this.new("scripts/ai/world/orders/guard_order");
			guard.setTarget(spawnpoints[i]);
			guard.setTime(20.0);
			c.addOrder(guard);
			c.addOrder(::new("scripts/ai/world/orders/despawn_order"));
		}

		this.m.Settlement.setLastSpawnTimeToNow();
		return true;
	}
});
