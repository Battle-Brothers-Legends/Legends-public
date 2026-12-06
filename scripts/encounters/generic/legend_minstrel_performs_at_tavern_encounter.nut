this.legend_minstrel_performs_at_tavern_encounter <- this.inherit("scripts/encounters/encounter", {
	m = {
		Minstrel = null
	},

	function create() {
		this.encounter.create();
		this.m.Type = "encounter.legend_minstrel_performs_at_tavern";
		this.m.Name = ::Const.Strings.randomCityEncounterName();
		this.m.Cooldown = 30 * ::World.getTime().SecondsPerDay;
	}

	function createScreens() {
		this.m.Screens.extend([
			{
				ID = "Task",
				Title = "Strolling around the city...",
				Text = "[img]gfx/ui/events/event_20.png[/img]Wandering around the town you spot your company gathered around a crackling fire. The familiar sounds of your company - laughing, drinking, and sharpening blades. %minstrel% spots you, gets up from strumming %their_minstrel% lute by the fire\'s edge and approaches hesitantly. %SPEECH_ON%Tonight, I\'d like to perform.%SPEECH_OFF% You look up, raising an eyebrow. %SPEECH_ON%Perform? For whom?%SPEECH_OFF% The minstrel smiles at you. %SPEECH_ON%The tavern, who else, the locals and our boys and whoever's gonna have me! Everyone could use some cheering up. And the coin\'s always good.%SPEECH_OFF%At least the last part has some merit.",
				Image = "",
				List = [],
				Characters = [],
				Options = [
					{
						Text = "A little merriment has never hurt anybody.",
						getResult = @(_event) ::Math.rand(0, 3) != 0 ? "Succeeded": "Failed"
					},
					{
						Text = "No, I want everyone on their best behavior tonight.",
						getResult = @(_event)0
					}
				],
				function start(_event) {
					this.Characters.push(_event.m.Minstrel.getImagePath());
				}
			},
			{
				ID = "Succeeded",
				Title = "At the tavern",
				Text = "[img]gfx/ui/events/event_92.png[/img]The tavern is packed with locals, the air thick with the smell of roasted meat and spilled ale. You stand near the door, watching as %minstrel% steps onto the makeshift stage, lute in hand. The chatter dies down, and with a few practiced strums, the minstrel begins. The song fills the room - rich, smooth, and powerful—telling tales of heroic deeds of your company. The crowd listens, some swaying to the melody, others caught in the enchantment of %their_minstrel% words. By the time the last note rings out, the room erupts into applause. The barkeep, a burly man with a wide grin, slaps a coin on the table, nodding at you. %SPEECH_ON%That was worth more than a tankard of ale!%SPEECH_OFF% %minstrel% smiles, accepting the praise with humility, and you watch as the tavern fills with laughter and cheer, the energy of the crowd lighter than it had been all day.",
				Image = "",
				List = [],
				Options = [
					{
						Text = "Well done, %minstrel%!",
						getResult = @(_event)0
					}
				],
				function start(_event) {
					this.List.push(::Legends.EventList.changeMoney(250));
				}
			},
			{
				ID = "Failed",
				Title = "At the tavern",
				Text = "[img]gfx/ui/events/event_06.png[/img]%minstrel%\'s lighthearted tune fills the tavern, but only to be quickly interrupted by a drunken patron. %SPEECH_ON%Is this a tavern or a bloody oper-uh?%SPEECH_OFF%Laughter erupts from his table, and soon other insults start flying. The minstrel decides to keep playing, but the jeers rapidly escalate.\nThen, a man gets up and shoves another.%SPEECH_ON%Shut it!%SPEECH_OFF%He bellows drunkenly and sure as the sun comes up, a full-blown brawl erupts. Mugs and chairs shatter on heads of neighbors and chaos ensues. You ready your knuckles to end it, signaling the men to do the same, while %minstrel% slinks out the back, shaking %their_minstrel% head with a grin. %SPEECH_ON%Next time, I\'ll sing quieter.%SPEECH_OFF%You and your men move in to break it up.",
				Image = "",
				List = [],
				Options = [
					{
						Text = "A tough crowd...",
						getResult = @(_event)0
					}
				],
				function start(_event) {
					foreach (bro in ::World.getPlayerRoster().getAll()) {
						if (::Math.rand(1, 100) <= 33) {
							this.List.push(::Legends.EventList.changeMood(bro, 0.5, "Had a good brawl"));
						}
						if (::Math.rand(1, 100) <= 33) {
							this.List.push(::Legends.EventList.addLightInjury(bro));
						}
					}
				}
			}
		]);
	}

	function isValid(_settlement) {
		if (::World.Assets.getOrigin().getID() == "scenario.legends_risen_legion" || !_settlement.hasBuilding("building.tavern")) {
			return false;
		}

		local brothers = ::World.getPlayerRoster().getAll();
		if (brothers.len() < 3) {
			return false;
		}

		this.m.Minstrel = ::Legends.Array.rand(brothers.filter(@(_, _bro)(::Legends.Backgrounds.has(_bro, ::Legends.Background.Minstrel))));

		return this.m.Minstrel != null && !this.isOnCooldown();
	}

	function onPrepareVariables(_vars) {
		_vars.push(["minstrel", this.m.Minstrel != null ? this.m.Minstrel.getNameOnly() : ""]);
	}

	function onClear() {
		this.m.Minstrel = null;
	}
})
