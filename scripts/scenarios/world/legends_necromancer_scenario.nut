this.legends_necromancer_scenario <- this.inherit("scripts/scenarios/world/starting_scenario", {
	m = {},

	function create() {
		this.m.ID = "scenario.legends_necromancer";
		this.m.Name = "Necromancer";
		this.m.Description = "[p=c][img]gfx/ui/events/event_29.png[/img][/p][p] What is there to do when you have reached the top? Perhaps more dangers and intrigue await? \n\n[color=#bcad8c]Dark Sway:[/color] Start with a necromancer, two undead and three mortals. The necromancer gains experience faster, but the story ends if he dies. Puppets under your control gain bonus health..\n[color=#bcad8c]Morbid Company:[/color] Cultists, Gravediggers, Graverobbers and Anatomists will flock to join you. Cannot hire pious backgrounds.\n[color=#bcad8c]A Terrible Reputation:[/color] Recruits cannot hate undead, relationships are poor with all factions and degrade slowly each day. Undead are passive towards you, and will steadily gain in relationship over time if betrayed.[/p]";
		this.m.Difficulty = 4;
		this.m.IsFixedLook = true;
		this.m.StartingRosterTier = ::Const.Roster.getTierForSize(4);
		this.m.RosterTierMax = ::Const.Roster.getTierForSize(27);
		this.m.StartingBusinessReputation = 100;
		this.setRosterReputationTiers(::Const.Roster.createReputationTiers(this.m.StartingBusinessReputation));
		this.starting_scenario.create();
	}

	function onSpawnAssets() {
		local roster = ::World.getPlayerRoster(); //1 necro commander, 2 cultists, 2 puppets and 1 bard
		local names = [];

		for (local i = 0; i < 6; i++) {
			local bro = roster.create("scripts/entity/tactical/player");
			if (::Legends.Traits.has(bro, ::Legends.Trait.HateUndead)) {
				::Legends.Traits.remove(bro, ::Legends.Trait.HateUndead);
			}
			bro.m.HireTime = ::Time.getVirtualTimeF();

			while (names.find(bro.getNameOnly()) != null) {
				bro.setName(::Const.Strings.CharacterNames[::Math.rand(0, ::Const.Strings.CharacterNames.len() - 1)]);
			}

			names.push(bro.getNameOnly());
		}

		local bros = roster.getAll();
		bros[0].setStartValuesEx([::Legends.Background.LegendCommanderNecromancer]); //starts @ lvl 3
		bros[0].setPlaceInFormation(4);
		bros[0].setVeteranPerks(2);
		bros[0].getSprite("miniboss").setBrush("bust_miniboss_undead");
		bros[0].getSprite("socket").setBrush("bust_base_undead");
		bros[0].getFlags().set("IsPlayerCharacter", true);
		::Legends.Traits.grant(bros[0], ::Legends.Trait.Player);
		::Legends.Perks.grant(bros[0], ::Legends.Perk.LegendRaiseUndead);

		bros[1].setStartValuesEx([::Legends.Background.LegendPuppet]); //unsure what this guy is supposed to be, the starting lineup may need changes
		bros[1].setPlaceInFormation(5);
		bros[1].setVeteranPerks(2);
		bros[1].getSprite("socket").setBrush("bust_base_undead");
		bros[1].getBackground().m.RawDescription = "You found %name% down on their luck behind an Inn in the middle of nowhere... they had long since fallen asleep from the dagger between their ribs. But you took pity and offered them a place in your latest scheme. They would be a fool to refuse, after all.";
		local items = bros[1].getItems();
		items.unequip(items.getItemAtSlot(::Const.ItemSlot.Mainhand));
		items.unequip(items.getItemAtSlot(::Const.ItemSlot.Head));
		items.unequip(items.getItemAtSlot(::Const.ItemSlot.Body));
		items.equip(this.new("scripts/items/weapons/legend_mystic_staff"));
		items.equip(::Legends.Items.pickHelmet([
			[1, ::Legends.Helmet.Standard.wizard_hat]
		]));
		items.equip(::Legends.Items.pickArmor([
			[1, ::Legends.Armor.Standard.wizard_robe]
		]));

		bros[2].setStartValuesEx([::Legends.Background.Juggler]);
		bros[2].setPlaceInFormation(3);
		bros[2].setVeteranPerks(2);
		bros[2].getSprite("socket").setBrush("bust_base_undead");
		bros[2].getBackground().m.RawDescription = "%name% is a character of stunning vocal range - when you heard them sing in that graveyard you couldn't resist to allure them with the promise of fame and glory on the stage!";
		local items = bros[2].getItems();
		items.unequip(items.getItemAtSlot(::Const.ItemSlot.Mainhand));
		items.unequip(items.getItemAtSlot(::Const.ItemSlot.Head));
		items.unequip(items.getItemAtSlot(::Const.ItemSlot.Body));
		items.equip(this.new("scripts/items/weapons/throwing_axe"));
		items.equip(::Legends.Items.pickHelmet([
			[1, ::Legends.Helmet.Standard.jesters_hat]
		]));
		items.equip(::Legends.Items.pickArmor([
			[1, ::Legends.Armor.Standard.noble_tunic]
		]));

		bros[3].setStartValuesEx([::Legends.Background.Minstrel]);
		bros[3].setPlaceInFormation(12);
		bros[3].setVeteranPerks(2);
		bros[3].m.PerkPoints = 2;
		bros[3].m.LevelUps = 2;
		bros[3].m.Level = 3;
		bros[3].getBackground().m.RawDescription = "A loyal servant and helper, you tasked %name% with keeping and distributing the \'wages\' for the actors. Until recently this was an easy task.";

		bros[4].setStartValuesEx([::Legends.Background.Cultist]);
		bros[4].setPlaceInFormation(11);
		bros[4].setVeteranPerks(2);
		bros[4].getSprite("socket").setBrush("bust_base_undead");

		bros[5].setStartValuesEx([::Legends.Background.Cultist]);
		bros[5].setPlaceInFormation(13);
		bros[5].setVeteranPerks(2);
		bros[5].getSprite("socket").setBrush("bust_base_undead");

		//Starting stash
		::World.Assets.getStash().add(this.new("scripts/items/supplies/strange_meat_item"));
		::World.Assets.getStash().add(this.new("scripts/items/supplies/strange_meat_item"));
		::World.Assets.getStash().add(this.new("scripts/items/supplies/black_marsh_stew_item"));
		::World.Assets.getStash().add(this.new("scripts/items/supplies/ground_grains_item"));
		::World.Assets.getStash().add(this.new("scripts/items/spawns/legend_zombie_item"));
		::World.Assets.m.Money = ::World.Assets.m.Money + 300;
		::World.Assets.m.Medicine = ::World.Assets.m.Medicine + 15;
	}

	function onSpawnPlayer() {
		local villages = ::World.EntityManager.getSettlements().filter(@(_, _village) (!_village.isMilitary() && !_village.isIsolatedFromRoads() && _village.getSize() == 1));
		local randomVillageTile = ::Legends.Array.rand(villages).getTile();

		local navSettings = ::World.getNavigator().createSettings();
		navSettings.ActionPointCosts = ::Const.World.TerrainTypeNavCost_Flat;
		local spawnTile = randomVillageTile;
		do {
			local x = ::Math.rand(::Math.max(2, randomVillageTile.SquareCoords.X - 4), ::Math.min(::Const.World.Settings.SizeX - 2, randomVillageTile.SquareCoords.X + 4));
			local y = ::Math.rand(::Math.max(2, randomVillageTile.SquareCoords.Y - 4), ::Math.min(::Const.World.Settings.SizeY - 2, randomVillageTile.SquareCoords.Y + 4));

			if (::World.isValidTileSquare(x, y)) {
				local tile = ::World.getTileSquare(x, y);
				local allowedTileTypes = [::Const.World.TerrainType.Plains, ::Const.World.TerrainType.Snow, ::Const.World.TerrainType.Steppe, ::Const.World.TerrainType.Tundra];

				if (allowedTileTypes.find(tile.Type) != null && !tile.IsOccupied && tile.getDistanceTo(randomVillageTile) > 1) {
					if (!::World.getNavigator().findPath(tile, randomVillageTile, navSettings, 0).isEmpty()) {
						spawnTile = tile;
						break;
					}
				}
			}
		} while (1);

		::World.State.m.Player = ::World.spawnEntity("scripts/entity/world/player_party", spawnTile.Coords.X, spawnTile.Coords.Y);
		this.updateLook();
		::World.getCamera().setPos(::World.State.m.Player.getPos());
		::Time.scheduleEvent(::TimeUnit.Real, 1000, function (_tag) {
			::Music.setTrackList(["music/retirement_02.ogg"], ::Const.Music.CrossFadeTime);
			::World.Events.fire("event.legend_solo_necro_intro_event"); //starting event
		}, null);

		//Relations: 0 = hostile, 100 = allied
		local factions = [];
		factions.extend(::World.FactionManager.getFactionsOfType(::Const.FactionType.NobleHouse));
		factions.extend(::World.FactionManager.getFactionsOfType(::Const.FactionType.OrientalCityState));
		factions.extend(::World.FactionManager.getFactionsOfType(::Const.FactionType.Settlement));
		foreach (f in factions) {
			f.addPlayerRelation(-20.0, "Mistrustful of suspicious types");
		}
	}

	function onCombatFinished() {
		return ::World.getPlayerRoster().getAll().filter(@(_, _bro) (_bro.getFlags().get("IsPlayerCharacter"))).len() > 0;
	}

	function onHiredByScenario(_bro) {
		_bro.getSprite("socket").setBrush("bust_base_undead");
	}

	function onUpdateHiringRoster(_roster) {
		foreach (bro in _roster.getAll().filter(@(_, _bro) (_bro.getBackground().isBackgroundType(::Const.BackgroundType.Crusader)))) {
			_roster.remove(bro);
		}
		this.addBroToRoster(_roster, ::Legends.Background.Anatomist, 5);
		this.addBroToRoster(_roster, ::Legends.Background.Cultist, 4);
		this.addBroToRoster(_roster, ::Legends.Background.Gravedigger, 4);
		this.addBroToRoster(_roster, ::Legends.Background.Graverobber, 4);
	}

	function onNewDay() {
		foreach (_ in ::World.getPlayerRoster().getAll()) {
			local factions = [];
			factions.extend(::World.FactionManager.getFactionsOfType(::Const.FactionType.NobleHouse));
			factions.extend(::World.FactionManager.getFactionsOfType(::Const.FactionType.Settlement));
			factions.extend(::World.FactionManager.getFactionsOfType(::Const.FactionType.OrientalCityState));
			foreach (faction in factions) {
				//Relations: 0 = hostile, 100 = allied
				if (faction.m.PlayerRelation > 30) {
					faction.m.PlayerRelation = ::Math.minf(100.0, ::Math.max(0.0, faction.m.PlayerRelation - 0.1));  //-0.1 reputation per day per unit in company.
					faction.updatePlayerRelation();
				}
			}
		}
	}
});
