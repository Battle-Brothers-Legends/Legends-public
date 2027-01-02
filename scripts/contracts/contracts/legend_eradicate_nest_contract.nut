this.legend_eradicate_nest_contract <- this.inherit("scripts/contracts/contract", {
	m = {
		Destination = null,
		NestTile = null
	},

	function create() {
		this.contract.create();
		this.m.Type = "contract.legend_eradicate_nest";
		this.m.Name = "Eradicate Nest";
		this.m.TimeOut = ::Time.getVirtualTimeF() + ::World.getTime().SecondsPerDay * 7.0;
		this.m.DescriptionTemplates = [
			"A webknecht brood has grown fat in the forest, and the thing that lays the eggs has grown fatter still. The nest is to be burned out, mother and all.",
			"Where a webherrin settles, the woods fill with her young within a season. The nobles want her nest put to the torch before that season ends.",
			"Hunters no longer enter these woods and patrols that do are not seen again. Something is breeding in there, and it has to burn.",
			"A webknecht nest does not stop growing on its own. Someone has to walk in to end it."
		];
	}

	function onImportIntro() {
		this.importNobleIntro();
	}

	function findNestTile() {
		local excluded = ::Const.World.getAllTerrainTypesExcept([::Const.World.TerrainType.Forest, ::Const.World.TerrainType.LeaveForest, ::Const.World.TerrainType.AutumnForest]);
		return this.getTileToSpawnLocation(this.m.Origin.getTile(), 6, 12, excluded, false);
	}

	function start() {
		if (this.m.NestTile == null || this.m.NestTile.IsOccupied) {
			this.m.NestTile = this.findNestTile();
		}

		this.m.Payment.Pool = 1300 * this.getPaymentMult() * ::Math.pow(this.getDifficultyMult(), ::Const.World.Assets.ContractRewardPOW) * this.getReputationToPaymentMult();

		if (::Math.rand(1, 100) <= 33) {
			this.m.Payment.Completion = 0.75;
			this.m.Payment.Advance = 0.25;
		} else {
			this.m.Payment.Completion = 1.0;
		}

		this.contract.start();
	}

	function createStates() {
		this.m.States.push({
			ID = "Offer",

			function start() {
				this.Contract.m.BulletpointsObjectives = [
					"Destroy the Webknecht Nest %direction% of %origin%",
					"Kill the Webherrin"
				];

				if (::Math.rand(1, 100) <= ::Const.Contracts.Settings.IntroChance) {
					this.Contract.setScreen("Intro");
				} else {
					this.Contract.setScreen("Task");
				}
			}

			function end() {
				::World.Assets.addMoney(this.Contract.m.Payment.getInAdvance());

				if (this.Contract.m.NestTile == null || this.Contract.m.NestTile.IsOccupied) {
					this.Contract.m.NestTile = this.Contract.findNestTile();
				}

				local tile = this.Contract.m.NestTile;
				tile.clear();
				this.Contract.m.Destination = this.WeakTableRef(::World.spawnLocation("scripts/entity/world/locations/legend_spider_nest_location", tile.Coords));
				this.Contract.m.Destination.onSpawned();
				this.Contract.m.Destination.setAttackable(false);
				this.Contract.m.Destination.setFaction(::World.FactionManager.getFactionOfType(::Const.FactionType.Beasts).getID());
				this.Contract.m.Destination.setDiscovered(true);
				::World.uncoverFogOfWar(this.Contract.m.Destination.getTile().Pos, 500.0);
				this.Contract.setScreen("Overview");
				::World.Contracts.setActiveContract(this.Contract);
			}
		});
		this.m.States.push({
			ID = "Running",

			function start() {
				if (!::Legends.S.isNull(this.Contract.m.Destination)) {
					this.Contract.m.Destination.getSprite("selection").Visible = true;
					this.Contract.m.Destination.setOnCombatWithPlayerCallback(this.onDestinationAttacked.bindenv(this));
				}
			}

			function update() {
				if (::Legends.S.isNull(this.Contract.m.Destination)) {
					this.Contract.setScreen("Burned");
					::World.Contracts.showActiveContract();
					this.Contract.setState("Return");
					return;
				}

				if (!this.Contract.isPlayerAt(this.Contract.m.Destination)) {
					this.TempFlags.set("AlreadyVisited", false);
				} else if (!this.TempFlags.get("AlreadyVisited")) {
					this.Contract.setScreen("Approach");
					::World.Contracts.showActiveContract();
				}
			}

			function onDestinationAttacked(_dest, _isPlayerAttacking = true) {
				if (!this.TempFlags.get("IsAttacking")) {
					this.Contract.setScreen("Approach");
					::World.Contracts.showActiveContract();
					return;
				}

				this.TempFlags.set("IsAttacking", false);
				local tile = this.Contract.m.Destination.getTile();
				local faction = ::World.FactionManager.getFactionOfType(::Const.FactionType.Beasts).getID();
				local p = ::Const.Tactical.CombatInfo.getClone();
				p.Music = ::Const.Music.BeastsTracks;
				p.TerrainTemplate = ::Const.World.TerrainTacticalTemplate[tile.TacticalType];
				p.Tile = tile;
				p.CombatID = "EradicateNest";
				p.PlayerDeploymentType = ::Const.Tactical.DeploymentType.Line;
				p.EnemyDeploymentType = ::Const.Tactical.DeploymentType.Line;
				p.LegendSpiderEggs = true;

				local queen = clone ::Const.World.Spawn.Troops.LegendSpiderQueen;
				queen.Faction <- faction;
				queen.Name <- "";
				p.Entities.push(queen);
				::Const.World.Common.addUnitsToCombat(p.Entities, ::Const.World.Spawn.LegendSpiderBrood, 100 * this.Contract.getDifficultyMult() * this.Contract.getScaledDifficultyMult(), faction, this.Contract.getMinibossModifier());
				::World.Contracts.startScriptedCombat(p, true, true, true);
			}

			function onCombatVictory(_combatID) {
				if (_combatID == "EradicateNest") {
					this.Contract.m.Destination.die();
					this.Contract.m.Destination = null;
				}
			}
		});
		this.m.States.push({
			ID = "Return",

			function start() {
				this.Contract.m.BulletpointsObjectives = [
					"Return to " + this.Contract.m.Home.getName()
				];
				this.Contract.m.Home.getSprite("selection").Visible = true;
			}

			function update() {
				if (this.Contract.isPlayerAt(this.Contract.m.Home)) {
					this.Contract.setScreen("Success");
					::World.Contracts.showActiveContract();
				}
			}
		});
	}

	function createScreens() {
		this.importScreens(::Const.Contracts.NegotiationDefault);
		this.importScreens(::Const.Contracts.Overview);
		this.m.Screens.push({
			ID = "Task",
			Title = "Eradicate Nest",
			Text = "[img]gfx/ui/events/event_45.png[/img]{%employer% has a map of the woods around %origin% spread across the table, a good third of it crossed out in charcoal.%SPEECH_ON%Every mark is a patrol, a woodcutter\'s camp or a hunting party that went in and didn\'t come out. I assumed webknechts, and sent men to clear them. Two came back. They tell me the nest is the size of a village and that something sits in the middle of it laying eggs faster than we can burn them.%SPEECH_OFF%%They_employer% taps the largest of the charcoal marks.%SPEECH_ON%I want it gone. The nest, the eggs and above all the mother. Burn it until there\'s nothing left to crawl out. Are you interested, sellsword?%SPEECH_OFF% | You find %employer% at a window, watching a cart of wrapped bodies roll through the yard. A few of the shrouds are far too small to hold a whole man.%SPEECH_ON%That\'s what\'s left of my foresters. The spiders took what they wanted and left the rest hanging for us to find. There\'s a brood mother in those woods, sellsword, a webherrin, and as long as she lives there\'ll be more of them every week.%SPEECH_OFF%%They_employer% turns from the window.%SPEECH_ON%Find her nest %direction% of %origin% and put it to the torch. I pay well for work nobody else will take.%SPEECH_OFF%}",
			Image = "",
			List = [],
			ShowEmployer = true,
			ShowDifficulty = true,
			Options = [
				{
					Text = "{Fighting this won\'t come cheap. | I trust you\'ll pay amply for this. | Let\'s talk money.}",
					function getResult() {
						return "Negotiation";
					}
				},
				{
					Text = "{This isn\'t worth it. | We have other obligations.}",
					function getResult() {
						::World.Contracts.removeContract(this.Contract);
						return 0;
					}
				}
			],

			function start() {}
		});
		this.m.Screens.push({
			ID = "Approach",
			Title = "As you approach...",
			Text = "[img]gfx/ui/events/event_110.png[/img]{The trees ahead are white. Silk hangs from them in sheets thick enough to blot out the sky, strung with pale clutches of eggs and the husks of whatever was caught here last. No birds sing, nothing moves on the ground.\n\n At the heart of it something very large shifts its weight, and all through the webbing a thousand strands begin to tremble.}",
			Image = "",
			List = [],
			Options = [
				{
					Text = "{To arms! | Burn it all!}",
					function getResult() {
						this.TempFlags.set("AlreadyVisited", true);
						this.TempFlags.set("IsAttacking", true);
						this.Contract.getActiveState().onDestinationAttacked(this.Contract.m.Destination);
						return 0;
					}
				},
				{
					Text = "Fall back!",
					function getResult() {
						this.TempFlags.set("AlreadyVisited", true);
						return 0;
					}
				}
			],

			function start() {}
		});
		this.m.Screens.push({
			ID = "Burned",
			Title = "After the battle...",
			Text = "[img]gfx/ui/events/event_123.png[/img]{The webherrin lies on her back with her legs folded in, and without her the nest is only silk. The men put torches to it from every side. It goes up fast and burns with a hiss, the egg clutches bursting one after another in the heat.\n\n You wait until the last of it has fallen in on itself, and have the ashes kicked through for anything worth carrying before turning the %companyname% back toward %townname%.}",
			Image = "",
			List = [],
			Options = [
				{
					Text = "Time to collect our pay.",
					function getResult() {
						return 0;
					}
				}
			],

			function start() {
				local loot = [
					"misc/spider_silk_item",
					"misc/spider_silk_item",
					"misc/poison_gland_item",
					"loot/webbed_valuables_item"
				];

				for (local i = 0; i < 3; i++) {
					local item = ::new("scripts/items/" + ::Legends.Array.rand(loot));
					::World.Assets.getStash().add(item);
					this.List.push({
						id = 10,
						icon = "ui/items/" + item.getIcon(),
						text = "You gain " + ::Const.Strings.getArticle(item.getName()) + item.getName()
					});
				}
			}
		});
		this.m.Screens.push({
			ID = "Success",
			Title = "On your return...",
			Text = "[img]gfx/ui/events/event_04.png[/img]{%employer% smells the smoke on you before you\'ve said a word.%SPEECH_ON%So it\'s done. My scouts saw the fire from the walls and I didn\'t dare believe it until now.%SPEECH_OFF%%They_employer% has the chest brought in and counts out %reward_completion% crowns in front of you.%SPEECH_ON%I\'ll have the woods opened again within the week. You have my thanks, sellsword, for whatever that\'s worth to your kind.%SPEECH_OFF% | You drop a severed leg as long as a spear on %employer%\'s table. %They_employer% looks at it for a good while.%SPEECH_ON%That\'s from the mother?%SPEECH_OFF%You nod.%SPEECH_ON%Then I\'ve underpaid you, though I don\'t intend to correct that. Take your %reward_completion% crowns, and take that thing with you when you leave.%SPEECH_OFF%}",
			Image = "",
			List = [],
			ShowEmployer = true,
			Options = [
				{
					Text = "Crowns well deserved.",
					function getResult() {
						::World.Assets.addBusinessReputation(::Const.World.Assets.ReputationOnContractSuccess);
						::World.Assets.addMoney(this.Contract.m.Payment.getOnCompletion());
						::World.FactionManager.getFaction(this.Contract.getFaction()).addPlayerRelation(::Const.World.Assets.RelationNobleContractSuccess, "Destroyed a webknecht nest");
						::World.Contracts.finishActiveContract();
						return 0;
					}
				}
			],

			function start() {
				this.List.push({
					id = 10,
					icon = "ui/icons/asset_money.png",
					text = "You gain [color=" + ::Const.UI.Color.PositiveEventValue + "]" + this.Contract.m.Payment.getOnCompletion() + "[/color] Crowns"
				});
			}
		});
	}

	function onPrepareVariables(_vars) {
		local tile = ::Legends.S.isNull(this.m.Destination) ? this.m.NestTile : this.m.Destination.getTile();
		_vars.push([
			"direction",
			tile == null || this.m.Origin == null ? "" : ::Const.Strings.Direction8[this.m.Origin.getTile().getDirection8To(tile)]
		]);
	}

	function onClear() {
		if (this.m.IsActive) {
			if (!::Legends.S.isNull(this.m.Destination)) {
				this.m.Destination.getSprite("selection").Visible = false;
				this.m.Destination.setOnCombatWithPlayerCallback(null);
			}

			this.m.Home.getSprite("selection").Visible = false;
		}
	}

	function onIsValid() {
		return true;
	}

	function onSerialize(_out) {
		if (!::Legends.S.isNull(this.m.Destination)) {
			_out.writeU32(this.m.Destination.getID());
		} else {
			_out.writeU32(0);
		}

		this.contract.onSerialize(_out);
	}

	function onDeserialize(_in) {
		local destination = _in.readU32();

		if (destination != 0) {
			this.m.Destination = this.WeakTableRef(::World.getEntityByID(destination));
		}

		this.contract.onDeserialize(_in);
	}
});
