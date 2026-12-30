::mods_hookExactClass("contracts/contracts/patrol_contract", function (o) {
	local create = o.create;
	o.create = function () {
		create();
		this.m.Name = "Patrol Duty";
		this.m.DescriptionTemplates = [
			"Hiring mercenaries to protect the roads is a costly business, but it appears %s has been left with little choice.",
			"While the presence of sellswords may deter banditry and ensure safe passage along the roads, such services come at a premium.",
			"Banditry and highway robbery in their lands makes the nobility look weak, thus making fighting patrols a reliable repeat contract.",
			"As rumors of bandit gangs plundering the trade routes to %s spread, the need for vigilant patrols becomes paramount.",
			"With merchants hesitant to travel to %s due to the growing threat of banditry, the nobility needs to be seen doing something to restore confidence.",
			"Amidst escalating reports of bandit attacks and caravan ambushes, the imperative to patrol the roads becomes undeniable.",
			"Whilst neither glamorous or especially exciting work, it feels undeniably good to be paid for just plodding about.",
			"Getting paid to walk the lads about for a few days might just be the best deal of the year.",
		];
	};

	o.formatDescription <- function () {
		local r = ::Legends.Array.rand(this.m.DescriptionTemplates);

		if (r.find("%") != null) {
			if (this.getFaction() != null) {
				r = this.format(r, ::Legends.Text.highlightForLightBackground(::World.FactionManager.getFaction(this.getFaction()).getName()));
			};
		}

		this.m.Description = r;
	};

	o.addKillCount = function (_actor, _killer) {
		if (_killer != null && _killer.getFaction() != ::Const.Faction.Player && _killer.getFaction() != ::Const.Faction.PlayerAnimals) {
			return;
		}

		if (this.m.Flags.get("HeadsCollected") >= this.m.Payment.MaxCount) {
			return;
		}

		if (_actor.getXPValue() == 0) {
			return;
		}

		if (_actor.getType() == ::Const.EntityType.GoblinWolfrider || _actor.getType() == ::Const.EntityType.Wardog || _actor.getType() == ::Const.EntityType.Warhound || _actor.getType() == ::Const.EntityType.SpiderEggs || _actor.getFlags().has("tail")) {
			return;
		}

		if (!_actor.isAlliedWithPlayer() && !_actor.isAlliedWith(this.m.Faction) && !_actor.isResurrected()) {
			this.m.Flags.set("HeadsCollected", this.m.Flags.get("HeadsCollected") + 1);
		}
	};

	local createScreens = o.createScreens;
	o.createScreens = function () {
		createScreens();
		foreach (s in this.m.Screens) {
			if (s.ID == "Task") {
				s.Title = this.m.Name;
				s.Text = "[img]gfx/ui/events/event_45.png[/img]{%employer% offers a stern hand to one of %their_employer% chairs. You take a seat.%SPEECH_ON%The region is not safe. Traders are complaining about brigands and other threats along the road.%SPEECH_OFF%%They_employer% looks down, massaging %their_employer% temples.%SPEECH_ON%As all my men are currently tied up, I need you to patrol the area. Travel to %location1%, continue to %location2% and then return here within %days% days. If you encounter any threats, make sure to take care of them. I won\'t be paying you for a stroll through the woods, mercenary. Payment will be granted per head you bring me.%SPEECH_OFF% | %employer%\'s crooning over a map, %their_employer% eyes darting like that of a hawk over a field of scurrying mice. %They_employer% seems unable to focus.%SPEECH_ON%All over the place, that\'s where my men are. Here. There. Over there. This part of the map? Doesn\'t even have a name, but they\'re there, too. Where they\'re not is here, and here. And that\'s where you come in, mercenary.%SPEECH_OFF%%They_employer% pauses to look up at you.%SPEECH_ON%I need you to patrol the territories to %location1% and then to %location2%. Kill anything or anyone that thinks the road belongs to them. I\'m sure you know that type. But I\'m not paying you to take a walk, sellsword. Bring me every head you collect within %days% days and I\'ll pay you for each.%SPEECH_OFF% | %employer% takes a swig of wine and burps. %They_employer% seems rather annoyed.%SPEECH_ON%I don\'t ordinarily ask mercenaries to do patrols for me, but most of my men are currently tied up elsewhere. It\'s a pretty simple task: just go to %location1% then to %location2%, then return here within %days% days. Along the way, slay every man or beast that\'d be a danger to the people of these lands. But do be sure to collect their heads: I\'ll be paying you by the trophy, not by how many miles you walked.%SPEECH_OFF% | %employer% grins slyly.%SPEECH_ON%What say I give you a task where you\'re not paid just for doing it, but paid for how many heads you can collect? Does that prospect interest you? Because right now I need the lands to %location1% and %location2% patrolled. You take a stroll, kill things here and there, and then return to me within %days% days with whatever heads you\'ve collected.\n\nI will pay you for those you kill. Let me know what you think.%SPEECH_OFF% | %employer% puts a finger to a map.%SPEECH_ON%I need you to go here.%SPEECH_OFF%%They_employer% trails the finger to another location.%SPEECH_ON%And then to here. One long patrol. You kill anything that thinks it owns the roads that doesn\'t carry the %noblehousename% name. Do be sure to take their heads, though. I will not be paying you to take a vacation. I\'ll be paying you for each trophy you bring me on your return within %days% days.%SPEECH_OFF%}";
			}
			if (s.ID == "CrucifiedA") {
				s.Text = "[img]gfx/ui/events/event_02.png[/img]%randombrother% comes back to you with a scouting report.%SPEECH_ON%Some burned hamlets. A dead man cut in half at the belly. Legs missing. His dog was just laying there. Wouldn\'t leave. Couldn\'t coax it nowhere. Found a dead donkey up in some trees. The hawing end had a spear sticking out of it.%SPEECH_OFF%%They_randombrother% pauses, thinks, then snaps %their_randombrother% fingers.%SPEECH_ON%Oh! Almost forgot. There\'s a crucified man down the other side of that hill yonder. He was alive. Doing a bunch of screaming, but I stayed clear. A stranger\'s pain is tricky business.%SPEECH_OFF%";
			}
			if (s.ID == "CrucifiedF") {
				foreach (option in s.Options) {
					option.Text = "Rest in peace. (Increase Moral Reputation)";
				}
				s.start <- function () {
					local brothers = ::World.getPlayerRoster().getAll();

					foreach (bro in brothers.filter(@(_, _bro) (_bro.getBackground().isBackgroundType(::Const.BackgroundType.OffendedByViolence | ::Const.BackgroundType.Combat)))) {
						::Legends.EventList.changeMood(bro, -0.5, "You let a crucified man die a slow death");
					}
				};
			}
			if (s.ID == "Success2") {
				s.Text = "[img]gfx/ui/events/event_45.png[/img]{%location2% is just where it was said to be. You have the men go for some rest and recuperation while you plan out the last leg of the patrol. | The patrol takes you to %location2% which receives you with the same guff and suspicion a mercenary is met with anywhere. You\'ve another leg of the journey to go, so perhaps gathering supplies here is a good idea. | The men fan out into %location2%\'s pubs. You simply take stock of your supplies and wonder if resupplying is a good idea. Glancing at the dim lights of a pub, you also wonder if a quick drink wouldn\'t hurt, either. | Reaching %location2%, %randombrother% suggests that the company should pick up some supplies for the journey back to %employer%. You\'ve already thought of this, but you give the sellsword the satisfaction of having come up with the idea %themselves_randombrother%.}";
			}
			if (s.ID == "Success3") {
				s.Text = "[img]gfx/ui/events/event_45.png[/img]{Your return to %employer% is met with curiosity. %They're_employer% counting crowns but, before giving you any, asks you how many \'heads\' you collected in your journey. After reporting %killcount% kills, %they_employer% purses %their_employer% lips and nods.%SPEECH_ON%Good enough.%SPEECH_OFF%The %person_employer% spills some crowns into a satchel and hands it over. | Returning to %employer%, you find the %person_employer% sitting deeply into an enormous chair, as if %they_employer% needed all that space to support %their_employer% nobility, opulence, and pride.\n\nYou talk about the patrol, how you killed %killcount% while on the road. Your emphasis is on the kills, as that is what you\'re being paid for. %employer% nods and has one of %their_employer% men throw crowns into a satchel and hand it over. | %employer% stands by a window, drinking wine and seeming to ogle a few women gardening below. Without turning to face you, %they_employer% asks how many you killed on your journey.%SPEECH_ON%%killcount%.%SPEECH_OFF%The %noble_employer% chuckles.%SPEECH_ON%You make it seem so easy.%SPEECH_OFF%Again without looking, %they_employer% snaps %their_employer% fingers. A man appears from the side with a satchel in hand. You take it, then take your leave. | %employer% is reading scrolls of papers as %they_employer% welcomes you in. %They're_employer% curious as to how many kills you racked up on patrol. You report %killcount%, to which %they_employer% hums and makes a small note on one of the papers. Nodding %their_employer% head, %they_employer% kicks open a chest next to %them_employer% and starts scooping crowns into a satchel. %They_employer% hands it over and then, without even looking up, tells you to get out. | There\'s a party going on at %employer%\'s abode. You weave through the crowd\'s drunken opulence to get to the %person_employer%. %They_employer% shouts over the music and noise, asking how many you cut down on your patrol. It\'s odd, but shouting that you killed %killcount% seems to have no effect on the partygoers. Shrugging, %employer% turns and leaves, slipping into the crowd of attendees. You try to chase, but a man cuts you off, slamming a satchel into your chest.%SPEECH_ON%Your payment, mercenary. Now, please, see to the door. People are beginning to notice you and they did not come here to feel uncomfortable.%SPEECH_OFF%}";
			}
			if (s.ID == "Success4") {
				s.Text = "[img]gfx/ui/events/event_45.png[/img]{You return %employer% emptyhanded. %They_employer% sizes you up, notably eyeing your lack of scalps.%SPEECH_ON%Really? No trouble at all?%SPEECH_OFF%You don\'t move. The %person_employer% purses %their_employer% lips and shrugs.%SPEECH_ON%Ah hell, well...%SPEECH_OFF%%They_employer% looks at you and almost gags on a chuckle.%SPEECH_ON%Interesting, I guess.%SPEECH_OFF% | %employer% looks you up and down.%SPEECH_ON%Where are the heads, sellsword? Surely you didn\'t forget to collect those...?%SPEECH_OFF%You explain that you didn\'t run into anything on the patrol. The %person_employer% raises an eyebrow.%SPEECH_ON%No shit? Hell... well... bye.%SPEECH_OFF% | You return to %employer% emptyhanded. %They_employer% stares at your lack of... wares.%SPEECH_ON%What\'s this? Where the hell are the heads I was gonna pay you for?%SPEECH_OFF%Shrugging, you explain that there was no trouble on the patrol. %employer%\'s taking a sip of wine and almost chokes on it at this news.%SPEECH_ON%Wait, really? I mean, I guess that\'s good and all, but damned... didn\'t expect that. I, uh, suppose you didn\'t either.%SPEECH_OFF%You stare at each other. A bird coos to fill the silence. The %person_employer% sips %their_employer% wine and glances out %their_employer% window.%SPEECH_ON%So... interesting weather today, yeah?%SPEECH_OFF%You roll your eyes.}";
			}
			if (s.ID == "Failure1") {
				s.Text = "[img]gfx/ui/events/event_45.png[/img]{You took far too long to complete the patrol you\'ve been tasked with. Consider the contract failed. | A man in the employ of %employer% approaches with a notice. It states that your patrol was meant to be quick, not a merry little walk for yourself. Consider the contract failed. | What were you trying to do, collect as many heads as possible? It\'s doubtful that your employer, %employer%, would buy such a ruse. There\'s a reason %they_employer% only gave you a few days to complete this task. Consider it failed.}";
			}
		}
	};
});
