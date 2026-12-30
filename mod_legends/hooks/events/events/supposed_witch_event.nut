::mods_hookExactClass("events/events/supposed_witch_event", function (o) {
	o.m.Dude <- null;

	local create = o.create;
	o.create = function () {
		create();
		::Legends.Screens.hook(this, "Good", function (_screen) {
			_screen.Options = [
				{
					Text = "Alright, we\'ll take you.",
					function getResult(_event) {
						::World.getPlayerRoster().add(_event.m.Dude);
						::World.getTemporaryRoster().clear();
						_event.m.Dude.onHired();
						_event.m.Dude = null;
						return 0;
					}
				},
				{
					Text = "I hope she finds somewhere safe to be.",
					getResult = @(_event)0
				}
			];
			_screen.start <- function (_event) {
				this.List.push(::Legends.EventList.changeMoralReputation(3));

				_event.m.Dude = ::World.getTemporaryRoster().create("scripts/entity/tactical/" + (::World.Assets.getOrigin().getID() == "scenario.legends_risen_legion" ? "legend_player_legion" : "player"));
				_event.m.Dude.setStartValuesEx(::Const.SupposedWitchBackgrounds, true, 1);

				_event.m.Dude.setTitle("the Roasted");
				_event.m.Dude.getBackground().m.RawDescription = "While visiting the local village you found %name% tied to a stake and set %them% free, now %they% fights with you and for %their% freedom";
				_event.m.Dude.getBackground().buildDescription(true);
				this.Characters.push(_event.m.Dude.getImagePath());

				foreach (bro in ::World.getPlayerRoster().getAll()) {
					if (::Math.rand(1, 100) <= 25) {
						if (::Math.rand(1, 100) <= 66) {
							this.List.push(::Legends.EventList.addInjury(bro, ::Const.Injury.Brawl));
						} else {
							this.List.push(::Legends.EventList.addLightInjury(bro));
						}
					}

					if (::Math.rand(1, 100) <= 25 && !::Legends.Backgrounds.has(bro, ::Legends.Background.Witchhunter)) {
						this.List.push(::Legends.EventList.changeMood(bro, 1.0, "Saved a woman from being burned at the stake"));
					}
				}
			};
		});
		::Legends.Screens.hook(this, "Bad", function (_screen) {
			_screen.List.push(::Legends.EventList.changeMoralReputation(3, false));
		});
		::Legends.Screens.hook(this, "Witchhunter", function (_screen) {
			_screen.start <- function (_event) {
				this.Characters.push(_event.m.Witchhunter.getImagePath());
				this.List.extend([
					::Legends.EventList.changeMood(_event.m.Witchhunter, 2.0, "Killed an evil spirit"),
					::Legends.EventList.changeResolve(_event.m.Witchhunter, 2),
					::Legends.EventList.changeInitiative(_event.m.Witchhunter, 1)
				]);

				foreach (bro in ::World.getPlayerRoster().getAll()) {
					if (bro.getID() != _event.m.Witchhunter.getID() && (::Math.rand(1, 100) <= 25 || ::Legends.Backgrounds.hasAny(bro, ::Legends.Background.Witchhunter, ::Legends.Background.Monk) || ::Legends.Traits.has(bro, ::Legends.Trait.Superstitious))) {
						this.List.push(::Legends.EventList.changeMood(bro, 1.0, "Saw an evil spirit meet its end"));
					}
				}
			};
		});
		::Legends.Screens.hook(this, "Monk", function (_screen) {
			_screen.Text = "[img]gfx/ui/events/event_79.png[/img]The holy one, %monk%, sits with the town\'s own friar and talks for a time. When they are done, a nod is given to the torchman who sets the wooden pallets aflame. The woman screams for mercy, but the flames have none for her, slowly working up feet first. It is a horrific sight and only when the smoke is a choking cloud does the dying woman go silent. The fire consumes her entirely as the rest of the town claps and cheers. %monk% states that she was clearly a witch and had to be done away with. You\'re not sure. All you saw was a woman burned alive, but you trust that they know more than you about the war between the old gods and the evils of sorcery.";
			_screen.start <- function (_event) {
				this.Characters.push(_event.m.Monk.getImagePath());

				this.List.extend([
					::Legends.EventList.changeMood(_event.m.Monk, 2.0, "Had a witch burned"),
					::Legends.EventList.changeResolve(_event.m.Monk, ::Math.rand(2, 4))
				]);

				foreach (righteous in ::World.getPlayerRoster().getAll().filter(@(_, _bro)(_bro.getID() != _event.m.Monk.getID() && (::Legends.Backgrounds.hasAny(_bro, ::Legends.Background.Witchhunter, ::Legends.Background.Monk) || ::Legends.Traits.has(_bro, ::Legends.Trait.Superstitious))))) {
					this.List.push(::Legends.EventList.changeMood(righteous, 1.0, "Saw a witch burning at the stake"));
				}
			};
		});
		::Legends.Screens.hook(this, "Cultist", function (_screen) {
			_screen.Text = "[img]gfx/ui/events/event_79.png[/img]%cultist% steps forward and looks the villagers up and down, with a slowing shaking head.%SPEECH_ON%You all should kill yourselves.%SPEECH_OFF%The town monk rustles up his cloak.%SPEECH_ON%E-excuse me?%SPEECH_OFF%The cultist starts to cut the woman down. A few of your mercenaries step forward to stop anyone from protesting. When she\'s free and sent running for her own safety, %cultist% speaks again.%SPEECH_ON%Kill yourselves. Each of you. Tonight. You\'ve angered Davkul and his rage is a debt you\'d do best to pay yourself.%SPEECH_OFF%The monk opens his mouth to say something, but his nose cracks as though indented by an invisible stone. He lurches, blood spewing from his nostrils. %cultist% nods.%SPEECH_ON%Hmm, he is angrier than I had thought. Davkul awaits us all, but he is now on your doorstep.%SPEECH_OFF%Screaming, the monk falls to the ground as his jaw sickeningly cracks open, his mouth left permanently ajar. The villagers scream and disperse like rabbits beneath the shadow of a hawk.";
			_screen.start <- function (_event) {
				this.Characters.push(_event.m.Cultist.getImagePath());
				this.List.extend([
					::Legends.EventList.changeMood(_event.m.Cultist, 2.0, "Witnessed Davkul\'s power"),
					::Legends.EventList.changeResolve(_event.m.Cultist, 2)
				]);

				foreach (bro in ::World.getPlayerRoster().getAll()) {
					if ((bro.getID() != _event.m.Cultist.getID()) && ::Legends.Roster.isCultist(bro)) {
						this.List.push(::Legends.EventList.changeMood(bro, 1.0, "Witnessed Davkul\'s power"));
					} else if (::Legends.Backgrounds.hasAny(bro, ::Legends.Background.Witchhunter, ::Legends.Background.Monk) || ::Legends.Traits.has(bro, ::Legends.Trait.Superstitious)) {
						this.List.push(::Legends.EventList.changeMood(bro, -1.0, _event.m.Cultist.getName() + " freed a witch"));
					}
				}
			};
		});
	};

	o.onUpdateScore = function () {
		if (::World.getPlayerRoster().getSize() >= ::World.Assets.getBrothersMax() || ::World.getTime().Days <= 15 || !::World.getTime().IsDaytime) {
			return;
		}

		local currentTile = ::World.State.getPlayer().getTile();
		if (!currentTile.HasRoad || (currentTile.SquareCoords.Y <= ::World.getMapSize().Y * 0.2)) {
			return;
		}

		this.m.Witchhunter = ::Legends.Array.rand(::World.getPlayerRoster().getAll().filter(@(_, _bro)(::Legends.Backgrounds.has(_bro, ::Legends.Background.Witchhunter))));
		this.m.Monk = ::Legends.Array.rand(::World.getPlayerRoster().getAll().filter(@(_, _bro)(::Legends.Backgrounds.has(_bro, ::Legends.Background.Monk) || (::Legends.Professions.has(_bro, ::Legends.Profession.LegendScholar) && !::Legends.Roster.isCultist(_bro) && !::Legends.Backgrounds.has(_bro, ::Legends.Background.Witchhunter)))));
		this.m.Cultist = ::Legends.Array.rand(::World.getPlayerRoster().getAll().filter(@(_, _bro)(::Legends.Roster.isCultist(_bro))));

		this.m.Score = 5;
	};

	local onClear = o.onClear;
	o.onClear = function () {
		this.m.Dude = null;
		onClear();
	};
});
