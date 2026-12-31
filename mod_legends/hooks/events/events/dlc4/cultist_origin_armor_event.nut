::mods_hookExactClass("events/events/dlc4/cultist_origin_armor_event", function (o) {
	local create = o.create;
	o.create = function () {
		create();
		foreach (s in this.m.Screens) {
			if (s.ID == "A") {
				s.Text = "[img]gfx/ui/events/event_03.png[/img]{An urgency takes %randomcultist%,  who stands, leaves the party\'s campfire, strides across the campground and retires to a tent. It is there that you see %randomcultist% at work, a silhouette and shadows moving frenetically. And there\'s more than just %randomcultist% in there: curves of unknown come and go beside, reaching up in poles of black, tendrils of darkness, whipping and flailing to match the energy of the faithful\'s own procession. And then it is done, a silhouette falling forward before yanking something to the light.\n\n %randomcultist% leaves the tent with the sort of hurry with which it was entered, but this time with a piece of leather chest armor in hand. %randomcultist% drops it to the ground.%SPEECH_ON%He awaits us all, brethren.%SPEECH_OFF%The chest armor is patterned with unique cuts which are arranged in strips that, to the unbelieving eye, would be meaningless. To you, it is but a language of Davkul.}";
				s.start <- function (_event) {
					this.Characters.push(_event.m.Tailor.getImagePath());
					local stash = ::World.Assets.getStash().getItems();

					foreach (i, item in stash) {
						if (item != null && ::Legends.S.oneOf(item.getID(), "armor.body.padded_leather", "armor.body.quilted_aketon", "armor.body.rugged_surcoat", "armor.body.thick_tunic", "armor.body.blotched_gambeson")) {
							stash[i] = null;
							this.List.push({
								id = 10,
								icon = "ui/items/" + item.getIcon(),
								text = "You lose " + item.getName()
							});
							break;
						}
					}

					this.List.push(::Legends.EventList.addItems([::Legends.Items.pickArmor([[1, ::Legends.Armor.Standard.cultist_leather_robe]])], ::World.Assets.getStash()));
				};
			}
		}
	};

	o.onUpdateScore = function () {
		if (::World.Assets.getOrigin().getID() != "scenario.cultists") {
			return;
		}

		this.m.Tailor = ::Legends.Array.rand(::World.getPlayerRoster().getAll().filter(@(_, _bro) (::Legends.Roster.isCultist(_bro))));
		local numItems = ::World.Assets.getStash().getItems().filter(@(_, _item) (_item != null && ::Legends.S.oneOf(_item.getID(), "armor.body.padded_leather", "armor.body.quilted_aketon", "armor.body.rugged_surcoat", "armor.body.thick_tunic", "armor.body.blotched_gambeson"))).len();

		if (this.m.Tailor != null) {
			this.m.Score = numItems * 5;
		}
	};
});
