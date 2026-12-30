::mods_hookExactClass("arena/arena", function (o) {
	local getFightsPerDay = o.getFightsPerDay;
	o.getFightsPerDay = function () {
		return this.m.ActiveTournament ? getFightsPerDay() : this.m.CityState.getBuilding("building.arena").getMaxAttempts();
	};

	local startTournament = o.startTournament;
	o.startTournament = function () {
		startTournament();
		this.m.MatchesFought = 0;
	};

	local incrementMatchesFought = o.incrementMatchesFought;
	o.incrementMatchesFought = function () {
		incrementMatchesFought();
		if (!this.m.ActiveTournament) {
			this.m.CityState.getBuilding("building.arena").registerAttempt();
		}
	};

	o.update = function () {
		if (this.getCityState().hasSituation("situation.arena_tournament") && !this.m.ActiveTournament) {
			this.startTournament();
		}

		if (this.m.ActiveTournament && !this.getCityState().hasSituation("situation.arena_tournament")) {
			this.endTournament();
		}

		if (this.m.ActiveTournament) {
			return;
		}

		local updatePressure = ::World.getTime().Days - this.m.LastUpdatedDay;

		if (updatePressure <= 0) {
			return;
		}

		this.m.LastUpdatedDay = ::World.getTime().Days;
		this.m.MatchesFought = 0;

		foreach (i, comp in this.m.Compositions) {
			local daysSinceCompAdded = ::World.getTime().Days - comp.getDayAdded();

			if (daysSinceCompAdded > 3 && ::Math.rand(1, 100) < 50 + daysSinceCompAdded) {
				this.m.Compositions.remove(i);
			}
		}

		while (this.m.Compositions.len() < (::BDP.Arena.MinCompositions + ::Legends.S.randomizeFractionToInt(::World.Assets.m.ProfessionEffect.LegendBreadAndGames, this.m.CityState.getBuilding("building.arena").m.AttemptsRoll))) {
			this.generateAndAddComposition();
		}

		while (this.m.Compositions.len() < (::BDP.Arena.MaxCompositions + ::Legends.S.randomizeFractionToInt(::World.Assets.m.ProfessionEffect.LegendBreadAndGames, this.m.CityState.getBuilding("building.arena").m.AttemptsRoll)) && updatePressure > 0) {
			if (::Math.rand(1, 100) < 90) {
				this.generateAndAddComposition();
			}

			updatePressure--;
		}

		this.updateAdditionalLoot();
	};

	o.updateAdditionalLoot = function () {
		if (!(this.m.MatchesFoughtTotal > this.m.LastMatchLootUpdate && this.m.MatchesFoughtTotal % 5 == 0)) {
			return;
		}

		this.m.LastMatchLootUpdate = this.m.MatchesFoughtTotal;

		this.m.AdditionalLoot.add(::Legends.Arena.pickLoot(this.m.MatchesFoughtTotal));
	};
});

::mods_hookExactClass("arena/compositions/arena_composition", function (o) {
	o.getStrengthScale <- function () {
		local player = ::World.State.getPlayer();
		if (player == null) {
			return 1.0;
		}

		local scale = ::Math.minf(5.0, 0.94 * ::Math.pow(0.01 * player.getStrength(), 0.89)) * ::Const.Difficulty.EnemyMult[::World.Assets.getCombatDifficulty()];
		return ::Math.maxf(1.0, scale / 2.0);
	};

	local strengthenComposition = o.strengthenComposition;
	o.strengthenComposition = function (_strength, _difficultyMult = null, _includeSignatureEntities = false) {
		strengthenComposition(_strength * this.getStrengthScale(), _difficultyMult, _includeSignatureEntities);

		local max = this.m.AllowedEntrants * 3;
		if (this.m.Entities.len() > max) {
			this.m.Entities.sort(@(_a, _b) _b.Strength <=> _a.Strength);
			this.m.Entities.resize(max);
		}
	};

	o.getEntityList <- function () {
		local entities = {};
		foreach (entity in this.getEntities()) {
			if (!(entity.Type in entities)) {
				entities[entity.Type] <- {
					Script = entity.Script,
					Icon = entity.DisplayIcon,
					Count = 1,
					Text = ""
				};
			} else {
				entities[entity.Type].Count++;
			}
		}
		foreach (type, entity in entities) {
			local actor = ::new(entity.Script);
			entity.Text += entity.Count + "x " + (!actor.m.IsGeneratingKillName ? ::Legends.DefsHelpers.tokenizeConst(type).reduce(@(p, c) (p + " " + c)) : actor.getName());
		}
		return entities;
	};
});

::mods_hookExactClass("events/events/special/arena_event", function (o) {
	o.m.WasInReserves <- [];
	o.m.IsArenaFlagsSet <- false;

	local onPrepare = o.onPrepare;
	o.onPrepare = function () {
		onPrepare();
		this.m.WasInReserves = [];
		this.m.IsArenaFlagsSet = false;
	};

	// BD+ counts the fight and the win as soon as the fight screen opens, so reloading the autosave from the start of the fight kept the win
	// only the entrant numbers are set here, the bros are credited once the fight is over
	o.setArenaFlags = function () {
		local bros = [];
		foreach (bro in this.m.Bros) {
			if (bros.find(bro) == null) {
				bros.push(bro);
			}
		}
		this.m.Bros = bros;

		local composition = ::World.Arena.getCurrentComposition();
		::World.Statistics.getFlags().set(::BDP.Arena.Flags.EntrantsUnderMax, composition.getAllowedEntrants() - this.m.Bros.len());
		::World.Statistics.getFlags().set(::BDP.Arena.Flags.Deaths, 0);
		this.m.IsArenaFlagsSet = true;
	};

	o.creditArenaFight <- function (_victorious) {
		if (!this.m.IsArenaFlagsSet) {
			return;
		}
		this.m.IsArenaFlagsSet = false;

		local difficulty = ::World.Arena.getCurrentComposition().getDifficulty();
		foreach (bro in this.m.Bros) {
			if (!bro.isAlive()) {
				continue;
			}

			local flags = bro.getFlags();
			flags.increment("ArenaFights");

			if (!_victorious) {
				continue;
			}

			flags.increment("ArenaFightsWon");
			flags.increment(::BDP.Arena.Flags.MatchesFought);
			if (difficulty > flags.getAsInt(::BDP.Arena.Flags.HighestDifficulty)) {
				flags.increment(::BDP.Arena.Flags.HighestDifficulty);
			}
		}
	};

	// the victory screens hand out the promotions, so the win has to be counted before them
	local giveRewards = o.giveRewards;
	o.giveRewards = function (_list, _reputationOverride = null) {
		this.creditArenaFight(true);
		giveRewards(_list, _reputationOverride);

		if (this.isTournamentFinal()) {
			this.giveTournamentPrize(_list);
		}
	};

	o.isTournamentFinal <- function () {
		local arena = ::World.Arena.getCurrentArena();
		return arena != null && arena.isActiveTournament() && arena.getCompositions().len() <= 1;
	};

	o.giveTournamentPrize <- function (_list) {
		local item;
		switch (::Math.rand(1, 3)) {
			case 1:
				item = ::new("scripts/items/" + ::Legends.Array.rand(::Const.Items.NamedWeapons));
				break;
			case 2:
				item = ::Legends.Items.pickHelmet(::Legends.Items.convNameToList(::Const.Items.NamedHelmets));
				break;
			default:
				item = ::Legends.Items.pickArmor(::Legends.Items.convNameToList(::Const.Items.NamedArmors));
		}

		::World.Assets.addBusinessReputation(::Const.World.Assets.ReputationOnContractSuccess);
		::World.Assets.getStash().makeEmptySlots(1);
		::World.Assets.getStash().add(item);
		item.m.UseRandomName = false;
		_list.push({
			id = 10,
			icon = "ui/items/" + item.getIcon(),
			imageOverlayPath = item.getIconOverlay(),
			text = "As champion of the tournament you gain " + ::Const.Strings.getArticle(item.getName()) + item.makeName()
		});
	};

	local postFightCleanup = o.postFightCleanup;
	o.postFightCleanup = function (_victorious) {
		this.creditArenaFight(_victorious);
		postFightCleanup(_victorious);
	};

	local buildArenaCombatProperties = o.buildArenaCombatProperties;
	o.buildArenaCombatProperties = function (_players, _entities) {
		foreach (bro in _players) {
			if (bro.isInReserves()) {
				this.m.WasInReserves.push(bro);
				bro.setInReserves(false);
			}
		}
		return buildArenaCombatProperties(_players, _entities);
	};

	local onClear = o.onClear;
	o.onClear = function () {
		foreach (bro in this.m.WasInReserves) {
			bro.setInReserves(true);
		}
		this.m.WasInReserves = [];
		this.m.IsArenaFlagsSet = false;
		onClear();
	};

	local getPromotions = o.getPromotions;
	o.getPromotions = function () {
		// BD+ only knows the ranks up to Arena Veteran, so it would hand an Arena Champion or Invictus a new Pit Fighter trait
		local before = {};
		foreach (bro in this.m.Bros) {
			before[bro.getID()] <- this.getArenaRank(bro);
		}

		local promotions = getPromotions();

		foreach (bro in this.m.Bros) {
			if (!bro.isAlive()) {
				continue;
			}

			local rank = before[bro.getID()];
			if (rank > 0 && this.getArenaRank(bro, rank) >= 0) {
				local prefix = bro.getName() + " is now";
				local kept = [];
				foreach (p in promotions) {
					if (p.text.find(prefix) != 0) {
						kept.push(p);
					}
				}
				promotions = kept;
			}

			bro.getFlags().set("LegendBDPLastArenaFightTime", ::World.Statistics.getFlags().getAsInt("ArenaFightsWon"));

			::Legends.Arena.updateTraits(promotions, bro);

			local highest = this.getArenaRank(bro);
			foreach (i, tier in ::Legends.Arena.TraitTiers) {
				if (i < highest) {
					::Legends.Traits.remove(bro, tier[1]);
				}
			}
		}
		return promotions;
	};

	o.getArenaRank <- function (_bro, _below = 99) {
		local rank = -1;
		foreach (i, tier in ::Legends.Arena.TraitTiers) {
			if (i < _below && _bro.getSkills().hasTrait(tier[1])) {
				rank = i;
			}
		}
		return rank;
	};
});

local grantWins = ::Legends.Arena.grantWins;
::Legends.Arena.grantWins = function (_bro, _wins) {
	grantWins(_bro, _wins);
	local flags = _bro.getFlags();
	local difficulty = flags.getAsInt(::BDP.Arena.Flags.HighestDifficulty);

	foreach (rank in ::BDP.Arena.RankRequirements) {
		if (_wins >= rank.Matches) {
			difficulty = ::Math.max(difficulty, rank.Difficulty);
		}
	}

	flags.set(::BDP.Arena.Flags.MatchesFought, ::Math.max(_wins, flags.getAsInt(::BDP.Arena.Flags.MatchesFought)));
	flags.set(::BDP.Arena.Flags.HighestDifficulty, difficulty);
};

::mods_hookExactClass("states/world/arena_manager", function (o) {
	// BD+ only sets up arenas for the city states at the start of a campaign, an arena that is built later (like Stronghold's) gets one when it is first asked for
	local getArenaByCityStateID = o.getArenaByCityStateID;
	o.getArenaByCityStateID = function (_cityStateID) {
		this.removeLostArenas();
		local arena = getArenaByCityStateID(_cityStateID);

		if (arena == null) {
			local settlement = ::World.getEntityByID(_cityStateID);

			if (settlement != null && settlement.hasBuilding("building.arena")) {
				this.buildArena(settlement);
				arena = getArenaByCityStateID(_cityStateID);
			}
		}

		return arena;
	};

	// and it has to go again once that settlement is gone, BD+ expects every arena to have one when it updates and saves
	o.removeLostArenas <- function () {
		this.m.Arenas = this.m.Arenas.filter(@(_, _arena) _arena.getCityState() != null && !_arena.getCityState().isNull() && _arena.getCityState().isAlive());
	};

	// BD+ leaves the tournament situation up once the tournament is over, so it would start again the next day
	local cleanup = o.cleanup;
	o.cleanup = function () {
		local arena = this.m.CurrentArena;
		local wasTournament = arena.isActiveTournament();
		cleanup();

		if (wasTournament && !arena.isActiveTournament()) {
			arena.getCityState().removeSituationByID("situation.arena_tournament");
		}
	};

	local update = o.update;
	o.update = function () {
		if (this.m.LastUpdatedDay < ::World.getTime().Days) {
			this.removeLostArenas();
		}

		update();
	};

	local onSerialize = o.onSerialize;
	o.onSerialize = function (_out) {
		this.removeLostArenas();
		onSerialize(_out);
	};
});

::mods_hookExactClass("ui/screens/world/world_town_screen/town_arena_dialog_module", function (o) {
	o.queryArenaInformation = function () {
		local arena = ::World.Arena.getArenaByCityStateID(this.m.ArenaBuilding.getSettlement().getID());
		local comps = [];

		foreach (comp in arena.getCompositions()) {
			comps.push({
				CompositionID = comp.getID(),
				ImagePath = comp.getDisplayIcon(),
				Difficulty = comp.getDifficulty(),
				Pay = comp.getPay(),
				Name = comp.getDisplayName(),
				Text = comp.getDisplayText(),
				Composition = comp.getEntityList(),
				MaxBros = comp.getAllowedEntrants(),
				Conditions = comp.getConditions([]),
				Tournament = arena.isActiveTournament()
			});
		}

		local brothers = ::World.getPlayerRoster().getAll();
		local roster = [];

		foreach (bro in brothers) {
			local skills = bro.getSkills();
			local entity = {
				ID = bro.getID(),
				Name = bro.getName(),
				ImagePath = bro.getImagePath(),
				Injuries = [],
				Traits = [],
				Stats = {},
				Order = bro.getFlags().get("LegendBDPLastArenaFightTime") || 0
			};
			local injuries = skills.query(::Const.SkillType.TemporaryInjury | ::Const.SkillType.SemiInjury);

			foreach (injury in injuries) {
				entity.Injuries.push({
					id = injury.getID(),
					imagePath = injury.getIconColored(),
					name = injury.getNameOnly()
				});
			}

			local traits = skills.query(::Const.SkillType.Trait | ::Const.SkillType.PermanentInjury);

			foreach (trait in traits) {
				entity.Traits.push({
					id = trait.getID(),
					imagePath = trait.getIconColored()
				});
			}

			::UIDataHelper.addStatsToUIData(bro, entity.Stats);
			roster.push(entity);
		}

		roster.sort(@(_a, _b) _b.Order <=> _a.Order);

		return {
			Title = arena.getName(),
			Fights = comps,
			Bros = roster
		};
	};
});
