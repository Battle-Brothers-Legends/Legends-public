::mods_hookExactClass("events/events/dlc4/cultist_origin_hood_event", function (o) {
	local create = o.create;
	o.create = function () {
		create();
		foreach (s in this.m.Screens) {
			if (s.ID == "A") {
				s.Text = "[img]gfx/ui/events/event_03.png[/img]{%randomcultist%, one your followers, enters your tent and then just as soon leaves. You stand to see where the\'ve gone, but come to find a leather half-helm sitting atop your table. The leather is stitched with hairs of unknown origin and pinched together by what look like hooks and fingernails. The holes of the helm are a pitch black, and you get the sense that even if you filled them the darkness would never depart. It is then, staring into those emptied sockets, that you know something is staring back. You nod approvingly.}";
				s.start <- function (_event) {
					this.Characters.push(_event.m.Tailor.getImagePath());
					local stash = ::World.Assets.getStash().getItems();

					foreach (i, item in stash) {
						if (item != null && ::Legends.S.oneOf(item.getID(), "armor.head.hood", "armor.head.aketon_cap", "armor.head.open_leather_cap", "armor.head.full_aketon_cap", "armor.head.full_leather_cap")) {
							stash[i] = null;
							this.List.push({
								id = 10,
								icon = "ui/items/" + item.getIcon(),
								text = "You lose " + item.getName()
							});
							break;
						}
					}

					this.List.push(::Legends.EventList.addItems([::Legends.Items.pickHelmet([[1, ::Legends.Helmet.Standard.cultist_leather_hood]])], ::World.Assets.getStash()));
				};
			}
		}
	};

	o.onUpdateScore = function () {
		if (::World.Assets.getOrigin().getID() != "scenario.cultists") {
			return;
		}

		this.m.Tailor = ::Legends.Array.rand(::World.getPlayerRoster().getAll().filter(@(_, _bro) (::Legends.Roster.isCultist(_bro))));
		local numItems = ::World.Assets.getStash().getItems().filter(@(_, _item) (_item != null && ::Legends.S.oneOf(_item.getID(), "armor.head.hood", "armor.head.aketon_cap", "armor.head.open_leather_cap", "armor.head.full_aketon_cap", "armor.head.full_leather_cap"))).len();

		if (this.m.Tailor != null) {
			this.m.Score = numItems * 5;
		}
	};
});
