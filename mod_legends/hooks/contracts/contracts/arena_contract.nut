::mods_hookExactClass("contracts/contracts/arena_contract", function(o)
{
	o.m.WasInReserves <- [];

	local create = o.create;
	o.create = function()
	{
		create();
		this.m.DescriptionTemplates = [
			"The buzzing roar of the crowd draw many to the Arena. Gold, glory and death can be found inside.",
			"Amidst the cheers and jeers, the Arena stands as a testament to the might of the Southern Realms.",
			"The Imperial Arena, where gold and glory are earned through blood and sweat.",
			"Legends are made and dreams shattered within the walls of the Imperial Arena.",
			"Nobles and commoners alike gather to witness the spectacle of the Imperial Arena.",
			"Glittering under the sun, the sands of the Imperial Arena bear witness to countless contests."
		];
	}

	o.newTwist <- function (_chance, _flag, _payment) {
		return {
			R = _chance,
			F = _flag,
			P = _payment
		}
	}

	o.onTwistsSetup <- function (_twists) {}

	o.setup = function()
	{
		this.m.Flags.set("Number", 0);
		local pay = 550;
		local twists = [
			this.newTwist(10, "IsGhouls", 0),
			this.newTwist(15, "IsDesertRaiders", 0),
			this.newTwist(10, "IsSerpents", 0)
		];

		if(this.m.Home.hasSituation("situation.bread_and_games"))
			pay = pay + 100;

		local arenaFights = ::World.Statistics.getFlags().getAsInt("ArenaFightsWon");

		if (arenaFights <= 3) {
			twists.push(this.newTwist(10, "IsHyenas", 0));
		}

		if (arenaFights <= 5) {
			twists.push(this.newTwist(10, "IsSpiders", -75));
		}

		if (arenaFights >= 3) {
			twists.push(this.newTwist(5, "IsSandGolems", 50));
			twists.push(this.newTwist(15, "IsGladiators", 0));
		}

		if (arenaFights >= 4) {
			twists.push(this.newTwist(10, "IsFrenziedHyenas", 0));
		}

		if (arenaFights >= 5) {
			twists.push(this.newTwist(5, "IsSwordmaster", 50));
			twists.push(this.newTwist(5, "IsHedgeKnight", 50));
			twists.push(this.newTwist(5, "IsDesertDevil", 50));
			twists.push(this.newTwist(5, "IsMercenaries", 0));
		}

		if (arenaFights >= 6) {
			twists.push(this.newTwist(5, "IsUnholds", 100));
		}

		if (arenaFights >= 10) {
			twists.push(this.newTwist(5, "IsLindwurm", 200));
		}

		if (arenaFights >= 15) {
			twists.push(this.newTwist(2, "IsSwordmasterChampion", 150));
			twists.push(this.newTwist(2, "IsDesertDevilChampion", 150));
			twists.push(this.newTwist(5, "IsGladiatorChampion", 150));
		}

		this.onTwistsSetup(twists);

		local maxR = 0;

		foreach( t in twists )
		{
			maxR = maxR + t.R;
		}

		local r = ::Math.rand(1, maxR);

		foreach( t in twists )
		{
			if (r <= t.R)
			{
				this.m.Flags.set(t.F, true);
				pay = pay + t.P;
				break;
			}
			else
			{
				r = r - t.R;
			}
		}

		local paymentMult = ::World.Assets.m.IsArenaTooled ? 1.25 : 1.0;
		this.m.Payment.Pool = pay * this.getPaymentMult() * this.getReputationToPaymentMult() * paymentMult;
		this.m.Payment.Completion = 1.0;
	}

	local createScreens = o.createScreens;
	o.createScreens = function()
	{
		createScreens();
		foreach (s in this.m.Screens)
		{
			if (s.ID == "Task") {
				local start = s.start;
				s.start <- function () {
					start();
					this.Text = ::String.replace(this.Text, "The arena master", " The arena master");
				}

			}
			if (s.ID == "Overview")
			{
				s.Options.push(
				{
					Text = "I\'ll pass on this fight. (Uses up one of today\'s arena attempts)",
					function getResult()
					{
						this.Contract.getHome().getBuilding("building.arena").registerAttempt();
						this.Contract.getHome().getBuilding("building.arena").refreshCooldown();
						::World.Contracts.removeContract(this.Contract);
						::World.State.getTownScreen().getMainDialogModule().reload();
						return 0;
					}
				});
			}
			if (s.ID == "Start")
			{
				s.Options.push({
					Text = "I\'ll have to think it over.",
					getResult = @() 0
				});

				s.start <- function ()
				{
					this.Text += "\n\n\n\n\n\n\n\nThe following characters will enter the arena:\n\n%bro1name%\n%bro2name%\n%bro3name%";
				}
			}

			if (s.ID == "Success")
			{
				s.start <- function ()
				{
					this.Text = "[img]gfx/ui/events/event_147.png[/img]{The arena master talks as if he doesn\'t even remember your face, then again he probably doesn\'t.%SPEECH_ON%Here\'s your pay, please come again.%SPEECH_OFF% | Without even raising his head from a rag of papyrus, the arena master throws you a purse of coin.%SPEECH_ON%I heard the crowds, and so here are your crowns. May you come visit the pits again.%SPEECH_OFF% | The arena master is waiting for you.%SPEECH_ON%That was a mighty fine show, Crownling. Would not mind it in the slightest if you come back again.%SPEECH_OFF%}";

					local arena = this.Contract.getHome().getBuilding("building.arena");
					if (arena.getCurrentAttempts() == arena.getMaxAttempts() - 1) {
						this.Text += "The arena will be closed for the day, but you could return as early as tomorrow.";
					} else {
						this.Text += "You can continue fighting today if you want.";
					}

					foreach( bro in ::Legends.Arena.getCollaredBros()) {
						bro.getFlags().increment("ArenaFightsWon", 1);
						bro.getFlags().increment("ArenaFights", 1);
						::Legends.Arena.updateTraits(this.List, bro);
					}

					local won = ::World.Statistics.getFlags().getAsInt("ArenaRegularFightsWon");
					if (won > 0 && won % 5 == 0) {
						local totalFights = ::World.Statistics.getFlags().getAsInt("ArenaFightsWon");
						local item = null;
						if ([5, 10, 15].find(totalFights) != null)
							item = ::Legends.Arena.pickLoot(totalFights, (totalFights / 5) - 1);
						else
							item = ::Legends.Arena.pickLoot(totalFights);

						this.List.push(::Legends.Arena.getLootEntry(item));

						::World.Assets.getStash().makeEmptySlots(1);
						::World.Assets.getStash().add(item);
					}
				}
			}
			if (s.ID == "Failure1")
			{
				s.Options[0].getResult <- function ()
				{
					foreach (bro in ::Legends.Arena.getCollaredBros()) {
						bro.getFlags().increment("ArenaFights", 1);
					}

					this.Contract.getHome().getBuilding("building.arena").refreshCooldown();
					::World.Assets.addBusinessReputation(::Const.World.Assets.ReputationOnContractFail);
					::World.Contracts.finishActiveContract(true);
				}
			}
		}
	}


	o.getBros = function ()
	{
		local ret = ::Legends.Arena.getCollaredBros();
		foreach (bro in ret) {
			if (bro.isInReserves()) {
				this.m.WasInReserves.push(bro);
				bro.setInReserves(false);
			}
		}
		return ret;
	}

	/*Adds the following vars:
		bro1name = "Bro Name"
		bro2name = "2nd Bro Name" (if bro exists)
		bro3name = "" (if bro doesn't exist)
	*/
	o.prepareBroVariables <- function ( _maxNumBros, _vars)
	{
		local currentBro = 1;

		foreach (bro in ::Legends.Arena.getCollaredBros()) {
			_vars.push([
				"bro" + currentBro++ + "name",
				" - " + bro.getName()
			]);
		}
		for (local i = currentBro; i <= _maxNumBros; ++i) {
			_vars.push([
				"bro" + i + "name",
				""
			])
		}
	}

	local onClear = o.onClear;
	o.onClear = function ()
	{
		if(this.m.Home != null && this.m.IsActive) {
			this.m.Home.getBuilding("building.arena").registerAttempt();
			foreach (bro in this.m.WasInReserves) {
				bro.setInReserves(true);
			}
		}
		this.m.WasInReserves.clear();
		foreach (bro in ::World.getPlayerRoster().getAll()) {
			::Legends.Arena.removeCollar(bro);
		}
		onClear();
	}

	local onPrepareVariables = o.onPrepareVariables;
	o.onPrepareVariables = function ( _vars )
	{
		onPrepareVariables(_vars);
		this.prepareBroVariables(3, _vars);
	}
});
