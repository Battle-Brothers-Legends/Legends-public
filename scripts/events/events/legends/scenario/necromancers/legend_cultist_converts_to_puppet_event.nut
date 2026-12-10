this.legend_cultist_converts_to_puppet_event <- this.inherit("scripts/events/event", {
	m = {
		Cultist = null
	},

	function create() {
		this.m.ID = "event.legend_cultist_converts_to_puppet";
		this.m.Title = "A Higher Purpose";
		this.m.Cooldown = 45.0 * ::World.getTime().SecondsPerDay;
		this.m.Screens.push({
			//— \n |
			ID = "A", //cultist begs to be converted to a puppet
			Text = "[img]gfx/ui/events/event_03.png[/img]The day is, by sellsword standards, quiet. However, the entrance of %cultist% seeks to jeopardise that calm with new ramblings and portents of doom.%SPEECH_ON%I have been in your service for days! WHY WILL YOU NOT LET ME ASCEND!?%SPEECH_OFF% The words roll around in your head for a moment — but you still don\'t quite get the meaning. You get the impression if you keep nodding along something will come of it. %SPEECH_ON%There MUST be a sacrifice. There is ALWAYS a sacrifice. There HASN\'T been a sacrifice! I ask you take me, make me you you raise so I cna serve both you and him...%SPEECH_OFF%There it is. There is always a request. There is always questions around saving a loved one from death or curing ailments using dark magic. This, however, is a very unusual request. But not one that couldn\'t be granted...",
			Image = "",
			List = [],
			Characters = [],
			Options = [
				{
					Text = "Grant the wish.",
					getResult = @(_event)"B"
				},
				{
					Text = "Decline the wish.",
					getResult = @(_event)"C"
				}
			],

			function start(_event) {
				this.Characters.push(_event.m.Cultist.getImagePath());
			}

		});
		this.m.Screens.push({
			//— \n |
			ID = "B", //become puppet
			Text = "[img]gfx/ui/events/event_140.png[/img]%cultist% is overjoyed — So overjoyed in fact that they take a knife from a table and cut their own throat open. \n\nAs they lay there. Bleeding. Dead. A thought crosses your mind. You have usually settled for scraps and corpses in much worse states than this. If you acted now and raised %cultist%, there is a strong potential that they would become thing much stronger than what you normally find. You have sold yourself on the idea. Even if it was after the fact that the affected party made the final commitment to do so. \nA ritual is prepared, and a new puppet is remade. The blood still seeping from the wound. The newly raised looks at you with lifeless eyes, you gaze into them and see something remains of %cultist% in this new vessel.\n Are they happy? Do they have the answers they dedicated their life to? It is hard to judge these things beyond the veil. \n\nYou think you hear them murmur something, but brush it aside as nothing more than the wind.",
			Image = "",
			List = [],
			Characters = [],
			Options = [
				{
					Text = "This has to be a first...",
					function getResult(_event) {
						return 0;
					}
				}
			],

			function start(_event) {
				this.Characters.push(_event.m.Cultist.getImagePath());
				local bg = ::Legends.Backgrounds.new(::Legends.Background.LegendPuppet);
				bg.m.IsNew = false;
				local oldPerkTree = _event.m.Cultist.getBackground().m.CustomPerkTree;
				local oldProfessionTree = _event.m.Cultist.getBackground().m.CustomProfessionTree;
				_event.m.Cultist.getSkills().removeByID(::Legends.Backgrounds.getID(::Legends.Background.Cultist));
				_event.m.Cultist.getSkills().add(bg);
				_event.m.Cultist.getBackground().m.RawDescription = "%name% was, or perhaps still somewhat is, a cultist of Davkul — but now serves a different master. You wonder if they have any regrets behind those lifeless, pallid eyes...";
				_event.m.Cultist.getBackground().buildDescription(true);
				_event.m.Cultist.getBackground().rebuildPerkTree(oldPerkTree);
				_event.m.Cultist.getBackground().rebuildProfessionTree(oldProfessionTree);
				_event.m.Cultist.resetPerks();
				this.List.push(::Legends.EventList.changeMeleeSkill(_event.m.Cultist, 25));
				this.List.push(::Legends.EventList.changeMeleeDefense(_event.m.Cultist, 1));
				this.List.push(::Legends.EventList.changeRangedDefense(_event.m.Cultist, 2));
				this.List.push(::Legends.EventList.changeHitpoints(_event.m.Cultist, 15));
				this.List.push(::Legends.EventList.changeFatigue(_event.m.Cultist, 10));
				this.List.push(::Legends.EventList.changeInitiative(_event.m.Cultist, -35));
				::Legends.Traits.grant(_event.m.Cultist, ::Legends.Trait.LegendRottingFlesh);
				::Legends.Perks.grant(_event.m.Cultist, ::Legends.Perk.LegendZombieBite);
				this.Characters.push(_event.m.Cultist.getImagePath());

				this.List.push({
					id = 16,
					icon = "ui/icons/kills.png",
					text = _event.m.Cultist.getName() + " [color=" + ::Const.UI.Color.NegativeEventValue + "]has been reborn.[/color]"
				});

				this.List.push({
					id = 16,
					icon = "ui/icons/regular_damage.png",
					text = "[color=" + ::Const.UI.Color.PositiveEventValue + "]Your sacrifice has some supernatural strength![/color]"
				});
			}

		});
		this.m.Screens.push({
			ID = "C", //reject cultist gets sad
			Text = "[img]gfx/ui/events/event_39.png[/img]The proposal is too strange for you to consider, plus %cultist% does good work for %companyname% and the ritual would be dangerous. They remain disgruntled, but this will pass.",
			Image = "",
			List = [],
			Characters = [],
			Options = [
				{
					Text = "Let\'s go.",
					getResult = @(_event)0
				}
			],

			function start(_event) {
				this.Characters.push(_event.m.Cultist.getImagePath());
				this.List.push(::Legends.EventList.changeMood(_event.m.Cultist, 1.5, "Was rejected from ascending"));
			}
		});
	}

	function onUpdateScore() {
		if (::Legends.S.oneOf(::World.Assets.getOrigin().getID(), "scenario.legends_necro", "scenario.legends_solo_necro")) {
			return;
		}

		if (::World.getPlayerRoster().getSize() >= ::World.Assets.getBrothersMax()) {
			return;
		}

		local candidates_cultist = ::World.getPlayerRoster().getAll().filter(@(_, _bro)(!::Legends.Traits.has(_bro, ::Legends.Trait.Player) && _bro.getLevel() >= 9 && ::Legends.Backgrounds.has(_bro, ::Legends.Background.Cultist)));
		if (candidates_cultist.len() == 0) {
			return;
		}

		this.m.Cultist = candidates_cultist[::Math.rand(0, candidates_cultist.len() - 1)];
		this.m.Score = 3;
	}

	function onPrepare() {}

	function onPrepareVariables(_vars) {
		_vars.push([
			"cultist",
			this.m.Cultist.getName()
		]);
	}

	function onClear() {
		this.m.Cultist = null;
	}
});
