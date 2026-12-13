this.legend_civilwar_noble_event <- this.inherit("scripts/events/event", {
	m = {
		Dude = null
	},
	function create() {
		this.m.ID = "event.crisis.civilwar_noble";
		this.m.Title = "Along the way...";
		this.m.Cooldown = 999999.0 * ::World.getTime().SecondsPerDay;
		this.m.Screens.push({
			ID = "A",
			Text = "[img]gfx/ui/events/event_35.png[/img]A well outfited man approaches with a self confident swagger in his step. You put a hand to your sword and order him to announce his intentions, all the while keeping your eyes peeled for an ambush. The stranger takes a step forward and you can see his well manicured facial hair.%SPEECH_ON%I am %crusader%, fear not peasant, I am here to help. The noble houses are at war again, and while they bicker and plot the towns are not safe. %SPEECH_OFF%You take your hand off your sword and ask him of the nobles. He nods and speaks.%SPEECH_ON%I am related to most of the houses, I know a thing or two about these feuds. %SPEECH_OFF% The man gestures to your weapons.%SPEECH_ON%Enough to know the safest place is with good blades by your side.%SPEECH_OFF%",
			Banner = "",
			Characters = [],
			Options = [{
				Text = "You might as well join us.",
				function getResult(_event) {
					::World.getPlayerRoster().add(_event.m.Dude);
					::World.getTemporaryRoster().clear();
					_event.m.Dude.onHired();
					return 0;
				}
			}, {
				Text = "No, thanks, we\'re good.",
				function getResult(_event) {
					::World.getTemporaryRoster().clear();
					return 0;
				}
			}],
			function start(_event) {
				_event.m.Dude = ::World.getTemporaryRoster().create("scripts/entity/tactical/" + (::World.Assets.getOrigin().getID() == "scenario.legends_risen_legion" ? "legend_player_legion" : "player"));
				_event.m.Dude.setStartValuesEx([::Legends.Background.LegendCommanderNoble]);
				::Legends.Traits.grant(_event.m.Dude, ::Legends.Trait.LegendHateNobles);
				_event.m.Dude.setVeteranPerks(3);
				this.Characters.push(_event.m.Dude.getImagePath());
			}

		});
	}

	function onUpdateScore() {
		if (!::World.FactionManager.isCivilWar())
			return;


		if (::World.getPlayerRoster().getSize() >= ::World.Assets.getBrothersMax())
			return;

		local roster = ::World.getPlayerRoster().getAll();
		foreach (bro in roster) {
			if (::Legends.Backgrounds.has(bro, ::Legends.Background.LegendCommanderNoble))
				return;
		}

		this.m.Score = 10;
	}

	function onPrepare() {}

	function onPrepareVariables(_vars) {
		_vars.push([
			"crusader",
			this.m.Dude.getNameOnly()
		]);
	}

	function onClear() {
		this.m.Dude = null;
	}

});
