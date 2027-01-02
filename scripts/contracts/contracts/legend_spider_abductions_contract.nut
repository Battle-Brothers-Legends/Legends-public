this.legend_spider_abductions_contract <- this.inherit("scripts/contracts/contract", {
	m = {
		Destination = null,
		SpiderNestTile = null,
		PaymentModifier = 1,
		Dude = null
	},

	function create() {
		this.contract.create();
		this.m.Type = "contract.legend_spider_abductions";
		this.m.Name = "Horror In The Woods";
		this.m.TimeOut = ::Time.getVirtualTimeF() + ::World.getTime().SecondsPerDay * 7.0;
		this.m.DescriptionTemplates = [
			"Few things elicit such horror as the webknechts, especially when they grow large enough to start abducting fully-grown townsfolk.",
			"Spider abductions are yet another nightmare come to life, with local reports of hapless victims ensnared in webs being dragged away into the darkness.",
			"Disturbing reports of people being seized in the night by eight-legged horrors are the talk of the town.",
			"For those who tread the forest paths, the threat of being ensnared in sticky silk and spirited away by arachnid fiends fills their waking hours with dread.",
			"Spider abduction is a grim fate that befalls those who wander too far from safety, their screams drowned out by the cacophony of chirping crickets and rustling leaves as they are dragged away.",
			"Those taken by the webspinners into the trees never return, for the forest holds secrets darker than night.",
		];
	}

	function onImportIntro() {
		this.importSettlementIntro();
	}

	function start() {
		if (this.m.SpiderNestTile == null || this.m.SpiderNestTile.IsOccupied) {
			local playerTile = ::World.State.getPlayer().getTile();
			local excluded = ::Const.World.getAllTerrainTypesExcept([::Const.World.TerrainType.Forest, ::Const.World.TerrainType.LeaveForest, ::Const.World.TerrainType.AutumnForest]);
			this.m.SpiderNestTile = this.getTileToSpawnLocation(playerTile, 6, 12, excluded, false);
		}

		if (!this.m.Flags.has("NumAbductees")) {
			this.m.Flags.set("NumAbductees", ::Math.rand(3, 6));
			this.m.Flags.set("LaterSurvivors", ::Math.rand(0, 2));
		}

		this.m.Payment.Pool = 200 * this.getPaymentMult() * ::Math.pow(this.getDifficultyMult(), ::Const.World.Assets.ContractRewardPOW) * this.getReputationToPaymentMult();

		if (::Math.rand(1, 100) <= 33) {
			this.m.Payment.Completion = 0.75;
			this.m.Payment.Advance = 0.25;
		} else {
			this.m.Payment.Completion = 1.0;
		}

		this.contract.start();
	}

	// paid on top of the flat reward for every townsfolk brought back alive
	function getVillagerBonus() {
		return ::Math.round(this.m.Payment.Pool * 0.6);
	}

	function getSurvivors() {
		return ::World.getGuestRoster().getAll().filter(@(_, _g) _g.getFlags().get("IsSpiderAbductee"));
	}

	function createAbductee() {
		local villager = ::World.getGuestRoster().create("scripts/entity/tactical/humans/envoy");
		local items = villager.getItems();
		items.equip(::Legends.Items.pickArmor([
			[1, ::Legends.Armor.Standard.linen_tunic]
		]));
		items.equip(::Legends.Items.pickHelmet([
			[1, ::Legends.Helmet.Standard.feathered_hat],
			[2, ::Legends.Helmet.None]
		]));
		villager.setName("Abducted Villager");
		villager.setFaction(1);
		villager.getFlags().add("IsSpiderAbductee", true);
		return villager;
	}

	function createStates() {
		this.m.States.push({
			ID = "Offer",

			function start() {
				// TODO: intermediary steps to investigate site before finding the nest
				// TODO: Special scenarios: Redback / Spider Queen / Kobold Ambush
				this.Contract.m.BulletpointsObjectives = [
					"Destroy the Webknecht Nest near " + this.Contract.m.Home.getName(),
					"Free any townsfolk you find",
					"Get %bonus% crowns for every one of them you bring back alive"
				];

				if (::Math.rand(1, 100) <= ::Const.Contracts.Settings.IntroChance) {
					this.Contract.setScreen("Intro");
				} else {
					this.Contract.setScreen("Task");
				}
			}

			function end() {
				::World.Assets.addMoney(this.Contract.m.Payment.getInAdvance());
				if (this.Contract.m.SpiderNestTile == null || this.Contract.m.SpiderNestTile.IsOccupied) {
					local playerTile = ::World.State.getPlayer().getTile();
					local excluded = ::Const.World.getAllTerrainTypesExcept([::Const.World.TerrainType.Forest, ::Const.World.TerrainType.LeaveForest, ::Const.World.TerrainType.AutumnForest]);
					this.Contract.m.SpiderNestTile = this.Contract.getTileToSpawnLocation(playerTile, 6, 12, excluded, false);
				}

				// Setup Spider Nest
				local tile = this.Contract.m.SpiderNestTile;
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
				if (this.Contract.m.Destination != null && !this.Contract.m.Destination.isNull()) {
					this.Contract.m.Destination.getSprite("selection").Visible = true;
					this.Contract.m.Destination.setOnCombatWithPlayerCallback(this.onDestinationAttacked.bindenv(this));
				}
			}

			function update() {
				// if (!this.TempFlags.get("IsNestReached") && !this.TempFlags.get("IsNestEntered") && this.Contract.isPlayerAt(this.Contract.m.Destination))
				// {
				// 	this.TempFlags.set("IsNestReached", true);
				// 	this.Contract.setScreen("Nest1");
				// 	::World.Contracts.showActiveContract();
				// }

				// TODO: Handle "successful retreat" (player rescued the townsfolk and retreated without destroying the nest)

				if (this.Contract.m.Destination != null && !this.Contract.m.Destination.isNull()) {
					if (this.Contract.isPlayerAt(this.Contract.m.Destination)) {
						if (!this.TempFlags.get("AlreadyVisited")) {
							this.Contract.setScreen(this.Flags.get("IsComingBackLater") ? "NestLater" : "Nest1");
							::World.Contracts.showActiveContract();
						}
					} else {
						this.TempFlags.set("AlreadyVisited", false);
					}
				}

				if (::Legends.S.isNull(this.Contract.m.Destination)) {
					this.Contract.setScreen(this.Flags.get("IsComingBackLater") ? "NestDestroyedLater" : "NestDestroyed");
					::World.Contracts.showActiveContract();
					this.Contract.setState("Return");
				}
			}

			function onDestinationAttacked(_dest, _isPlayerAttacking = true) {
				// if (!this.Flags.get("IsAttackDialogTriggered"))
				// {
				// 	this.Flags.set("IsAttackDialogTriggered", true);
				// 	this.Contract.setScreen("Nest1");
				// 	::World.Contracts.showActiveContract();
				// }
				if (this.Flags.get("IsComingBackLater")) {
					if (!this.Flags.get("IsAttackingNest")) {
						this.Contract.setScreen("NestLater");
						::World.Contracts.showActiveContract();
						return;
					}

					// the spiders are home and the captives are long since dragged off, so this is a plain fight
					local tile = this.Contract.m.Destination.getTile();
					local p = ::Const.Tactical.CombatInfo.getClone();
					p.Music = ::Const.Music.BeastsTracks;
					p.TerrainTemplate = ::Const.World.TerrainTacticalTemplate[tile.TacticalType];
					p.Tile = tile;
					p.CombatID = "SpiderNestLater";
					p.PlayerDeploymentType = ::Const.Tactical.DeploymentType.Line;
					p.EnemyDeploymentType = ::Const.Tactical.DeploymentType.Line;
					p.LegendSpiderEggs = true;
					::Const.World.Common.addUnitsToCombat(p.Entities, ::Const.World.Spawn.LegendSpiderNest, 70 * this.Contract.getDifficultyMult() * this.Contract.getScaledDifficultyMult(), ::World.FactionManager.getFactionOfType(::Const.FactionType.Beasts).getID());
					::World.Contracts.startScriptedCombat(p, true, true, true);
				} else if (this.Flags.get("IsAttackingNest")) {
					local tile = this.Contract.m.Destination.getTile();
					local p = ::Const.Tactical.CombatInfo.getClone();
					p.Music = ::Const.Music.BeastsTracks;
					p.TerrainTemplate = ::Const.World.TerrainTacticalTemplate[tile.TacticalType];
					p.Tile = tile;
					p.CombatID = "SpiderNest";
					p.PlayerDeploymentType = ::Const.Tactical.DeploymentType.Custom;
					p.EnemyDeploymentType = ::Const.Tactical.DeploymentType.Circle;   //Was 80, but this proved to be almost three fold the difficulty expected. Decreased to 30 as a test on 6/3/24 - Luft
					::Const.World.Common.addUnitsToCombat(p.Entities, ::Const.World.Spawn.LegendSpiderNest, 20 * this.Contract.getDifficultyMult() * this.Contract.getScaledDifficultyMult(), ::World.FactionManager.getFactionOfType(::Const.FactionType.Beasts).getID());

					// TODO: Balance the fight
					// Maybe also add another "ring" of eggs between the player and the surrounding spiders
					local onPlayerDeployment = function (_frontline) {
						// Chance for some of the player's units to start webbed
						foreach (unit in _frontline) {
							if (::Math.rand(1, 6) == 1) {
								::Time.scheduleEvent(::TimeUnit.Real, 50, function (_unit) {
									::Legends.Actives.new(::Legends.Active.Web).onUse(_unit, _unit.getTile());
								}, unit);
							}
						}

						local entities = [];
						local eggs = [];
						local abductees = this.Flags.get("NumAbductees");

						local freeSlots = ::Legends.S.getEmptySlotsInFormation();
						for (local i = 0; i < abductees; i++) {
							local villager = this.Contract.createAbductee();
							villager.setPlaceInFormation(freeSlots.pop());
							villager.setHitpoints(::Math.max(1, ::Math.round(villager.getHitpointsMax() * ::Math.rand(80, 100) * 0.01)));
							::Legends.Effects.grant(villager, ::Legends.Effect.LegendCocooned);
							::Legends.Effects.grant(villager, ::Legends.Effect.SpiderPoison).m.TurnsLeft = 99;
							::Time.scheduleEvent(::TimeUnit.Real, 50, function (_unit) {
								::Legends.Actives.new(::Legends.Active.Web).onUse(_unit, _unit.getTile());
							}, villager);
							entities.push(villager);
						}

						for (local i = 0; i < ::Math.rand(4, 6); i++) {
							local egg = {
								ID = ::Const.EntityType.SpiderEggs,
								Variant = 0,
								Script = "scripts/entity/tactical/enemies/spider_eggs",
								Faction = ::World.FactionManager.getFactionOfType(::Const.FactionType.Beasts).getID(),
								Callback = this.onEggPlaced.bindenv(this)
							};
							eggs.push(egg);
						}

						entities.extend(_frontline);

						// spawn player units, abductees take priority as it may attempting to remove object
						::Tactical.Entities.placePlayersAtCenter(entities); // this is from the tactical_entity_manager

						// Spawn eggs in center
						::Tactical.Entities.spawnEntitiesAtCenter(eggs);

						// Spawn additional ring of eggs / decorations between center and circle of enemies
						local limit = ::Math.rand(20, 30);
						local entityTypes = ([
							[3, "Egg"],
							[5, "CrushedEgg"],
							[2, "BrokenWeb"],
						]);
						for (local i = 0; i < limit; i++) {
							local x = 0, y = 0;
							local tries = 0, tile;

							while (1) {
								x = ::Math.rand(9, 23);
								y = ::Math.rand(9, 23);

								if (x > 13 && x < 19 && y > 13 && y < 19) {
									continue;
								}

								if (::Tactical.isValidTileSquare(x, y) && ::Tactical.getTileSquare(x, y).IsEmpty && !::Tactical.Entities.isTileIsolated(::Tactical.getTileSquare(x, y))) {
									tile = ::Tactical.getTileSquare(x, y);
									break;
								}

								if (++tries >= 500) {
									break;
								}
							}

							if (tile == null) {
								continue;
							}

							switch (::Legends.Array.rollWeighted(entityTypes)[1]) {
								case "Egg":
									local egg = ::Tactical.spawnEntity("scripts/entity/tactical/enemies/spider_eggs", tile.Coords);
									egg.setFaction(::World.FactionManager.getFactionOfType(::Const.FactionType.Beasts).getID());
									egg.setSpawnDelay(1);

									break;

								case "CrushedEgg":
									tile.spawnDetail("nest_01_dead", ::Const.Tactical.DetailFlag.Corpse, ::Math.rand(1, 2) == 1);
									break;

								case "BrokenWeb":
									tile.spawnDetail("web_destroyed");
									break;

								default:
									break;
							}
						}
					};

					p.PlayerDeploymentWithFrontlineCallback = onPlayerDeployment.bindenv(this);
					::World.Contracts.startScriptedCombat(p, false, false, true);
				} else {
					this.Contract.setScreen("Nest1");
					::World.Contracts.showActiveContract();
				}
			}

			function onActorKilled(_actor, _killer, _combatID) {
				if (_actor.getFlags().has("IsSpiderAbductee") && _actor.getFlags().get("IsSpiderAbductee")) {
					::World.getGuestRoster().remove(_actor);
				}
			}

			function onEggPlaced(_entity, _tag) {
				_entity.setSpawnDelay(1); // add a delay so that the eggs don't spawn hatchlings on the very first turn
			}

			function onRetreatedFromCombat(_combatID) {
				// if (_combatID == "SpiderNest")
				// {
				// 	this.Contract.setScreen("Retreat");
				// 	this.Contract.m.Destination.onFinish();
				// 	::World.Contracts.removeContract(this.Contract);
				// }
				if (_combatID == "SpiderNest") {
					// TODO: different outcomes depending on the number of survivors
					// this.Contract.m.Destination.onFinish();
					this.Contract.m.Destination.die();
					this.Contract.m.Destination = null;
				}
			}

			function onCombatVictory(_combatID) {
				if (_combatID == "SpiderNestLater") {
					// a few of the captives are still alive somewhere in the webs
					local freeSlots = ::Legends.S.getEmptySlotsInFormation();

					for (local i = 0; i < this.Flags.get("LaterSurvivors") && freeSlots.len() != 0; i++) {
						this.Contract.createAbductee().setPlaceInFormation(freeSlots.pop());
					}
				}

				if (_combatID == "SpiderNest" || _combatID == "SpiderNestLater") {
					this.Contract.m.Destination.die();
					this.Contract.m.Destination = null;
				}
			}
		});
		this.m.States.push({
			ID = "Return",

			function start() {
				this.Contract.m.BulletpointsObjectives = [
					"Return with the rescued townsfolk to " + this.Contract.m.Home.getName()
				];

				if (!::Legends.S.isNull(this.Contract.m.Destination)) {
					this.Contract.m.Destination.getSprite("selection").Visible = false;
				}

				this.Contract.m.Home.getSprite("selection").Visible = true;
			}

			function update() {
				if (this.Contract.isPlayerAt(this.Contract.m.Home)) {
					if (this.Contract.getSurvivors().len() > 0) {
						this.Contract.setScreen("Success1");
					} else {
						this.Contract.setScreen("Failure1");
					}

					::World.Contracts.showActiveContract();
				}
			}

			function onActorKilled(_actor, _killer, _combatID) {
				if (_actor.getFlags().has("IsSpiderAbductee") && _actor.getFlags().get("IsSpiderAbductee")) {
					::World.getGuestRoster().remove(_actor);
				}
			}
		});
	}

	function createScreens() {
		this.importScreens(::Const.Contracts.NegotiationDefault);
		this.importScreens(::Const.Contracts.Overview);
		this.m.Screens.push({
			ID = "Task",
			Title = "Horror In The Woods",
			Text = "[img]gfx/ui/events/event_62.png[/img]{You enter to find %employer% slumped down in %their_employer% chair as if the world were crushing down on %them_employer%. A small spider no bigger than half a crown begins to climb up %their_employer% cup, only to be detected and sent flying, along with the cup, across the room. The cup bounces off a wall, spilling its contents across the floor as the spider escapes, dazed yet unharmed, from the flood of wine now escaping from the vessel. %employer% locks %their_employer% gaze with yours, refusing to move any other part of %their_employer% body except %their_employer% eyes. You ask about the contract, and are met with a hand wave followed by a grunt. A steward quickly steps in, with rehearsed practice and precision.%SPEECH_ON%You must forgive %them_employer%, times have been tough with these nightmares scurrying about. I will keep this short for you - there is a nest somewhere nearby. Find it. Destroy it. Then bring anyone there back here ALIVE.%SPEECH_OFF%The steward makes a special effort to draw attention to that last part, clearly after making the mistake of not doing so with a previous band of mercenaries... | A steward ushers you into a fine study, where %employer% sits in an ornate chair facing a crackling fireplace. %They_employer% doesn't seem to notice your arrival, apparently preoccupied with staring vacantly into the flames. You hesitate, unsure whether to approach or not. The steward realizes your predicament and pointedly clears his throat.%SPEECH_ON%Ahem! The, uhm, sellsword you asked for, my Lord?%SPEECH_OFF%%employer% jolts out of %their_employer% reverie and rises to %their_employer% feet. As %they_employer% approaches, you recognize an emotion on %their_employer% face you see far too often with the people you deal with, grief.%SPEECH_ON%A sellsword captain? Yes, yes of course. You are here to deal with the problem. Six... just six days ago, sellsword, my precious Imelda was out practice riding her pony when she was taken by the web creatures. We... we never found her and apparently there have been others. Many, many others recently...%SPEECH_OFF%%Their_employer% voice cracks, and %they_employer% suddenly grabs the front of your shirt. You reflexively reach for your absent sword, which a guard took from you before the meeting. %employer% seems not to notice.%SPEECH_ON%I knew! I knew they were a problem, sellsword! I ignored it... ignored it for far too long, so many other pressing problems you see. Now... this is my punishment.%SPEECH_OFF%A shadow passes over %their_employer% face and %they_employer% releases %their_employer% grip on you. This is just as well as you were thinking of going for the hidden dagger in your boot. %They_employer% turns away, idly running a hand through %their_employer% hair to master %their_employer% emotions. When %they_employer% faces you once again %their_employer% eyes and intent are firm.%SPEECH_ON%Find their nest. Burn it. Burn the whole forest for all I care if that\'s what it takes. Return any survivors you find and you will be handsomely rewarded.%SPEECH_OFF%}",
			Image = "",
			List = [],
			ShowEmployer = true,
			ShowDifficulty = true,
			Options = [
				{
					Text = "{Attacking a webknecht nest is dangerous. This better pay well. | How much are their lives worth to you? | We will rescue them if the pay is right.}",
					function getResult() {
						return "Negotiation";
					}
				},
				{
					Text = "{This isn\'t worth it. | This sounds far too dangerous.}",
					function getResult() {
						::World.Contracts.removeContract(this.Contract);
						return 0;
					}
				}
			],

			function start() {}
		});

		// At the Nest
		this.m.Screens.push({
			ID = "Nest1",
			Title = "As you approach...",
			Text = "[img]gfx/ui/events/event_110.png[/img]{You are drawn to the muffled screams and sobbing prayers of those trapped within the shimmering field of webs. The sticky blanket covering the area is occasionally broken by clusters of eggs and wrapped animals struggling all the same. You pause for a moment, assessing the scene. Aside from the captives, the area seems to be clear of anything with more than four legs.\n\n Now could be your chance...}",
			Image = "",
			List = [],
			Options = [
				{
					Text = "{Rush in!}",
					function getResult() {
						// this.TempFlags.set("IsNestEntered", true);
						this.TempFlags.set("AlreadyVisited", true);
						return "Nest2";
					}
				},
				{
					//For result, 'We'll come back later', how about turning it into a night battle, with 50% of victims already dead, and no large spiders?
					//"You wait until nightfall, when the larger creatures are away hunting for prey. It seems quieter now, many of the victims seem to have expired during the day. Regrettable, but you reckon that if can still grab a few survivors and torch the nest you'll likely get paid the same regardless."
					Text = "{We\'ll come back later.}",
					function getResult() {
						this.TempFlags.set("AlreadyVisited", true);
						this.Flags.set("IsComingBackLater", true);
						return "Nest3";
					}
				}
			],

			function start() {}
		});
		// TODO: Different battle layouts depending on player choice
		this.m.Screens.push({
			ID = "Nest2",
			Title = "At the nest...",
			Text = "[img]gfx/ui/events/event_110.png[/img]{You give the signal and the %companyname% starts to grimly advance toward the trapped victims, wading through webs and eggs along the way, some getting caught in the webs themselves and jumping over the larger clusters of eggs.\n\n The whole nest reverberates like a silent lyre string. At first this is just your movement, but then something further away pulls a different chord. Once, twice then thrice the smaller, faster notes are plucked. With mounting dread you feel the notes being played from a different direction and quickly draw your weapon. They are all around you now, in silent communion with one another as an excited, frantic song is played.\n\n They know you are here.}",
			Image = "",
			List = [],
			Options = [
				{
					Text = "{Defend the townsfolk! | To arms! | Prepare for battle!}",
					function getResult() {
						this.Flags.set("IsAttackingNest", true);
						this.Contract.getActiveState().onDestinationAttacked(this.Contract.m.Destination);
						return 0;
					}
				}
			],

			function start() {}
		});

		this.m.Screens.push({
			ID = "Nest3",
			Title = "At the nest...",
			Text = "[img]gfx/ui/events/event_110.png[/img]{You count the shapes in the webbing, then count the men you have, and give the signal to pull back. There will be a better hour for this. The sobbing follows the company a long way into the trees.\n\n Whatever hunts from this nest will be home again before you return, and it is anyone\'s guess how many of the captives will still be breathing by then.}",
			Image = "",
			List = [],
			Options = [
				{
					Text = "{We can\'t save them if we\'re dead. | Better a few than none at all.}",
					function getResult() {
						return 0;
					}
				}
			],

			function start() {}
		});
		this.m.Screens.push({
			ID = "NestLater",
			Title = "As you approach...",
			Text = "[img]gfx/ui/events/event_110.png[/img]{The nest is quiet now. No screams, no prayers, only the creak of silk under the weight of what hangs in it. Most of the bundles you counted before are gone, and the ones that remain do not move.\n\n The webbing overhead is no longer empty. Shapes shift among the branches, and a great many eyes have already found the %companyname%.}",
			Image = "",
			List = [],
			Options = [
				{
					Text = "{To arms! | Burn it all!}",
					function getResult() {
						this.TempFlags.set("AlreadyVisited", true);
						this.Flags.set("IsAttackingNest", true);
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

			function start() {
				this.Flags.set("IsAttackingNest", false);
			}
		});
		this.m.Screens.push({
			ID = "NestDestroyedLater",
			Title = "After the battle...",
			Text = "[img]gfx/ui/events/event_123.png[/img]{With the last of the webknechts dead, the men go through the nest bundle by bundle, cutting each one open. Most hold only what the spiders left behind.}",
			Image = "",
			List = [],
			Options = [
				{
					Text = "{Back to %townname%! | We\'ve seen enough here.}",
					function getResult() {
						this.Contract.setState("Return");
						return 0;
					}
				}
			],

			function start() {
				local survivors = this.Contract.getSurvivors().len();

				if (survivors == 0) {
					this.Text += "{\n\n Not one of the townsfolk of %townname% is left alive.}";
				} else {
					this.Text += "{\n\n Then one of the bundles kicks. Weak, poisoned and half out of their mind, but alive. You order the %companyname% to escort what is left of the captives back to %townname%.}";
				}

				this.List.push({
					id = 10,
					icon = "ui/icons/relations.png",
					text = format("You found %s out of %s abducted townsfolk alive", ::Const.UI.getColorized(survivors, survivors == 0 ? ::Const.UI.Color.NegativeEventValue : ::Const.UI.Color.PositiveEventValue), ::Const.UI.getColorized(this.Flags.get("NumAbductees"), ::Const.UI.Color.PositiveEventValue))
				});
			}
		});

		this.m.Screens.push({
			ID = "Retreat",
			Title = "At the nest...",
			Text = "{The %companyname% abandons the townsfolk to their doom.}",
			Image = "",
			List = [],
			Options = [
				{
					Text = "{Better them than us.}",
					function getResult() {
						// TODO: clear guest roster of any rescued townsfolk
						return 0;
					}
				}
			],

			function start() {}
		});
		this.m.Screens.push({
			ID = "NestDestroyed",
			Title = "After the battle...",
			Text = "[img]gfx/ui/events/event_123.png[/img]{As the last of the skittering nightmares falls silent, a firm calmness takes over the battlefield. The torn web covering the ground gently breaks apart and drifts to the wind, as if succumbing to its wounds just as its spinners did. A mixture of blood and venom pools under each of the sticky corpses as carrion birds gather nearby, patiently awaiting your departure.\n\n You order the %companyname% to clear out any eggs remaining in the nest and prepare to escort the survivors back to %townname%.}",
			Image = "",
			List = [],
			Options = [
				{
					Text = "{Let\'s get these poor souls back to safety. | We\'ve seen enough here.}",
					function getResult() {
						this.Contract.setState("Return");
						return 0;
					}
				}
			],

			function start() {}
		});

		// Return home
		// TODO: Different outcomes based on the number of survivors
		this.m.Screens.push({
			ID = "Success1",
			Title = "On your return...",
			Text = "[img]gfx/ui/events/event_43.png[/img]{The townsfolk of %townname% offer their gratitude, but %employer% barely registers your presence. %They_employer% paces the length of %their_employer% chambers, dictating a response to some fresh crisis to a scribe, who dutifully jots it all down on a lengthy roll of parchment. The steward quietly pulls you aside and presses a heavy purse into your hands, with no unnecessary words exchanged.\n\n Today's threat may be dealt with, but tomorrow will yield another. But that's just as well - without monsters to kill there'd be no coin to earn.}",
			Image = "",
			List = [],
			Options = [
				{
					Text = "{All in a day\'s work. | I hope to never see a spider again for the rest of my life.}",
					function getResult() {
						local survivors = this.Contract.getSurvivors().len();
						::World.Assets.addBusinessReputation(::Const.World.Assets.ReputationOnContractSuccess);
						::World.Assets.addMoney(this.Contract.m.Payment.getOnCompletion() + survivors * this.Contract.getVillagerBonus());
						::World.FactionManager.getFaction(this.Contract.getFaction()).addPlayerRelation(::Const.World.Assets.RelationCivilianContractSuccess, "Rescued townsfolk from webknechts");

						if (survivors == this.Flags.get("NumAbductees") && ::World.getPlayerRoster().getSize() < ::World.Assets.getBrothersMax()) {
							return "Recruit";
						}

						::World.Contracts.finishActiveContract();
						return 0;
					}
				}
			],

			function start() {
				local survivorCount = this.Contract.getSurvivors().len();

				this.List.push({
					id = 10,
					icon = "ui/icons/relations.png",
					text = format("You rescued %s out of %s abducted townsfolk", ::Const.UI.getColorized(survivorCount, survivorCount == 0 ? ::Const.UI.Color.NegativeEventValue : ::Const.UI.Color.PositiveEventValue), ::Const.UI.getColorized(this.Flags.get("NumAbductees"), ::Const.UI.Color.PositiveEventValue))
				});
				if (survivorCount == this.Flags.get("NumAbductees")) {
					this.Text += "{\n\nAs you leave %employer%\'s chambers, the townsfolk you rescued gather around.%SPEECH_ON%They saved all of us! We thought we were all done for, but they kept us safe.%SPEECH_OFF%Another pipes up.%SPEECH_ON%And not a single one of us was left behind either! All shall hear of the %companyname%!%SPEECH_OFF%The rest of them cheer.}";
					this.Contract.addSituation(this.new("scripts/entity/world/settlements/situations/legend_word_of_mouth_situation"), 5, this.Contract.m.Home, this.List);
				}
				this.List.push({
					id = 10,
					icon = "ui/icons/asset_money.png",
					text = "You gain [color=" + ::Const.UI.Color.PositiveEventValue + "]" + this.Contract.m.Payment.getOnCompletion() + "[/color] Crowns"
				});
				this.List.push({
					id = 10,
					icon = "ui/icons/asset_money.png",
					text = "You gain [color=" + ::Const.UI.Color.PositiveEventValue + "]" + survivorCount * this.Contract.getVillagerBonus() + "[/color] Crowns for the townsfolk you brought back"
				});
			}
		});

		this.m.Screens.push({
			ID = "Recruit",
			Title = "On your return...",
			Text = "[img]gfx/ui/events/event_43.png[/img]{You are counting the purse outside when one of the townsfolk you cut out of the webs catches up with you, still pale and picking silk out of matted hair.%SPEECH_ON%I was dead. We all were, and then you lot walked in and took every last one of us back out. I\'ve nothing here worth more than that. If you\'ll have me, I\'d rather carry a spear for the %companyname% than go back to waiting for the next thing to come out of those woods.%SPEECH_OFF%}",
			Image = "",
			List = [],
			Characters = [],
			Options = [
				{
					Text = "Welcome to the company!",
					function getResult() {
						::World.getPlayerRoster().add(this.Contract.m.Dude);
						::World.getTemporaryRoster().clear();
						this.Contract.m.Dude.onHired();
						this.Contract.m.Dude = null;
						::World.Contracts.finishActiveContract();
						return 0;
					}
				},
				{
					Text = "You\'ll have to find your luck elsewhere.",
					function getResult() {
						::World.getTemporaryRoster().clear();
						this.Contract.m.Dude = null;
						::World.Contracts.finishActiveContract();
						return 0;
					}
				}
			],

			function start() {
				this.Contract.m.Dude = ::World.getTemporaryRoster().create("scripts/entity/tactical/player");
				this.Contract.m.Dude.setStartValuesEx(::Const.CharacterLaborerBackgrounds);
				this.Contract.m.Dude.getBackground().m.RawDescription = "You found %name% cocooned in a webknecht nest, one of the townsfolk the spiders had dragged off. %They% joined the company after you rescued %them%.";
				this.Contract.m.Dude.getBackground().buildDescription(true);
				this.Contract.m.Dude.improveMood(1.0, "Got saved from a webknecht nest by the company");
				this.Contract.m.Dude.worsenMood(0.5, "Almost consumed alive by webknechts");
				this.Characters.push(this.Contract.m.Dude.getImagePath());
			}
		});

		this.m.Screens.push({
			ID = "Failure1",
			Title = "On your return...",
			Text = "[img]gfx/ui/events/event_43.png[/img]{%employer% greets you upon your return to %townname%. The hopeful look on %their_employer% face quickly turns to concern when %they_employer% notices the lack of rescued townsfolk among the %companyname%.%SPEECH_ON%Where are the people who were abducted? You brought them back with you, yes?%SPEECH_OFF%%randombrother% shifts %their_randombrother% weight uncomfortably, notably avoiding all eye contact with %employer%.\n\nAs you begin to explain what happened, %employer% cuts you off with a wave of %their_employer% hand.%SPEECH_ON%We hired you to bring those poor folks back. Surely it is not too much to ask for you to have brought at least one person back safely?%SPEECH_OFF%}",
			Image = "",
			List = [],
			Options = [
				{
					Text = "{Next time you try clearing out a webknecht nest yourself. | It\'s a dangerous world. | At least we made it back alive ourselves.}",
					function getResult() {
						::World.Assets.addMoney(::Math.round(this.Contract.m.Payment.getOnCompletion() * this.Contract.m.PaymentModifier));
						::World.Contracts.finishActiveContract();
						return 0;
					}
				}
			],

			function start() {
				if (::Legends.S.isNull(this.Contract.m.Destination)) {
					this.Text += "\n\n{%employer% lets out a sigh.%SPEECH_ON%Fine, I shall pay half of the agreed payment for at least having destroyed the nest.%SPEECH_OFF%}";
					this.Contract.m.PaymentModifier = 0.5;
				} else {
					this.Text += "\n\n{After a brief moment of consideration, %employer% hands you a paltry sum of crowns.%SPEECH_ON%I don\'t think you deserve this at all, but having risked your lives for this, perhaps you should get something for the trouble.%SPEECH_OFF%}";
					this.Contract.m.PaymentModifier = 0.1;
				}

				this.List.push({
					id = 10,
					icon = "ui/icons/relations.png",
					text = format("You rescued %s out of %s abducted townsfolk", ::Const.UI.getColorized(0, ::Const.UI.Color.NegativeEventValue), ::Const.UI.getColorized(this.Flags.get("NumAbductees"), ::Const.UI.Color.PositiveEventValue))
				});

				this.List.push({
					id = 10,
					icon = "ui/icons/asset_money.png",
					text = "You gain [color=" + ::Const.UI.Color.PositiveEventValue + "]" + ::Math.round(this.Contract.m.Payment.getOnCompletion() * this.Contract.m.PaymentModifier) + "[/color] Crowns"
				});
			}
		});
	}

	function onPrepareVariables(_vars) {
		_vars.push([
			"bonus",
			this.getVillagerBonus()
		]);

		if (::Legends.S.isNull(this.m.Destination)) {
			_vars.push([
				"direction",
				this.m.SpiderNestTile == null ? "" : ::Const.Strings.Direction8[::World.State.getPlayer().getTile().getDirection8To(this.m.SpiderNestTile)]
			]);
		} else {
			_vars.push([
				"direction",
				::Legends.S.isNull(this.m.Destination) ? "" : ::Const.Strings.Direction8[::World.State.getPlayer().getTile().getDirection8To(this.m.Destination.getTile())]
			]);
		}
	}

	function onHomeSet() {}

	function onClear() {
		if (this.m.IsActive) {
			if (!::Legends.S.isNull(this.m.Destination)) {
				this.m.Destination.getSprite("selection").Visible = false;
			}

			this.m.Home.getSprite("selection").Visible = false;

			// Instead of calling getGuestRoster().clear(), only remove guest townsfolk for future compatibility with possible other guests
			local survivors = [];
			foreach (g in ::World.getGuestRoster().getAll()) {
				if (g.getFlags().get("IsSpiderAbductee")) {
					survivors.push(g);
				}
			}
			if (survivors.len() > 0) {
				foreach (g in survivors) {
					::World.getGuestRoster().remove(g);
				}
			}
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
