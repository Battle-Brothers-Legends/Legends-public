::mods_hookExactClass("events/events/dlc6/crisis/holywar_ill_southerners_event", function (o) {
	local create = o.create;
	o.create = function () {
		create();
		foreach (s in this.m.Screens) {
			if (s.ID == "B") {
				s.start <- function (_event) {
					local amount = ::Math.rand(10, 20);
					::World.Assets.addArmorParts(amount);
					this.List.push({
						id = 10,
						icon = "ui/icons/asset_supplies.png",
						text = "You gain [color=%positiveEvent%]+" + amount + "[/color] Tools and Supplies."
					});

					foreach (nonCultist in ::World.getPlayerRoster().getAll().filter(@(_, _bro) (!::Legends.Roster.isCultist(_bro)))) {
						if (nonCultist.getEthnicity() == 1 && ::Math.rand(1, 100) <= 66) {
							this.List.push(::Legends.EventList.changeMood(nonCultist, 1.0, "Approved of your decision to end the suffering of fellow Gilded"));
						} else if (nonCultist.getEthnicity() == 0 && ::Math.rand(1, 100) <= 66) {
							this.List.push(::Legends.EventList.changeMood(nonCultist, -0.75, "Disliked that you ended the suffering of southern invaders"));
						}
					}
				};
			}
		}
	};
});
