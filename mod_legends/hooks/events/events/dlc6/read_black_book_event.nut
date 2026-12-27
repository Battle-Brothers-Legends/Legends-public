::mods_hookExactClass("events/events/dlc6/read_black_book_event", function (o) {
	local create = o.create;
	o.create = function () {
		create();
		::Legends.Screens.hook(this, "A", function (_screen) {
			_screen.Text = "[img]gfx/ui/events/event_12.png[/img]{%nonhistorian% enters your tent.%SPEECH_ON%Captain, come quick, there\'s something wrong with %historian%!%SPEECH_OFF%You hurry to the scene. %historian% is bowled over the Lorekeeper\'s book like an ancient man shielding the first flame. %They're_historian% clenching the fleshen covers, hands shaking, and %they_historian% looks up at you with bloodshot eyes.%SPEECH_ON%I know what it says, captain, I know what it says!%SPEECH_OFF%You crouch down and the %person_historian% backs off, shaking %their_historian% head.%SPEECH_ON%No. No! It\'s about the end! The end of all things! We\'re... we\'re merely tools to get there, don\'t you understand? Everything we do, everything anybody does, is a means to the ultimate end: the death of all beings. Our very existence gives it power, without us, it can rest again. But so long as there is existence, it cannot sleep!%SPEECH_OFF%You shake your head and ask what %they_historian% means. The %person_historian% turns the book around and there\'s a page that is entirely black, yet %they_historian% points %their_historian% finger to a spot on it as though you were meant to read a sentence there.%SPEECH_ON%This is no book, captain, it is instruction, on how to raise the spirits of the dead.%SPEECH_OFF%You ask who could have such knowledge, and %historian% grins madly.%SPEECH_ON%There is no \'who\', there is no \'what\'! It is a tool of undoing, put into this world by the one that calls itself Davkul!%SPEECH_OFF%You tell the men to shelter %them_historian% as %they_historian% has clearly lost %their_historian% mind. One of the sellswords brings you %historian%\'s translations of the book, but they\'re just scribbles, no less unintelligible than their source.%SPEECH_ON%Even if we could understand a word of it, even if we could use it, I don\'t think we should. See, and just between us, but that page %they_historian% showed you? It had text on it earlier. And I mean in the very moment you were walking up. I could see the words, I could see the symbols. But at some point, the ink, the ash, whatever it was, it spread over the page entirely. It\'s as if we\'re not meant to have this knowledge.%SPEECH_OFF%It\'s quite possible, but there\'s a darker realization spreading over your mind: %historian% is meant to have this knowledge, but %their_historian% limited understanding is not for your benefit, but merely a tool in the machinations of something else entirely. You are only being shown as much as you need and no more...}";
		});
		::Legends.Screens.hook(this, "B", function (_screen) {
			_screen.Text = "[img]gfx/ui/events/event_12.png[/img]{%nonhistorian% enters your tent.%SPEECH_ON%Captain, come quick, something happened with %historian%!%SPEECH_OFF%You hurry to the scene. %historian% is bowled over the Lorekeeper\'s book like an ancient man shielding the first flame. %They're_historian% clenching the fleshen covers, hands shaking, and %they_historian% looks up at you with bloodshot eyes.%SPEECH_ON%I know what it says, captain, I know what it says!%SPEECH_OFF%You crouch down and the %person_historian% backs off, shaking %their_historian% head.%SPEECH_ON%No. No! It\'s about the end! The end of all things! We\'re... we\'re merely tools to get there, don\'t you understand? Everything we do, everything anybody does, is a means to the ultimate end: the death of all beings. Our very existence gives it power, without us, it can rest again. But so long as there is existence, it cannot sleep!%SPEECH_OFF%You shake your head and ask what %they_historian% means. The %person_historian% turns the book around and there\'s a page that is entirely black, yet %they_historian% points %their_historian% finger to a spot on it as though you were meant to read a sentence there.%SPEECH_ON%This is no book, captain, it is instruction, on how to raise the spirits of the dead.%SPEECH_OFF%You ask who could have such knowledge, and %historian% grins madly.%SPEECH_ON%There is no \'who\', there is no \'what\'! It is a tool of undoing, put into this world by Davkul!%SPEECH_OFF%One of the men brings you %historian%\'s translations of the book, but they\'re just scribbles, no less unintelligible than their source.%SPEECH_ON%EJust between us, but that page %they_historian% showed you? It had text on it earlier. And I mean in the very moment you were walking up. I could see the words, I could see the symbols. But at some point, the ink, the ash, whatever it was, it spread over the page entirely. It\'s as if we\'re not meant to have this knowledge.%SPEECH_OFF%It\'s quite possible, but there\'s a darker realization spreading over your mind: %historian% is meant to have this knowledge, but %their_historian% limited understanding is not for your benefit, but merely a tool in the machinations of something else entirely. You are only being shown as much as you need and no more...}";
		});
	}

	o.onUpdateScore = function () {
		if (!::World.Flags.get("IsLorekeeperDefeated") || ::World.Flags.get("IsLorekeeperTradeMade")) {
			return;
		}

		local candidates_historian = [];
		local candidates_other = [];

		foreach (bro in ::World.getPlayerRoster().getAll().filter(@(_, _bro)(!::Legends.Traits.has(_bro, ::Legends.Trait.Mad)))) {
			if ((::Legends.Backgrounds.has(bro, ::Legends.Background.Historian) && bro.getLevel() >= 2) || (::Legends.Backgrounds.has(bro, ::Legends.Background.Cultist) && bro.getLevel() >= 9) || (::Legends.Professions.has(bro, ::Legends.Profession.LegendInterpretation))) {
				candidates_historian.push(bro);
			} else {
				candidates_other.push(bro);
			}
		}

		this.m.Historian = ::Legends.Array.rand(candidates_historian);
		this.m.Other = ::Legends.Array.rand(candidates_other);

		if (this.m.Historian == null || this.m.Other == null || ::World.Assets.getStash().getItems().filter(@(_, _item)(_item != null && _item.getID() == "misc.black_book")).len() == 0) {
			return;
		}

		this.m.Score = 100;
	}
})
