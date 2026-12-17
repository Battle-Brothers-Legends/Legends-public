this.legends_nomads_convert_slave_event <- this.inherit("scripts/events/event", {
	m = {
		Slave = null
	},

	function create() {
		this.m.ID = "event.legends_nomads_convert_slave";
		this.m.Title = "During camp...";
		this.m.Cooldown = 28.0 * ::World.getTime().SecondsPerDay;
		this.m.Screens.push({
			ID = "A",
			Text = "[img]gfx/ui/events/event_166.png[/img]%slave% has been with you for some time - regardless of where %they_slave% came from, %they_slave% has fully embraced the path of the interloper in both blood and spirit. The concept of keeping someone of %their_slave% kind is an uneasy one for you. They have served in the tribe without much gratitude or fair treatment. Perhaps it is time to cut the shackles and bring them into the fold?",
			Image = "",
			List = [],
			Characters = [],
			Options = [
				{
					Text = "It is time.",
					getResult = @(_event)"B" //accept
				},
				{
					Text = "They are not ready.",
					getResult = @(_event)"D" //Decline
				}
			],

			function start(_event) {
				this.Characters.push(_event.m.Slave.getImagePath());
			}
		});
		this.m.Screens.push({
			//accept
			ID = "B",
			Text = "[img]gfx/ui/events/event_166.png[/img]While %slave%, unsurprisingly, welcomes %their_slave% new freedom, earning %their_slave% keep now becomes a concern and there are several directions within the path of the interloper %they_slave% could travel towards. But once the journey is started, there is no going back...",
			Image = "",
			List = [],
			Characters = [],
			Options = [
				{
					Text = "Ask how %they_slave% feels about fighting in the front lines with the other nomads.", //Become Nomad
					getResult = @(_event)"C1"
				},
				{
					Text = "Test their skill with a sling and bow.", //nomad ranged
					getResult = @(_event)"C2"
				},
				{
					Text = "Maybe %they_slave% wishes to travel the northern lands?", //Become Muladi
					getResult = @(_event)"C3"
				},
				{
					Text = "Perhaps %they_slave% are to become a blade dancer?", //Become blade dancer
					getResult = @(_event)"C4"
				}
			],

			function start(_event) {}
		});
		this.m.Screens.push({
			//—
			ID = "C1",
			Text = "[img]gfx/ui/events/event_156.png[/img]%slave% has been tested in the frontline more than most, and has found great company with those in the melee. After further consideration, %they_slave% agrees %their_slave% new family is at the heart of the fighting with %their_slave% nomad brothers - bloody saif in hand.",
			Image = "",
			List = [],
			Characters = [],
			Options = [
				{
					Text = "They will do well here",
					getResult = @(_event)0
				}
			],

			function start(_event) {
				//nomad melee
				this.Characters.push(_event.m.Slave.getImagePath());
				local bg = this.new("scripts/skills/backgrounds/nomad_background");
				bg.m.IsNew = false;
				local oldPerkTree = _event.m.Slave.getBackground().m.CustomPerkTree;
				bg.rebuildPerkTree(oldPerkTree);
				_event.m.Slave.getSkills().removeByID("background.slave");
				_event.m.Slave.getSkills().add(bg);
				_event.m.Slave.getBackground().m.RawDescription = "Previously a slave, %name% found a new home in your tribe with the first line of defense, further cementing %their% place as a true and fearless nomad.";
				_event.m.Slave.getBackground().buildDescription(true);
				_event.m.Slave.resetPerks();

				local mood = ::Legends.EventList.changeMood(_event.m.Slave, 2.0, "Escaped a long life of servitude");
				if (_event.m.Slave.getMoodState() >= ::Const.MoodState.Neutral) {
					this.List.push(mood);
				}
				this.List.extend([
					::Legends.EventList.changeMeleeSkill(_event.m.Slave, 15),
					::Legends.EventList.changeResolve(_event.m.Slave, 20),
					::Legends.EventList.changeMeleeDefense(_event.m.Slave, 7),
					::Legends.EventList.changeHitpoints(_event.m.Slave, 5),
					::Legends.EventList.changeInitiative(_event.m.Slave, 5)
				]);
				this.List.push({
					id = 16,
					icon = "ui/icons/special.png",
					text = _event.m.Slave.getName() + " is now paid a wage as a nomad"
				});
			}
		});
		this.m.Screens.push({
			//—
			ID = "C2",
			Text = "[img]gfx/ui/events/event_170.png[/img]The cruelty %they_slave% endured at the hands of %their_slave% masters has made %slave% feel safer at a distance from bloodshed. What their masters mistook for cowardice, you realize is just a healthy dose of self preservation.",
			Image = "",
			List = [],
			Characters = [],
			Options = [
				{
					Text = "%They_slave% will do well here",
					getResult = @(_event)0
				}
			],

			function start(_event) {
				//nomad ranged
				this.Characters.push(_event.m.Slave.getImagePath());
				local bg = this.new("scripts/skills/backgrounds/nomad_ranged_background");
				bg.m.IsNew = false;
				local oldPerkTree = _event.m.Slave.getBackground().m.CustomPerkTree;
				// trees first, skills read them when the background is added
				bg.rebuildPerkTree(oldPerkTree);
				_event.m.Slave.getSkills().removeByID("background.slave");
				_event.m.Slave.getSkills().add(bg);
				_event.m.Slave.getBackground().m.RawDescription = "Previously a slave, %name% adjusted well enough in your tribe to become one of the nomad marksmen.";
				_event.m.Slave.getBackground().buildDescription(true);
				_event.m.Slave.resetPerks();

				local mood = ::Legends.EventList.changeMood(_event.m.Slave, 2.0, "Escaped a long life of servitude");
				if (_event.m.Slave.getMoodState() >= ::Const.MoodState.Neutral) {
					this.List.push(mood);
				}
				this.List.extend([
					::Legends.EventList.changeRangedSkill(_event.m.Slave, 20),
					::Legends.EventList.changeRangedDefense(_event.m.Slave, 8),
					::Legends.EventList.changeInitiative(_event.m.Slave, 25)
				]);
				this.List.push({
					id = 16,
					icon = "ui/icons/special.png",
					text = _event.m.Slave.getName() + " is now paid a wage as a nomad"
				});
			}
		});
		this.m.Screens.push({
			ID = "C3",
			Text = "[img]gfx/ui/events/event_170.png[/img]While %slave% has shown commitment to the cause, you often catch %them_slave% speaking to northerners - seeking out crownlings and asking them about their homes, their work and their lives. Perhaps this is what the future has in store for all of you, a life between the worlds of the cold north and harsh south...",
			Image = "",
			List = [],
			Characters = [],
			Options = [
				{
					Text = "%They_slave% seem happy enough",
					getResult = @(_event)0
				}
			],

			function start(_event) {
				//muladi
				this.Characters.push(_event.m.Slave.getImagePath());
				local bg = this.new("scripts/skills/backgrounds/legend_muladi_background");
				bg.m.IsNew = false;
				local oldPerkTree = _event.m.Slave.getBackground().m.CustomPerkTree;
				// trees first, skills read them when the background is added
				bg.rebuildPerkTree(oldPerkTree);
				_event.m.Slave.getSkills().removeByID("background.slave");
				_event.m.Slave.getSkills().add(bg);
				_event.m.Slave.getBackground().m.RawDescription = "Previously a slave, %name% became much more interested in the northerners than your own culture.";
				_event.m.Slave.getBackground().buildDescription(true);
				_event.m.Slave.resetPerks();

				local mood = ::Legends.EventList.changeMood(_event.m.Slave, 2.0, "Escaped a long life of servitude");
				if (_event.m.Slave.getMoodState() >= ::Const.MoodState.Neutral) {
					this.List.push(mood);
				}
				this.List.extend([
					::Legends.EventList.changeMeleeSkill(_event.m.Slave, 5),
					::Legends.EventList.changeRangedSkill(_event.m.Slave, 5),
					::Legends.EventList.changeMeleeDefense(_event.m.Slave, 3),
					::Legends.EventList.changeRangedDefense(_event.m.Slave, 3),
					::Legends.EventList.changeHitpoints(_event.m.Slave, 5),
					::Legends.EventList.changeResolve(_event.m.Slave, 10),
					::Legends.EventList.changeFatigue(_event.m.Slave, 10),
					::Legends.EventList.changeInitiative(_event.m.Slave, 8)
				]);
				this.List.push({
					id = 16,
					icon = "ui/icons/special.png",
					text = _event.m.Slave.getName() + " is now paid a wage as a Muladi"
				});
			}
		});
		this.m.Screens.push({
			ID = "C4",
			Text = "[img]gfx/ui/events/event_156.png[/img]%slave% has shown to be favoring speed and precision over other qualities of a warrior. Their new charge as a blade dancer suits them perfectly.",
			Image = "",
			List = [],
			Characters = [],
			Options = [
				{
					Text = "Gloriously Swift!",
					getResult = @(_event)0
				}
			],

			function start(_event) {
				//blade dancer
				this.Characters.push(_event.m.Slave.getImagePath());
				local bg = this.new("scripts/skills/backgrounds/legend_bladedancer_background");
				bg.m.IsNew = false;
				local oldPerkTree = _event.m.Slave.getBackground().m.CustomPerkTree;
				// trees first, skills read them when the background is added
				bg.rebuildPerkTree(oldPerkTree);
				_event.m.Slave.getSkills().removeByID("background.slave");
				_event.m.Slave.getSkills().add(bg);
				_event.m.Slave.getBackground().m.RawDescription = "Previously a slave, %name% earned their place in the nomadic tribe as a Bladedancer";
				_event.m.Slave.getBackground().buildDescription(true);
				_event.m.Slave.resetPerks();

				local mood = ::Legends.EventList.changeMood(_event.m.Slave, 2.0, "Escaped a long life of servitude");
				if (_event.m.Slave.getMoodState() >= ::Const.MoodState.Neutral) {
					this.List.push(mood);
				}
				this.List.extend([
					::Legends.EventList.changeMeleeSkill(_event.m.Slave, 20),
					::Legends.EventList.changeMeleeDefense(_event.m.Slave, 8),
					::Legends.EventList.changeResolve(_event.m.Slave, 8),
					::Legends.EventList.changeFatigue(_event.m.Slave, 12),
					::Legends.EventList.changeInitiative(_event.m.Slave, 35)
				]);
				this.List.push({
					id = 16,
					icon = "ui/icons/special.png",
					text = _event.m.Slave.getName() + " is now paid a wage as a Bladedancer"
				});
			}
		});
		this.m.Screens.push({
			ID = "D",
			Text = "[img]gfx/ui/events/event_150.png[/img]You sense it is not the time yet, %slave% still has much to learn and there will always be another opportunity...",
			Image = "",
			List = [],
			Characters = [],
			Options = [
				{
					Text = "Soon. But not now.",
					getResult = @(_event)0
				}
			],

			function start(_event) {}
		});
	}

	function onUpdateScore() {
		if (!::World.Assets.getOrigin().getID() == "scenario.legends_nomad") {
			return;
		}

		local brothers = ::World.getPlayerRoster().getAll();
		local slave_candidates = [];

		foreach (bro in brothers) {
			if (::Legends.Backgrounds.has(bro, ::Legends.Background.Slave)) {
				//Indebted, both normal, north and south.
				slave_candidates.push(bro);
			}
		}

		if (slave_candidates.len() == 0) {
			return;
		}

		this.m.Slave = slave_candidates[::Math.rand(0, slave_candidates.len() - 1)];
		this.m.Score = (slave_candidates.len()) * 3;
	}

	function onPrepare() {}

	function onPrepareVariables(_vars) {
		_vars.push([
			"slave",
			this.m.Slave.getName()
		]);
	}

	function onClear() {
		this.m.Slave = null;
	}
});
