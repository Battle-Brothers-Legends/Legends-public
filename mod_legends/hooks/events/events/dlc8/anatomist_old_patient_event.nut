::mods_hookExactClass("events/events/dlc8/anatomist_old_patient_event", function (o) {
	local create = o.create;
	o.create = function () {
		create();
		::Legends.Screens.hook(this, "A", function (_screen) {
			_screen.Text = "[img]gfx/ui/events/event_77.png[/img]%townname%\'s denizens have mostly looked upon you and the anatomists as though you were wayward devils. But out of the blue, a man comes down off his porch and strides across the road toward %anatomist% the anatomist, carrying with him an upright posture, swinging gait, and a fat grin. He grabs the anatomist by the hand and starts vigorously shaking it.%SPEECH_ON%Shitfire, I\'d figured you\'d be back one of these days! You don\'t recognize me? You done come by this way years ago, many years ago, we both looked a fair bit younger then. I had that fat sack on m\'back that you cut out, and my whole life\'s been much better since! Hells, gimme one second, don\'t you move a muscle I\'ll be right back!%SPEECH_OFF%The man quickly returns to his home. You look at %anatomist% who remarks that %they_anatomist% remembers the man: he had a giant tumor growing on his spine, and the anatomist in %their_anatomist% younger days had successfully cut it out using tongs, shearing blades, and a good number of rags. %They_anatomist% laments that %they_anatomist% did not keep the fleshy mass for study, but that %they_anatomist% was a different sort of physician in those days. The man returns with a weapon which he holds out.%SPEECH_ON%Once I was of good health, I took to the fightin\' fields. Was pretty good at it, too, but you know, lives change, and keep on changing. I\'d seen you with this sellsword here so I suppose it had done changed for you as well. Please, take it.%SPEECH_OFF%The second the anatomist hesitates, you take the weapon yourself, lest the charitable opportunity be shortlived. You thank the man. He shakes %anatomist%\'s hands again, then bids goodbye. The anatomist stares at him as he departs.%SPEECH_ON%We could experiment on him, now that I fully recollect my knowledge of him. That mass from his back is likely to return, I could perhaps...just...open him up and take a look...%SPEECH_OFF%You stop the anatomist from fancying any dissecting of the local laity and get back on the road.";
			_screen.start = function (_event) {
				this.List.extend(::Legends.EventList.addItems([
					::Legends.Items.pickItem([
						[1, "weapons/arming_sword"],
						[1, "weapons/winged_mace"],
						[1, "weapons/warhammer"],
						[1, "weapons/fighting_spear"],
						[1, "weapons/fighting_axe"],
						[1, "weapons/military_cleaver"],
					], "scripts/items/")
				], ::World.Assets.getStash()));

				if (::Math.rand(1, 100) <= 75) {
					::Legends.EventList.changeMood(_event.m.Anatomist, 0.75, "Saw living proof that %their_anatomist% past work was successful", _event);
				} else {
					::Legends.EventList.changeMood(_event.m.Anatomist, 0.5, "An old patient thanked %them_anatomist% for %their_anatomist% medical help", _event);
				}
				this.Characters.push(_event.m.Anatomist.getImagePath());
			}
		});
	}
});
