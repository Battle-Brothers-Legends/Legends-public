::mods_hookExactClass("events/events/sacrificed_man_event", function (o) {
	local create = o.create;
	o.create = function () {
		create();
		::Legends.Screens.hook(this, "Cultist", function (_screen) {
			_screen.start <- function (_event) {
				this.Characters.push(_event.m.Cultist.getImagePath());
				_event.m.Dude = ::World.getTemporaryRoster().create("scripts/entity/tactical/" + (::World.Assets.getOrigin().getID() == "scenario.legends_risen_legion" ? "legend_player_legion" : "player"));
				if (::World.Assets.getOrigin().getID() == "scenario.cultists") {
					_event.m.Dude.getBaseProperties().MeleeSkill += 10;
				}
				_event.m.Dude.setStartValuesEx([::Legends.Background.Cultist]);

				_event.m.Dude.setTitle("the Sacrifice");
				_event.m.Dude.getBackground().m.RawDescription = "You found this man as a sacrifice, but he arose from his fate to be a servant of Davkul. He asked to fight for you, and you, for some reason, actually agreed.";
				_event.m.Dude.getBackground().buildDescription(true);

				if (_event.m.Dude.getItems().getItemAtSlot(::Const.ItemSlot.Mainhand) != null) {
					_event.m.Dude.getItems().getItemAtSlot(::Const.ItemSlot.Mainhand).removeSelf();
				}

				if (_event.m.Dude.getItems().getItemAtSlot(::Const.ItemSlot.Offhand) != null) {
					_event.m.Dude.getItems().getItemAtSlot(::Const.ItemSlot.Offhand).removeSelf();
				}

				if (_event.m.Dude.getItems().getItemAtSlot(::Const.ItemSlot.Head) != null) {
					_event.m.Dude.getItems().getItemAtSlot(::Const.ItemSlot.Head).removeSelf();
				}

				this.Characters.push(_event.m.Dude.getImagePath());
			};
		});
	};

	o.onUpdateScore = function () {
		if (::World.getPlayerRoster().getSize() >= ::World.Assets.getBrothersMax() || !::World.Assets.getStash().hasEmptySlot()) {
			return;
		}

		local town = ::Legends.S.getClosestSettlement();
		if (town == null) {
			return;
		}

		local distance = town.getTile().getDistanceTo(::World.State.getPlayer().getTile());
		if (distance < 6 || distance > 12) {
			return;
		}

		local regularBrothers = ::World.getPlayerRoster().getAll().filter(@(_, _bro) (!::Legends.Traits.has(_bro, ::Legends.Trait.Player)));
		this.m.Cultist = ::Legends.Array.rand(regularBrothers.filter(@(_, _bro) (::Legends.Roster.isCultist(_bro))));
		this.m.Other = ::Legends.Array.rand(regularBrothers.filter(@(_, _bro) (!::Legends.Roster.isCultist(_bro) && !::Legends.Backgrounds.has(_bro, ::Legends.Background.Slave))));

		if (this.m.Other != null) {
			this.m.Score = 3;
		}
	};
});
