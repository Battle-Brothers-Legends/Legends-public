::mods_hookExactClass("events/events/sellsword_gets_better_deal_event", function (o) {
	local create = o.create;
	o.create = function () {
		create();
		::Legends.Screens.hook(this, "A", function (_screen) {
			_screen.Text = "[img]gfx/ui/events/event_05.png[/img]While counting inventory, %sellsword% joins your side, mindlessly picking at this sword or that shield. You set your quill pen down and ask what\'s up for the hired blade sure as shit isn\'t here to count anything. The sellsword explains that another company wishes to use the mercenary\'s swordhand - and they\'re willing to pay more. You ask how much and the sellsword holds up hands to count.%SPEECH_ON%They\'re talking %newpay% crowns a day.%SPEECH_OFF% %sellsword%\'s earning %pay% crowns a day with you.";
			_screen.Options[0] = {
				Text = "I see, time to part ways then.",

				function getResult(_event) {
					_event.m.Sellsword.getSkills().onDeath(::Const.FatalityType.None);
					::Legends.addFallen(_event.m.Sellsword, "Got a better paying offer");
					::World.getPlayerRoster().remove(_event.m.Sellsword);
					return 0;
				}
			};
		});
		::Legends.Screens.hook(this, "B", function (_screen) {
			_screen.Text = "[img]gfx/ui/events/event_05.png[/img] You turn around, crossing your arms and jacking a boot against a crate. Staring out across the land, you tell %sellsword% that the company has been through a lot together and everyone, yourself especially, would hate to say farewell. There is a second family here with the %companyname% and that\'s a rare treat in the mercenary world. In other companies there is no guarantee of what may be found. You know, because you\'ve been there. You\'ve been in the sellsword's very shoes, and you took those shoes and walked. And regretted it.\n\nThe sellsword looks at the ground, thinking your words over. Finally the hired blade nods and agrees to stay. You reaffirm that it is definately the right choice. The mercenary turns and taps a quiver of arrows while walking away.%SPEECH_ON%Might want to refill that.%SPEECH_OFF%";
		});
		::Legends.Screens.hook(this, "C", function (_screen) {
			_screen.Text = "[img]gfx/ui/events/event_16.png[/img] You turn around, crossing your arms and jacking a boot against a crate. Staring out across the land, you tell %sellsword% that the company has been through a lot together and everyone, yourself especially, would hate to say farewell. There is a second family here with the  %companyname% and that\'s a rare treat in the mercenary world. In other companies there is no guarantee of what may be found. You know, because you\'ve been there. You\'ve been in the sellsword's very shoes, and you took those shoes and walked. And regretted it.\n\n The sellsword looks at the ground, thinking your words over. Finally the hired blade's head shakes slowly, with pursed lips and a look of \'sorry\'. You argue that it is the wrong choice, but %sellsword%\'s having none of it. The mercenary turns and taps a quiver of arrows while walking away.%SPEECH_ON%Might want to refill that.%SPEECH_OFF%The arrows are a little low, but all you can think about is figuring out how to replace such a good swordhand";
			_screen.start <- function (_event) {
				this.List.push({
					id = 13,
					icon = "ui/icons/kills.png",
					text = _event.m.Sellsword.getName() + " leaves the " + ::World.Assets.getName()
				});
				_event.m.Sellsword.getItems().transferToStash(::World.Assets.getStash());
				_event.m.Sellsword.getSkills().onDeath(::Const.FatalityType.None);
				::Legends.addFallen(_event.m.Sellsword, "Got a better paying offer");
				::World.getPlayerRoster().remove(_event.m.Sellsword);
			};
		});
		::Legends.Screens.hook(this, "D", function (_screen) {
			_screen.Text = "[img]gfx/ui/events/event_04.png[/img] You sigh. %sellsword% nods and starts to leave, but you stop the mercenary. You\'ll pay the amount to stay the move. The %companyname% simply cannot afford to lose a blade like that.";
			_screen.Options[0].Text = "A good sword doesn\'t come cheap.";
		});
	};

	o.onUpdateScore = function () {
		if (::World.Assets.getOrigin().getID() == "scenario.lone_wolf" || ::World.Assets.m.ProfessionEffect.LegendPaymaster > 0) {
			return;
		}

		local candidates = ::World.getPlayerRoster().getAll().filter(@(_, _bro)(!::Legends.Traits.has(_bro, ::Legends.Trait.Player) && ::Legends.Backgrounds.has(_bro, ::Legends.Background.Sellsword) && (_bro.getLevel() >= 4 && _bro.getLevel() <= 9) && (::Time.getVirtualTimeF() - _bro.getHireTime() > ::World.getTime().SecondsPerDay * 25.0) && !_bro.getFlags().has("convincedToStayWithCompany") && !::Legends.Roster.isCultist(_bro)));

		this.m.Sellsword = ::Legends.Array.rand(candidates);
		if (this.m.Sellsword != null) {
			this.m.Amount = ::Math.rand(5, 15);
			this.m.OldPay = this.m.Sellsword.getDailyCost();
			this.m.Score = candidates.len() * 10;
		}
	};
});
