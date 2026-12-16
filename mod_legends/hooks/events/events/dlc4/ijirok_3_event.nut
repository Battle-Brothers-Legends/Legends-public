::mods_hookExactClass("events/events/dlc4/ijirok_3_event", function (o) {
	local create = o.create;
	o.create = function () {
		create();
		::Legends.Screens.hook(this, "A", function (_screen) {
			_screen.Options[0].getResult = function (_event) {
				::World.Flags.set("IjirokStage", 3);
				foreach (icyCave in ::World.EntityManager.getLocations().filter(@(_, _location)(_location.getTypeID() == "location.icy_cave_location"))) {
					::Const.World.Common.addFootprintsFromTo(::World.State.getPlayer().getTile(), icyCave.getTile(), ::Const.GenericFootprints, ::Const.World.FootprintsType.Barbarians, 0.5);
				}
				return 0;
			};
		});
	}
})
