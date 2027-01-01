for(local i = ::Const.Strings.EntityNamePlural.len(); i < ::Const.Strings.EntityName.len(); i++)
	::Const.Strings.EntityNamePlural.push(::Const.Strings.EntityName[i]);

::Const.Difficulty = {
	Easy = 0,
	Normal = 1,
	Hard = 2,
	Legendary = 3,
	BuyPriceMult = [
		0.95,
		1.0,
		1.05,
		1.1
	],
	SellPriceMult = [
		1.05,
		1.0,
		0.95,
		0.9
	],
	EnemyMult = [
		0.85,
		1.0,
		1.15,
		1.0
	],
	PaymentMult = [
		1.1,
		1.0,
		0.95,
		0.9
	],
	MinPayments = [
		100,
		50,
		30,
		10
	],
	MinHeadPayments = [
		15,
		10,
		5,
		1
	],
	HealMult = [
		1.0,
		0.66,
		0.33,
		0.1
	],
	RepairMult = [
		1.0,
		0.66,
		0.33,
		0.1
	],
	PassiveRepairMult = [
		1.0,
		1.0,
		1.0,
		1.0
	],
	PassiveStashRepairMult = [
		1.0,
		0.66,
		0.33,
		0.1
	],
	RetreatDefenseBonus = [
		30,
		20,
		10,
		0
	],
	XPMult = [
		1.1,
		1.0,
		1.0,
		1.0
	],
	MaxResources = [
		{
			Food = 300,
			Ammo = 250,
			Medicine = 100,
			ArmorParts = 100
		},
		{
			Food = 250,
			Ammo = 150,
			Medicine = 75,
			ArmorParts = 75
		},
		{
			Food = 200,
			Ammo = 100,
			Medicine = 50,
			ArmorParts = 75
		},
		{
			Food = 100,
			Ammo = 75,
			Medicine = 30,
			ArmorParts = 50
		}
	]
};

// Lookup table for default faction
::Const.EntityFaction <- [];

for (local i = -1; i < ::Const.EntityIcon.len(); i++) {
	::Const.EntityFaction.push(::Const.EntityType.getDefaultFaction(i));
}

::Const.EntityType.addNew <- function (_icon, _name, _plural, _faction = ::Const.FactionType.Generic) {
	local id = ::Const.EntityIcon.len();
	::Const.EntityIcon.push(_icon);
	::Const.Strings.EntityName.push(_name);
	::Const.Strings.EntityNamePlural.push(_plural);
	::Const.EntityFaction.push(_faction);
	return id;
}

::Const.EntityType.getDefaultFaction = function (_id) {
	if (_id < ::Const.EntityFaction.len() - 1)
		return ::Const.EntityFaction[_id + 1];
	return ::Const.FactionType.Generic;
}

::Const.EntityType.BanditRabble <-
	::Const.EntityType.addNew("rabble_orientation", "Bandit Rabble", "Bandit Rabble", ::Const.FactionType.Bandits);
::Const.EntityType.LegendCat <-
	::Const.EntityType.addNew("cat_orientation", "Cat", "Cats");
::Const.EntityType.LegendOrcElite <-
	::Const.EntityType.addNew("orc_elite_orientation", "Orc Dreadnought", "Orc Dreadnoughts", ::Const.FactionType.Orcs);
::Const.EntityType.LegendOrcTyrant <-
	::Const.EntityType.addNew("orc_elite_orientation", "Orc Tyrant", "Orc Tyrants", ::Const.FactionType.Orcs);
::Const.EntityType.LegendOrcBehemoth <-
	::Const.EntityType.addNew("orc_behemoth_orientation", "Orc Behemoth", "Orc Behemoths", ::Const.FactionType.Orcs);
::Const.EntityType.LegendOrcMadBerserker <-
	::Const.EntityType.addNew("orc_03_orientation", "Orc Mad Berserker", "Orc Mad Berserkers", ::Const.FactionType.Orcs);
::Const.EntityType.LegendWhiteDirewolf <-
	::Const.EntityType.addNew("white_direwolf_orientation", "White Direwolf", "White Direwolves", ::Const.FactionType.Beasts);
::Const.EntityType.LegendSkinGhoul <-
	::Const.EntityType.addNew("skin_ghoul_orientation", "Skin Ghoul", "Skin Ghouls", ::Const.FactionType.Beasts);
::Const.EntityType.LegendStollwurm <-
	::Const.EntityType.addNew("stollwurm_orientation", "Stollwurm", "Stollwurmer", ::Const.FactionType.Beasts);
::Const.EntityType.LegendRockUnhold <-
	::Const.EntityType.addNew("rock_unhold_orientation", "Rock Unhold", "Rock Unholds", ::Const.FactionType.Beasts);
::Const.EntityType.LegendRedbackSpider <-
	::Const.EntityType.addNew("redback_spider_orientation", "Redback Spider", "Redback Spiders", ::Const.FactionType.Beasts);
::Const.EntityType.LegendSpiderCluster <-
	::Const.EntityType.addNew("spider_cluster_orientation", "Webknecht Cluster", "Webknecht Clusters", ::Const.FactionType.Beasts);
::Const.EntityType.LegendDemonAlp <-
	::Const.EntityType.addNew("demonalp_orientation", "Demon Alp", "Demon Alps", ::Const.FactionType.Beasts);
::Const.EntityType.LegendHexeLeader <-
	::Const.EntityType.addNew("hexen_leader_orientation", "Hexe Coven Leader", "Hexe Coven Leaders", ::Const.FactionType.Beasts);
::Const.EntityType.LegendGreenwoodSchrat <-
	::Const.EntityType.addNew("greenwood_schrat_orientation", "Heartwood Schrat", "Heartwood Schrats", ::Const.FactionType.Beasts);
::Const.EntityType.LegendGreenwoodSchratSmall <-
	::Const.EntityType.addNew("greenwood_schrat_small_orientation", "Heartwood Sapling", "Heartwood Saplings", ::Const.FactionType.Beasts);
::Const.EntityType.LegendWhiteWarwolf <-
	::Const.EntityType.addNew("white_direwolf_orientation", "White Warwolf", "White Warwolves", ::Const.FactionType.Beasts);
::Const.EntityType.LegendBanshee <-
	::Const.EntityType.addNew("banshee_orientation", "Winselmutter", "Winselmutters", ::Const.FactionType.Undead);
::Const.EntityType.LegendDemonHound <-
	::Const.EntityType.addNew("hollenhound_orientation", "Höllenhund", "Höllenhunds", ::Const.FactionType.Undead);
::Const.EntityType.LegendVampireLord <-
	::Const.EntityType.addNew("vampire_lord_orientation", "Necrosavant Lord", "Necrosavant Lords", ::Const.FactionType.Undead);
::Const.EntityType.LegendRobberBaron <-
	::Const.EntityType.addNew("banditwarlord_orientation", "Robber Baron", "Robber Barons", ::Const.FactionType.Bandits);
::Const.EntityType.LegendPeasantButcher <-
	::Const.EntityType.addNew("butcher_orientation", "Butcher", "Butchers", ::Const.FactionType.Settlement);
::Const.EntityType.LegendPeasantBlacksmith <-
	::Const.EntityType.addNew("blacksmith_orientation", "Blacksmith", "Blacksmiths", ::Const.FactionType.Settlement);
::Const.EntityType.LegendPeasantMonk <-
	::Const.EntityType.addNew("monk_orientation", "Monk", "Monks", ::Const.FactionType.Settlement);
::Const.EntityType.LegendPeasantFarmhand <-
	::Const.EntityType.addNew("farmhand_orientation", "Farmhand", "Farmhands", ::Const.FactionType.Settlement);
::Const.EntityType.LegendPeasantMinstrel <-
	::Const.EntityType.addNew("minstrel_orientation", "Minstrel", "Minstrels", ::Const.FactionType.Settlement);
::Const.EntityType.LegendPeasantPoacher <-
	::Const.EntityType.addNew("poacher_orientation", "Poacher", "Poachers", ::Const.FactionType.Settlement);
::Const.EntityType.LegendPeasantWoodsman <-
	::Const.EntityType.addNew("woodcutter_orientation", "Woodcutter", "Woodsfolk", ::Const.FactionType.Settlement);
::Const.EntityType.LegendPeasantMiner <-
	::Const.EntityType.addNew("miner_orientation", "Miner", "Miners", ::Const.FactionType.Settlement);
::Const.EntityType.LegendPeasantSquire <-
	::Const.EntityType.addNew("squire_orientation", "Squire", "Squires", ::Const.FactionType.Settlement);
::Const.EntityType.LegendPeasantWitchHunter <-
	::Const.EntityType.addNew("witchhunter_orientation", "Witch Hunter", "Witch Hunters", ::Const.FactionType.Settlement);
::Const.EntityType.LegendHalberdier <-
	::Const.EntityType.addNew("halberdier_orientation", "Halberdier", "Halberdiers", ::Const.FactionType.NobleHouse);
::Const.EntityType.LegendSlinger <-
	::Const.EntityType.addNew("slinger_orientation", "Slinger", "Slingers", ::Const.FactionType.NobleHouse);
::Const.EntityType.LegendFencer <-
	::Const.EntityType.addNew("fencer_orientation", "Fencer", "Fencers", ::Const.FactionType.NobleHouse);
::Const.EntityType.BanditOutrider <-
	::Const.EntityType.addNew("banditoutrider_orientation", "Bandit Outrider", "Bandit Outriders", ::Const.FactionType.Bandits);
::Const.EntityType.LegendBear <-
	::Const.EntityType.addNew("bear_orientation", "Bear", "Bears", ::Const.FactionType.Beasts);
::Const.EntityType.LegendCatapult <-
	::Const.EntityType.addNew("catapult_01_orientation", "Catapult", "Catapults");
::Const.EntityType.LegendHorse <-
	::Const.EntityType.addNew("horse_orientation", "Horse", "Horses");
::Const.EntityType.SkeletonGladiator <-
	::Const.EntityType.addNew("ancient_gladiator_orientation", "Ancient Gladiator", "Ancient Gladiators", ::Const.FactionType.Undead);
::Const.EntityType.BanditRabblePoacher <-
	::Const.EntityType.addNew("rabble_poacher_orientation", "Bandit Rabble Poacher", "Bandit Rabble Poachers", ::Const.FactionType.Bandits);
::Const.EntityType.BanditVermes <-
	::Const.EntityType.addNew("bandit_raider_orientation", "Infected Bandit", "Bandit Vermes", ::Const.FactionType.Bandits);
::Const.EntityType.LegendManhunter <-
	::Const.EntityType.addNew("nomad_02_orientation", "Manhunter", "Manhunters", ::Const.FactionType.OrientalCityState);
::Const.EntityType.LegendManhunterVeteran <-
	::Const.EntityType.addNew("nomad_05_orientation", "Manhunter Veteran", "Manhunter Veterans", ::Const.FactionType.OrientalCityState);
::Const.EntityType.LegendMummyLight <-
	::Const.EntityType.addNew("mummy_light_orientation", "Embalmed Slave", "Embalmed Slaves", ::Const.FactionType.Undead);
::Const.EntityType.LegendMummyMedium <-
	::Const.EntityType.addNew("mummy_medium_orientation", "Embalmed Soldier", "Embalmed Soldiers", ::Const.FactionType.Undead);
::Const.EntityType.LegendMummyHeavy <-
	::Const.EntityType.addNew("mummy_heavy_orientation", "Embalmed Noble", "Embalmed Nobles", ::Const.FactionType.Undead);
::Const.EntityType.LegendMummyQueen <-
	::Const.EntityType.addNew("mummy_queen_orientation", "Embalmed Queen", "Embalmed Queens", ::Const.FactionType.Undead);
// ::Const.EntityType.KoboldFighter <-
// 	::Const.EntityType.addNew("kobold_fighter_orientation", "Kobold Fighter", "Kobold Fighters", ::Const.FactionType.Goblins);
// ::Const.EntityType.KoboldWolfrider <-
// 	::Const.EntityType.addNew("kobold_wolfrider_orientation", "Kobold Wolfrider", "Kobold Wolfriders", ::Const.FactionType.Goblins);
::Const.EntityType.LegendMummyPriest <-
	::Const.EntityType.addNew("mummy_priest_orientation", "Embalmed Priest", "Embalmed Priests", ::Const.FactionType.Undead);
::Const.EntityType.FreeCompanySpearman <-
	::Const.EntityType.addNew("mercenary_orientation", "Free Company Spearman", "Free Company Spearmen");
::Const.EntityType.FreeCompanySlayer <-
	::Const.EntityType.addNew("mercenary_orientation", "Free Company Slayer", "Free Company Slayers");
::Const.EntityType.FreeCompanyFootman <-
	::Const.EntityType.addNew("mercenary_orientation", "Free Company Footman", "Free Company Footmen");
::Const.EntityType.FreeCompanyArcher <-
	::Const.EntityType.addNew("mercenary_orientation", "Free Company Archer", "Free Company Archers");
::Const.EntityType.FreeCompanyCrossbow <-
	::Const.EntityType.addNew("mercenary_orientation", "Free Company Crossbow", "Free Company Crossbows");
::Const.EntityType.FreeCompanyLongbow <-
	::Const.EntityType.addNew("mercenary_orientation", "Free Company Longbow", "Free Company Longbows");
::Const.EntityType.FreeCompanyBillman <-
	::Const.EntityType.addNew("mercenary_orientation", "Free Company Billman", "Free Company Billmen");
::Const.EntityType.FreeCompanyPikeman <-
	::Const.EntityType.addNew("mercenary_orientation", "Free Company Pikeman", "Free Company Pikemen");
::Const.EntityType.FreeCompanyInfantry <-
	::Const.EntityType.addNew("mercenary_orientation", "Free Company Infantry", "Free Company Infantry");
::Const.EntityType.FreeCompanyLeader <-
	::Const.EntityType.addNew("mercenary_orientation", "Free Company Leader", "Free Company Leaders");
::Const.EntityType.FreeCompanyLeaderLow <-
	::Const.EntityType.addNew("mercenary_orientation", "Free Company Ringleader", "Free Company Ringleaders");
::Const.EntityType.LegendManhunterRanged <-
	::Const.EntityType.addNew("nomad_02_orientation", "Manhunter Handgonner", "Manhunter Handgonners", ::Const.FactionType.OrientalCityState);
::Const.EntityType.LegendManhunterVeteranRanged <-
	::Const.EntityType.addNew("nomad_05_orientation", "Manhunter Veteran Handgonner", "Manhunter Veteran Handgonners", ::Const.FactionType.OrientalCityState);
::Const.EntityType.LegendNobleGuard <-
	::Const.EntityType.addNew("footman_veteran_orientation", "Royal Guard", "Royal Guards", ::Const.FactionType.NobleHouse);
::Const.EntityType.LegendManAtArms <-
	::Const.EntityType.addNew("footman_veteran_orientation", "Veteran Knight", "Veteran Knights", ::Const.FactionType.NobleHouse);
::Const.EntityType.LegendBasiliskDrone <-
	::Const.EntityType.addNew("basilisk_drone_orientation", "Basilisk Drone", "Basilisk Drones", ::Const.FactionType.Beasts);
::Const.EntityType.LegendBasiliskDroneLow <-
	::Const.EntityType.addNew("basilisk_drone_orientation", "Basilisk Drone", "Basilisk Drones", ::Const.FactionType.Beasts);
::Const.EntityType.LegendCaravanPolearm <-
	::Const.EntityType.addNew("caravan_hand_orientation", "Caravan Polearm", "Caravan Polearms", ::Const.FactionType.Settlement);
::Const.EntityType.NobleEliteFootman <-
	::Const.EntityType.addNew("footman_veteran_orientation", "Elite Footman", "Elite Footmen", ::Const.FactionType.NobleHouse);
::Const.EntityType.NoblePollax <-
	::Const.EntityType.addNew("billman_orientation", "Pollaxe", "Pollaxes", ::Const.FactionType.NobleHouse);
::Const.EntityType.NobleSureshot <-
	::Const.EntityType.addNew("arbalester_orientation", "Sureshot", "Sureshots", ::Const.FactionType.NobleHouse);
::Const.EntityType.LegendBasiliskSentry <-
	::Const.EntityType.addNew("basilisk_sentry_orientation", "Basilisk Sentry", "Basilisk Sentries", ::Const.FactionType.Beasts);
::Const.EntityType.LegendSighthound <-
	::Const.EntityType.addNew("dawg_orientation", "Sighthound", "Sighthounds", ::Const.FactionType.OrientalBandits);
::Const.EntityType.LegendArmoredSighthound <-
	::Const.EntityType.addNew("dawg_orientation", "Armored Sighthound", "Armored Sighthound", ::Const.FactionType.OrientalCityState);
::Const.EntityType.LegendEnragedHyena <-
	::Const.EntityType.addNew("enraged_hyena_orientation", "Enraged Hyena", "Enraged Hyenas", ::Const.FactionType.Beasts);
::Const.EntityType.LegendGoblinHarrier <-
	::Const.EntityType.addNew("goblin_harrier_orientation", "Goblin Harrier", "Goblin Harriers", ::Const.FactionType.Goblins);
::Const.EntityType.LegendGoblinFiend <-
	::Const.EntityType.addNew("goblin_fiend_orientation", "Goblin Fiend", "Goblin Fiends", ::Const.FactionType.Goblins);
::Const.EntityType.LegendGoblinAmbusherHigh <-
	::Const.EntityType.addNew("goblin_04_orientation", "Goblin Ambusher", "Goblin Ambushers", ::Const.FactionType.Goblins);
::Const.EntityType.LegendGoblinTribeDefender <-
	::Const.EntityType.addNew("goblin_tribe_defender_orientation", "Goblin Tribe Defender", "Goblin Tribe Defenders", ::Const.FactionType.Goblins);
::Const.EntityType.LegendGoblinDirewolfRider <-
	::Const.EntityType.addNew("goblin_direwolf_rider_orientation", "Direwolf Rider", "Direwolf Riders", ::Const.FactionType.Goblins);
::Const.EntityType.LegendGoblinDirewolfRiderHigh <-
	::Const.EntityType.addNew("goblin_direwolf_rider_orientation", "Direwolf Rider", "Direwolf Riders", ::Const.FactionType.Goblins);
::Const.EntityType.LegendGoblinWhiteDirewolfRider <-
	::Const.EntityType.addNew("goblin_white_direwolf_rider_orientation", "White Direwolf Rider", "White Direwolf Riders", ::Const.FactionType.Goblins);
::Const.EntityType.LegendGoblinWitchDoctor <-
	::Const.EntityType.addNew("goblin_witchdoctor_orientation", "Goblin Witchdoctor", "Goblin Witchdoctors", ::Const.FactionType.Goblins);
::Const.EntityType.LegendBarbarianPillager <-
	::Const.EntityType.addNew("barbarian_pillager_orientation", "Barbarian Pillager", "Barbarian Pillagers", ::Const.FactionType.Barbarians);
::Const.EntityType.LegendBarbarianBloodletter <-
	::Const.EntityType.addNew("barbarian_marauder_orientation", "Barbarian Bloodletter", "Barbarian Bloodletters", ::Const.FactionType.Barbarians);
::Const.EntityType.LegendBarbarianRunechosen <-
	::Const.EntityType.addNew("barbarian_runechosen_orientation", "Barbarian Runechosen", "Barbarian Runechosen", ::Const.FactionType.Barbarians);
::Const.EntityType.LegendWicht <-
	::Const.EntityType.addNew("wicht_orientation", "Wicht", "Wichts", ::Const.FactionType.Undead);
::Const.EntityType.LegendBanditExecutioner <-
	::Const.EntityType.addNew("bandit_executioner_orientation", "Bandit Executioner", "Bandit Executioners", ::Const.FactionType.Bandits);
::Const.EntityType.LegendBanditExecutionerHigh <-
	::Const.EntityType.addNew("bandit_executioner_orientation", "Bandit Executioner", "Bandit Executioners", ::Const.FactionType.Bandits);
::Const.EntityType.LegendExecutionerHigh <-
	::Const.EntityType.addNew("nomad_05_orientation", "Executioner", "Executioners", ::Const.FactionType.OrientalBandits);
::Const.EntityType.LegendEscapedGladiator <-
	::Const.EntityType.addNew("escaped_gladiator_orientation", "Escaped Gladiator", "Escaped Gladiators", ::Const.FactionType.OrientalBandits);
