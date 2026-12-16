::mods_hookExactClass("events/events/dlc8/brawler_throw_fight_event", function (o) {
	local create = o.create;
	o.create = function () {
		create();
		::Legends.Screens.hook(this, "A", function (_screen) {
			_screen.Text = "[img]gfx/ui/events/event_51.png[/img]{Without giving you any heads up, it appears that %brawler% the brawler entered a fighting tournament on %their_brawler% own accord, and %they're_brawler% already made it all the way to the final match. %They_brawler% has so easily smashed all %their_brawler% opposition in the first round that %they_brawler% is the heavy favorite to win it all.\n\nHowever, a few very powerful betting brokers are upset that %brawler% has already caused them to lose a ton of money. Knowing that %they_brawler% is with you, they have asked that you tell %brawler% to take a fall and throw the match. In return, you\'ll get a percentage of their winnings, which will no doubt be quite substantial...}";
			_screen.Options[1].Text = "%They're_brawler% not taking a fall.";
		});
		::Legends.Screens.hook(this, "B", function (_screen) {
			_screen.Text = "[img]gfx/ui/events/event_06.png[/img]{You order %brawler% to take a fall. As expected, %they_brawler% resists the idea, but you remind %them_brawler% that you are captain to the company, and while brawling is %their_brawler% business, the fact a third party entered into business with you makes the brawler\'s business your business. %They_brawler% sighs and nods.\n\nWhen the fight occurs, %brawler%, as instructed, takes a few hits then \'sells\' a knockout, spinning away from a weak jab. The crowd roars and the underdog cheers and runs around the fighting pit with %their_brawler% hands raised. After the fight, the betting brokers come and give you %reward% crowns for the fall. One looks over at %brawler%.%SPEECH_ON%Gods damned, %person_brawler%, you could have spurred a riot if anyone had been paying attention. You should look into theater training, cause that winning punch wouldn\'t have harelipped a whore. Next time wait for a cross or solid hook would ya?%SPEECH_OFF%The brawler laughs, but it is forced. %They_brawler% has humiliated %themselves_brawler% for a few crowns. Somewhere in %townname% you can hear the townspeople cheering the other fighter\'s name.}";
			_screen.Options[0].Text = "%They_brawler%\'ll get over it";
			_screen.start = function (_event) {
				this.Characters.push(_event.m.Brawler.getImagePath());
				this.List.extend([
					::Legends.EventList.changeMoney(400),
					::Legends.EventList.changeMood(_event.m.Brawler, -0.5, "Was told to throw a fight"),
					::Legends.EventList.changeMood(_event.m.Brawler, -2.0, "Lost a fighting tournament")
				]);
			}
		});
		::Legends.Screens.hook(this, "C", function (_screen) {
			_screen.Text = "[img]gfx/ui/events/event_06.png[/img]{You order %brawler% to take a fall. As expected, %they_brawler% resists the idea, but you remind %them_brawler% that you are captain to the company, and while brawling is %their_brawler% business, the fact a third party entered into business with you makes the brawler\'s business your business. %They_brawler% sighs and nods.\n\nWhen the fight occurs, %brawler% does as instructed and goes down to a single punch. %They_brawler% stares at you from the floor of the fighting pit, and you see a fire in %their_brawler% eyes. You tell %them_brawler% to stay down, but instead %they_brawler% gets up and promptly destroys the other fighter with a flurry of hooks and uppercuts. %They_brawler% wins the fight and is carried out of the arena by the crowd. You try and hurry after them and see where %they_brawler% went, only to find %them_brawler% in an alleyway beaten to a pulp. %They_brawler% grins up at you.%SPEECH_ON%Them bettin\' brokers weren\'t happy, but fark them. They shoulda bet on my pride.%SPEECH_OFF%%They_brawler% falls unconscious.}";
		});
		::Legends.Screens.hook(this, "D", function (_screen) {
			_screen.Text = "[img]gfx/ui/events/event_06.png[/img]{You tell the gambling brokers that %brawler% will fight however %they_brawler% pleases. The brokers, not wanting to cross paths with a sellsword, do not argue the issue any further. They simply leave before you can even bet on your own %person_brawler%. Now knowing there is a fight, though, you go and watch as %brawler% completely smashes down %townname%\'s best brawler. The beatdown was so obviously going to happen that everyone bet on %brawler% and there\'s a run on the gambling brokers. Fights break out and some betters and brokers start smashing each other. There\'s no money made out of the fight, but %brawler% is elated to be the champion of %townname%.}";
			_screen.start = function (_event) {
				this.Characters.push(_event.m.Brawler.getImagePath());
				this.List.extend([
					::Legends.EventList.changeResolve(_event.m.Brawler, ::Math.rand(2, 4)),
					::Legends.EventList.changeInitiative(_event.m.Brawler, ::Math.rand(2, 4)),
					::Legends.EventList.changeMeleeSkill(_event.m.Brawler, ::Math.rand(1, 3)),
					::Legends.EventList.changeMeleeDefense(_event.m.Brawler, ::Math.rand(1, 3)),
					::Legends.EventList.changeMood(_event.m.Brawler, 0.5, "Was allowed to fight on %their_brawler% own terms", _event),
					::Legends.EventList.changeMood(_event.m.Brawler, 2.0, "Handily won a fighting tournament")
				]);
			}
		});
		::Legends.Screens.hook(this, "E", function (_screen) {
			_screen.Text = "[img]gfx/ui/events/event_06.png[/img]{You tell the gambling brokers that %brawler% will fight however %they_brawler% pleases. Not wanting to get tangled up with a mercenary captain, they simply nod and back off. As expected, %brawler% wins the fight and it is not even close. %They're_brawler% the talk of %townname% and you let %them_brawler% go celebrate with the peasants. A few hours pass, though, and you realize you haven\'t seen %them_brawler% in awhile. You venture into town to find %them_brawler% in an alley with smashed knees, %their_brawler% lead hand has been hammered to a pulp, and %their_brawler% eyes are swollen shut. You shout out to %them_brawler% and run over. %They_brawler% picks %their_brawler% head up off the ground.%SPEECH_ON%Captain? Ayy captain, good to hear your voice. Don\'t worry about me. It was worth it.%SPEECH_OFF%%They_brawler% passes out. You carry %them_brawler% back to the company and consider hunting down the brokers, but you know that they wouldn\'t have done such a thing without first preparing to get the hells out of town afterward.}";
			_screen.start = function (_event) {
				this.Characters.push(_event.m.Brawler.getImagePath());
				this.List.extend([
					::Legends.EventList.addInjury(_event.m.Brawler, ::Const.Injury.Concussion),
					::Legends.EventList.addInjury(_event.m.Brawler, {
						ID = "injury.broken_knee",
						Threshold = 0.0,
						Script = "injury_permanent/broken_knee_injury"
					}),
					::Legends.EventList.changeInitiative(_event.m.Brawler, ::Math.rand(2, 4)),
					::Legends.EventList.changeMeleeSkill(_event.m.Brawler, ::Math.rand(1, 3)),
					::Legends.EventList.changeMood(_event.m.Brawler, 0.5, "Was allowed to fight on %their_brawler% own terms", _event),
					::Legends.EventList.changeMood(_event.m.Brawler, 2.0, "Handily won a fighting tournament")
				]);
			}
		});
		::Legends.Screens.hook(this, "F", function (_screen) {
			_screen.Text = "[img]gfx/ui/events/event_06.png[/img]{You tell the gambling brokers that %brawler% will fight however %they_brawler% pleases. The brokers, not wanting to cross paths with a sellsword, do not argue the issue any further. They simply leave before you can even bet on your own %person_brawler%. Now knowing there is a fight, though, you attend the fight. %brawler% starts the bout throwing hooks left and right with zero regard for %their_brawler% opponent\'s skill. Without a single jab to set it up, %their_brawler% opponent shells up and then screams and throws one desperate hook and %brawler%\'s head twists on a swivel, and %they_brawler% falls to the ground unconscious. The crowd goes wild, at least those who didn\'t just lose a pile of crowns. One of the bettors walks over to you as %they_brawler% counts %their_brawler% money. %They_brawler% grins.%SPEECH_ON%Best go fetch yer boy.%SPEECH_OFF%}";
			_screen.start = function (_event) {
				this.Characters.push(_event.m.Brawler.getImagePath());
				this.List.extend([
					::Legends.EventList.addInjury(_event.m.Brawler, ::Const.Injury.Concussion),
					::Legends.EventList.changeMood(_event.m.Brawler, 0.5, "Was allowed to fight on %their_brawler% own terms", _event),
					::Legends.EventList.changeMood(_event.m.Brawler, -2.0, "Got badly beaten in a fighting tournament")
				]);
			}
		});
		::Legends.Screens.hook(this, "G", function (_screen) {
			_screen.Text = "[img]gfx/ui/events/event_64.png[/img]{You shock both parties with an announcement that %brawler% won\'t be fighting at all. The brokers wipe their brows and sigh. They\'ve lost a great deal of money, but at least now there\'s some vague reason to stop the bleeding. As for %brawler%, %they_brawler% is wildly upset with your decision. You explain to %them_brawler% that the %companyname% needs all its fighters in the best shape for actual mercenary work. You can\'t risk %their_brawler% health in some bodunk championship brawl.}";
		});
	}
});
