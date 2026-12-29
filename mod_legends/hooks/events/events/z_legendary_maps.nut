local hookEntry = function (_script, _screenID, _map) {
	::mods_hookExactClass(_script, function (o) {
		local create = o.create;
		o.create = function () {
			create();
			foreach (screen in this.m.Screens) {
				if (screen.ID == _screenID) {
					local original = screen.start;
					screen.start = function (_event) {
						original(_event);

						::Legends.Maps.markVisited(_map);
						::Legends.Maps.cleanUp();
					};
				}
			}
		};
	});
};

foreach (entry in [
	["events/events/location/abandoned_village_enter_event", "Victory", ::Legends.Map.AbandonedVillage],
	["events/events/dlc2/location/ancient_statue_event", "A", ::Legends.Map.AncientStatue],
	["events/events/dlc2/location/ancient_watchtower_event", "A", ::Legends.Map.AncientSpire],
	["events/events/dlc2/location/fountain_of_youth_event", "C", ::Legends.Map.GrotesqueTree],
	["events/events/dlc2/location/golden_goose_event", "D", ::Legends.Map.CuriousShipWreck],
	["events/events/dlc2/location/unhold_graveyard_event", "A", ::Legends.Map.UnholdGraveyard],
	["events/events/dlc2/location/ancient_temple_enter_event", "A", ::Legends.Map.AncientTemple],
	["events/events/dlc4/location/icy_cave_enter_event", "Victory", ::Legends.Map.IcyCave],
	/*["events/events/dlc6/location/meteorite_enter_event", "A", ::Legends.Map.FallenStar],
	["events/events/dlc6/location/oracle_enter_event", "A", ::Legends.Map.Oracle],
	["events/events/dlc6/location/vulcano_enter_event", "A", ::Legends.Map.AncientCity]*/
	["events/events/dlc6/location/sunken_library_enter_event", "Victory", ::Legends.Map.SunkenLibrary],
]) {
	hookEntry(entry[0], entry[1], entry[2]);
}

foreach (location in [
	"entity/world/locations/undead_vampire_coven_location",
]) {
	::mods_hookExactClass(location, function (o) {
		local onDropLootForPlayer = o.onDropLootForPlayer;
		o.onDropLootForPlayer = function (_lootTable) {
			_lootTable.push(::new("scripts/items/misc/legend_map_" + (::Legends.Maps.getNotVisitedLegendaryLocations().len() > 0 ? "legendary" : "named") + "_item"));
			onDropLootForPlayer(_lootTable);
		};
	});
}

foreach (location in [
	"entity/world/locations/bandit_camp_location",
	"entity/world/locations/bandit_hideout_location",
	"entity/world/locations/bandit_ruins_location",
	"entity/world/locations/nomad_hidden_camp_location",
	"entity/world/locations/nomad_ruins_location",
	"entity/world/locations/nomad_tent_city_location",
	"entity/world/locations/nomad_tents_location"
]) {
	::mods_hookExactClass(location, function (o) {
		local onDropLootForPlayer = o.onDropLootForPlayer;
		o.onDropLootForPlayer = function (_lootTable) {
			if (::Math.rand(1, 100) <= 20 + ::World.Assets.m.ProfessionEffect.LegendLayOfTheLand) {
				_lootTable.push(::new("scripts/items/misc/legend_map_named_item"));
			}
			onDropLootForPlayer(_lootTable);
		};
	});
}
