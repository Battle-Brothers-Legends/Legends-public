this.legends_necromancer_origins_grave_recruit_event <- this.inherit("scripts/events/event", {
	m = {
		Dude = null
	},

	function create() {
		this.m.ID = "event.legends_necromancer_origins_grave_recruit";
		this.m.Title = "Near the mass grave...";
		this.m.Cooldown = 20.0 * ::World.getTime().SecondsPerDay;
		this.m.Screens.push({
			ID = "A",
			Text = "[img]gfx/ui/events/event_132.png[/img]{While on the road, you notice a corpse face first in the dirt. After some time another appears. Then another — and another. The decaying human breadcrumbs culminate into a large battlefield boasting a hastily dug pit filled with corpses, presumably not the victor\'s... \n\n...if indeed there was one. \n\nCircling the site the battle appeared to be recent, some corpses are remarkably fresh in what appears to be a mix between an ambush, a counter ambush and a third party that was in the wrong place at the wrong time.}",
			Image = "",
			List = [],
			Characters = [],
			Options = [
				{
					Text = "Try to raise something.",
					getResult = @(_event)"B"
				},
				{
					Text = "Loot the battlefield.",
					getResult = @(_event)"C"
				}
			],

			function start(_event) {}

		});
		this.m.Screens.push({
			ID = "B",
			Text = "[img]gfx/ui/events/event_29.png[/img]{Seeing opportunity, a ritual is performed — and you manage to pull a new recruit from the grip of death before they became a mindless thrall to another. You looked deep into them, and name them %joiner%.}",
			Image = "",
			List = [],
			Characters = [],
			Options = [
				{
					Text = "Time to dress you up nicely!",
					function getResult(_event) {
						::World.getPlayerRoster().add(_event.m.Dude);
						::World.getTemporaryRoster().clear();
						_event.m.Dude.onHired();
						_event.m.Dude = null;
						return 0;
					}
				}
			],

			function start(_event) {
				local roster = ::World.getTemporaryRoster();
				_event.m.Dude = roster.create("scripts/entity/tactical/player");
				_event.m.Dude.getFlags().add("PlayerZombie");
				_event.m.Dude.getFlags().add("undead");
				_event.m.Dude.getFlags().add("zombie_minion");
				_event.m.Dude.setStartValuesEx(::Const.CharacterBackgroundsRandomForUndead);
				_event.m.Dude.getBackground().m.RawDescription = "You pulled this minion from a mass grave. You know little about who they once were — nor do you care.";
				_event.m.Dude.getBackground().buildDescription(true);
				::Legends.Traits.grant(_event.m.Dude, ::Legends.Trait.LegendRottingFlesh);
				::Legends.Perks.grant(_event.m.Dude, ::Legends.Perk.LegendZombieBite);
				this.Characters.push(_event.m.Dude.getImagePath());
				this.List.push({
					id = 16,
					icon = "ui/icons/special.png",
					text = "[color=" + ::Const.UI.Color.NegativeEventValue + "]Your reputation with everyone has decreased slightly[/color]"
				});

				this.List.push({
					id = 16,
					icon = "ui/icons/special.png",
					text = "[color=" + ::Const.UI.Color.PositiveEventValue + "]Your reputation with the undead has increased slightly[/color]"
				});

				local nobles = ::World.FactionManager.getFactionsOfType(::Const.FactionType.NobleHouse);
				local settlement = ::World.FactionManager.getFactionsOfType(::Const.FactionType.Settlement);
				local oriental = ::World.FactionManager.getFactionsOfType(::Const.FactionType.OrientalCityState);
				local undead = ::World.FactionManager.getFactionsOfType(::Const.FactionType.Undead);

				foreach (n in nobles) {
					n.addPlayerRelation(-5.0, "Became a greater threat");
				}
				foreach (n in settlement) {
					n.addPlayerRelation(-10.0, "Became a greater threat");
				}
				foreach (n in oriental) {
					n.addPlayerRelation(-5.0, "Became a greater threat");
				}
				foreach (n in undead) {
					n.addPlayerRelation(20.0, "You should not see this");
				}
			}
		});
		this.m.Screens.push({
			ID = "C",
			Text = "[img]gfx/ui/events/event_22.png[/img]{You move on, but not without alleviating the dead of their worldly possessions...}",
			Image = "",
			List = [],
			Characters = [],
			Options = [
				{
					Text = "We shouldn\'t draw attention to ourselves.",
					getResult = @(_event)0
				}
			],

			function start(_event) {
				this.List.push(::Legends.EventList.changeMoney(::Math.rand(18, 628)));
			}

		});
	}

	function onUpdateScore() {
		if (::Legends.S.oneOf(::World.Assets.getOrigin().getID(), "scenario.legends_necro", "scenario.legends_necromancer")) {
			return;
		}

		if (::World.getPlayerRoster().getSize() >= ::World.Assets.getBrothersMax()) {
			return;
		}

		if (::World.getPlayerRoster().getAll().filter(@(_, _bro)(_bro.getFlags().has("PlayerZombie"))).len() == 0) {
			return;
		}

		if (::World.EntityManager.getLocations().filter(@(_, _loc)(_loc.getTypeID() == "location.undead_mass_grave" && _loc.getTile().getDistanceTo(::World.State.getPlayer().getTile()) < 5)).len() == 0) {
			return;
		}

		this.m.Score = 15;
	}

	function onPrepare() {}

	function onPrepareVariables(_vars) {
		_vars.push([
			"joiner",
			this.m.Dude.getName()
		]);
	}

	function onClear() {
		this.m.Dude = null;
	}
});
