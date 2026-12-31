::mods_hookExactClass("events/events/cultist_finale_event", function (o) {
	local create = o.create;
	o.create = function () {
		create();
		foreach (s in this.m.Screens) {
			if (s.ID == "C") {
				s.start <- function (_event) {
					this.Characters.push(_event.m.Sacrifice.getImagePath());
					local dead = _event.m.Sacrifice;
					::Legends.addFallen(dead, "Sacrificed to Davkul");
					this.List.push({
						id = 13,
						icon = "ui/icons/kills.png",
						text = _event.m.Sacrifice.getName() + " has died"
					});
					this.List.push(::Legends.EventList.changeMoralReputation(-10));
					_event.m.Sacrifice.getItems().transferToStash(::World.Assets.getStash());
					_event.m.Sacrifice.getSkills().onDeath(::Const.FatalityType.None);
					::World.getPlayerRoster().remove(_event.m.Sacrifice);
					::Legends.Professions.recalculateAllProfessions();
					::World.Assets.getStash().makeEmptySlots(1);

					local item = this.new("scripts/items/legend_armor/legendary/legend_davkul_armor");
					item.m.Description = "A grisly aspect of Davkul, an ancient power not from this world, and the last remnants of " + _event.m.Sacrifice.getName() + " from whose body it has been fashioned. It shall never break, but instead keep regrowing its scarred skin on the spot.";
					this.List.push(::Legends.EventList.addItems([item], ::World.Assets.getStash()));
					foreach (cultist in ::World.getPlayerRoster().getAll().filter(@(_, _bro) (::Legends.Roster.isCultist(_bro) || ::Legends.Backgrounds.hasAny(_bro, ::Legends.Background.LegendCommanderNecromancer, ::Legends.Background.LegendVala, ::Legends.Background.LegendSeer, ::Legends.Background.LegendDonkey)))) {
						this.List.push(::Legends.EventList.changeMood(cultist, 2.0, "Appeased Davkul"));
					}
					foreach (nonCultist in ::World.getPlayerRoster().getAll().filter(@(_, _bro) (!::Legends.Roster.isCultist(_bro) && !::Legends.Backgrounds.hasAny(_bro, ::Legends.Background.LegendCommanderNecromancer, ::Legends.Background.LegendVala, ::Legends.Background.LegendSeer, ::Legends.Background.LegendDonkey)))) {
						this.List.push(::Legends.EventList.changeMood(nonCultist, -3.0, "Horrified by the death of " + _event.m.Sacrifice.getName()));
					}
				};
			}
			if (s.ID == "D") {
				s.start <- function (_event) {
					this.Characters.push(_event.m.Cultist.getImagePath());
					foreach (cultist in ::World.getPlayerRoster().getAll().filter(@(_, _bro) (::Legends.Roster.isCultist(_bro)))) {
						this.List.push(::Legends.EventList.changeMood(cultist, -2.0, "Was denied the chance to appease Davkul"));
					}
				};
			}
		}
	};

	o.onUpdateScore = function () {
		if (::World.getTime().IsDaytime || ::World.getTime().Days <= 200 || ::World.Assets.getOrigin().getID() == "scenario.cultists" || !::World.Assets.getStash().hasEmptySlot()) {
			return;
		}

		local brothers = ::World.getPlayerRoster().getAll();
		if (brothers.len() < 12) {
			return;
		}

		local cultist_candidates = brothers.filter(@(_, _bro) ::Legends.Roster.isCultist(_bro));
		foreach (cultist in cultist_candidates.filter(@(_, _bro) (::Legends.Backgrounds.has(_bro, ::Legends.Background.Cultist)))) {
			// This requires a Cultist, that isn't a convert.
			if ((this.m.Cultist == null || cultist.getLevel() > this.m.Cultist.getLevel())) {
				this.m.Cultist = cultist;
			}
		}

		this.m.Sacrifice = ::Legends.Array.rand(brothers.filter(@(_, _bro) (!::Legends.Roster.isCultist(_bro) && _bro.getLevel() >= ::Const.XP.MaxLevelWithPerkpoints && !::Legends.Traits.has(_bro, ::Legends.Trait.Player) && !_bro.getFlags().get("IsPlayerCharacter"))));

		if (cultist_candidates.len() <= 5 || this.m.Cultist == null || this.m.Cultist.getLevel() < ::Const.XP.MaxLevelWithPerkpoints || this.m.Sacrifice == null) {
			return;
		}

		this.m.Score = 3;
	};
});
