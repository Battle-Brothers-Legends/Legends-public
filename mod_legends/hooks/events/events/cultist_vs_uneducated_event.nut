::mods_hookExactClass("events/events/cultist_vs_uneducated_event", function (o) {
	local create = o.create;
	o.create = function () {
		create();
		::Legends.Screens.hook(this, "B", function (_screen) {
			_screen.start <- function (_event) {
				this.Characters.push(_event.m.Cultist.getImagePath());
				this.Characters.push(_event.m.Uneducated.getImagePath());

				_event.m.Uneducated.getBackground().Convert();
				_event.m.Uneducated.getBackground().m.RawDescription += " " + _event.m.Cultist.getName() + " helped " + _event.m.Uneducated.getName() + " see the darkness.";
				_event.m.Uneducated.getBackground().buildDescription(true);
				_event.m.Uneducated.getSkills().update();
				//set relations
				this.List = [
					{
						id = 13,
						icon = _event.m.Uneducated.getBackground().getIcon(),
						text = _event.m.Uneducated.getName() + " has been converted to a Cultist"
					}
				];

				this.List.push(::Legends.EventList.changeMoralReputation(-1));
				this.List.push(::Legends.EventList.changeResolve(_event.m.Cultist, 2));
			};
		});
		::Legends.Screens.hook(this, "C", function (_screen) {
			local start = _screen.start;
			_screen.start <- function (_event) {
				this.List.push(::Legends.EventList.changeMoralReputation(2));
				start(_event);
			};
		});
	};

	o.onUpdateScore = function () {
		if (::Legends.S.oneOf(::World.Assets.getOrigin().getID(), "scenario.cultists", "scenario.legends_necro")) {
			return;
		}

		local brothers = ::World.getPlayerRoster().getAll();
		if (brothers.len() < 4) {
			return;
		}

		local eligibleBros = brothers.filter(@(_, _bro) (!_bro.getFlags().get("IsSpecial") && !_bro.getFlags().get("IsPlayerCharacter") && !::Legends.Backgrounds.hasAny(_bro, ::Legends.Background.Slave, ::Legends.Background.LegendBerserker, ::Legends.Background.LegendCommanderBerserker, ::Legends.Background.LegendPuppet, ::Legends.Background.LegendDonkey)));

		local cultist_candidates = eligibleBros.filter(@(_, _bro) (::Legends.Roster.isCultist(_bro)));
		this.m.Cultist = ::Legends.Array.rand(cultist_candidates);
		this.m.Uneducated = ::Legends.Array.rand(eligibleBros.filter(@(_, _bro) (!::Legends.Roster.isCultist(_bro)
			&& (::Legends.Traits.has(_bro, ::Legends.Trait.Dumb) || _bro.getSkills().hasSkill("injury.brain_damage") || (!::Legends.Traits.has(_bro, ::Legends.Trait.Bright) && !_bro.getBackground().isBackgroundType(::Const.BackgroundType.Noble | ::Const.BackgroundType.Educated) && _bro.getBackground().isBackgroundType(::Const.BackgroundType.Lowborn))))));

		if (this.m.Uneducated != null) {
			this.m.Score = cultist_candidates.len() * 5;
		}
	};
});
