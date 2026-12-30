if (!("Professions" in ::Legends)) {
    ::Legends.Professions <- {};
}

::Legends.Professions.ProfessionDefObjects <- {};
::Legends.Professions.ProfessionDefs <- {};
::Legends.Professions.LookupMap <- {};

::Legends.Professions.defaultDef <- function(_def) {
    local snakeCase = ::Legends.DefsHelpers.convertToSnakeCase(_def.Const);
    return {
        Const = _def.Const,
        ID = ::format("profession.%s", snakeCase),
        Script = ::format("scripts/skills/professions/profession_%s", snakeCase),
        Name = ::Legends.DefsHelpers.convertToDisplayName(_def.Const),
        Tooltip = ::Const.Strings.ProfessionDescription[_def.Const],
        Icon = ::format("ui/professions/%s.png", snakeCase),
        IconDisabled = ::format("ui/professions/%s_bw.png", snakeCase),
        ScalingArray = [0,0],
        ScalingFactor = 0
    };
};

::Legends.Professions.transformDef <- function (_def) {
    local defaultDef = ::Legends.Professions.defaultDef(_def);
    foreach (key, value in _def) {
        if (key in defaultDef) {
            defaultDef[key] = value; // overwrite
        } else {
            // here's weird situation, we have a slot that was not defined in default, which most likely means bug
            defaultDef[key] <- value;
            ::logWarning(::format("profession '%s' defines unknown field '%s' in professions_defs", defaultDef.ID, key));
        }
    }
    return defaultDef;
};

/**
 * @param _professionDefObjects is an array of profession definitions
 * @param _container is namespace where ids will reside, you can use your own in submods
 */
::Legends.Professions.addProfessionDefObjects <- function (_professionDefObjects, _container = null) {
    if (_container == null)
        _container = ::Legends.Profession;
    foreach (constName, def in _professionDefObjects) {
        def.Const <- constName;
        def = ::Legends.Professions.transformDef(def);
        local hash = ::IO.scriptHashByFilename(def.Script);
        if (hash == null)
            ::logError(::format("%s: hash is null for '%s'", def.Const, def.Script));
        ::Legends.Professions.ProfessionDefObjects[hash] <- def;
        if (def.Const in _container) {
            _container[def.Const] = hash;
        } else {
            _container[def.Const] <- hash;
        }
        ::Legends.Professions.ProfessionDefs[def.Const] <- hash;
        ::Legends.Professions.LookupMap[def.ID] <- def;
    }
};

::Legends.Profession <- {
    LegendAlchemy = {
        ScalingArray = [0, 2], // crafting modifier
        ScalingFactor = 0.5
    },
    LegendAlcoholPreparation = {
        ScalingArray = [0, 2], // crafting modifier
        ScalingFactor = 0.5
    }
    LegendAmmoScrounger = {
        ScalingArray = [0, 0.2], // ammo recovered after combat
        ScalingFactor = 0.1
    },
    LegendAncientKnowledge = {
        ScalingArray = [0, 0.5], // improves minimum quality of ancient runes
        ScalingFactor = 0.05
    },
    LegendAmusingOurselvesToDeath = {
        ScalingArray = [0, 0.1], // mood gain %
        ScalingFactor = 0.5
    },
    LegendBalladeInTheMaking = {
        ScalingArray = [0, 0.1], // renown gain %
        ScalingFactor = 0.5
    },
    LegendBandageBales = {
        ScalingArray = [0, 40], // medicine space
        ScalingFactor = 0.2
    },
    LegendBigGameHunter = {
        ScalingArray = [0, 4], // chance to get a legendary contract
        ScalingFactor = 0.5
    },
    LegendBlackBook = {
        ScalingArray = [0, 0.85, 1.1, 1.3], // gold for champion slain (based on xp gained)
        ScalingFactor = 0.1
    },
    LegendBountyHunter = {
        ScalingArray = [0, 2], // extra named enemy chance
        ScalingFactor = 0.5
    },
    LegendBraggart = {
        ScalingArray = [0, 1], // extra recruits (x1 min x2 max)
        ScalingFactor = 1
    },
    LegendBreadAndGames = {
        ScalingArray = [0, 1.5, 2.0], // number of extra arena fights per day, fractions are a chance (1.15 = +1 and 15% chance of +2)
        ScalingFactor = 0.125
    },
    LegendButcherBarber = {
        ScalingArray = [0, 0.1], // chance to lower the magnitude of gained permanent injury
        ScalingFactor = 0.05
    },
    LegendCarouser = {
        ScalingArray = [0, 1], // extra tavern rumours
        ScalingFactor = 0.5
    },
    LegendCartographer = {
        ScalingArray = [0, 0.85, 1.1, 1.3], // gold for location discovered (scaling * 100-400 based on distance)
        ScalingFactor = 0.1
    },
    LegendCharlatan = {
        ScalingArray = [0, 2], // crafting modifier
        ScalingFactor = 0.5
    },
    LegendConvincingProposals = {
        ScalingArray = [0, 0.02], // extra haggling
        ScalingFactor = 0.25
    },
    LegendCooking = {
        ScalingArray = [0, 1], // personal profession
        ScalingFactor = 0
    },
    LegendCrafting = {
        ScalingArray = [0, 1], // personal profession
        ScalingFactor = 0
    },
    LegendCutToTheChase = {
        ScalingArray = [0, 2], // items shown in a rumoured location's inventory
        ScalingFactor = 0.5
    },
    LegendDiplomacy = {
        ScalingArray = [0, 0.1], // relation gain %
        ScalingFactor = 0.5
    },
    LegendDogBreeder = {
        ScalingArray = [0, 2], // crafting modifier
        ScalingFactor = 0.5
    },
    LegendDrillSergeant = {
        ScalingArray = [0, 0.15, 0.25, 0.33], // extra xp for non veterans
        ScalingFactor = 0.05
    },
    LegendEfficientPacking = {
        ScalingArray = [0, 10], // extra slots
        ScalingFactor = 0.5
    },
    LegendEnchantersAssistant = {
        Name = "Enchanter's Assistant",
        ScalingArray = [0, 2], // crafting modifier
        ScalingFactor = 0.5
    },
    LegendEyeForTalent = {
        ScalingArray = [0, 2], // stars visible
        ScalingFactor = 0.5
    },
    LegendFavouredEnemyBeast = {
		Name = "Favoured Enemy - Beasts",
        ScalingArray = [0, 1], // personal profession
        ScalingFactor = 0
	},
	LegendFavouredEnemyCivilization = {
		Name = "Favoured Enemy - Civilization",
        ScalingArray = [0, 1], // personal profession
        ScalingFactor = 0
	},
	LegendFavouredEnemyGreenskin = {
		Name = "Favoured Enemy - Greenskin",
        ScalingArray = [0, 1], // personal profession
        ScalingFactor = 0
	},
	LegendFavouredEnemyOccult = {
		Name = "Favoured Enemy - Occult",
        ScalingArray = [0, 1], // personal profession
        ScalingFactor = 0
	},
	LegendFavouredEnemyOutlaw = {
		Name = "Favoured Enemy - Outlaw",
        ScalingArray = [0, 1], // personal profession
        ScalingFactor = 0
	},
	LegendFavouredEnemySwordmaster = {
		Name = "Favoured Enemy - Sword Master",
        ScalingArray = [0, 1], // personal profession
        ScalingFactor = 0
	},
	LegendFavouredEnemyUndead = {
		Name = "Favoured Enemy - Undead",
        ScalingArray = [0, 1], // personal profession
        ScalingFactor = 0
	},
    LegendFerretItOut = {
        ScalingArray = [0, 0.05], // extra loot chance
        ScalingFactor = 0.2
    },
    LegendFieldSurgery = {
        ScalingArray = [0, 0.15, 0.2], // extra injury survival chance mult (base 33% * (1+val))
        ScalingFactor = 0.05
    },
    LegendFletching = {
        ScalingArray = [0, 1], // personal profession
        ScalingFactor = 0
    },
    LegendFoodPreservation = {
        ScalingArray = [0, 2], // extra time before food spoils
        ScalingFactor = 0.5
    },
    LegendForaging = {
        ScalingArray = [0, 0.3], // improves chances of successful foraging
        ScalingFactor = 0.1
    },
    LegendFriendsInRightPlaces = {
        ScalingArray = [0, 0.85], // extra trade goods in cities, fractions are a chance (1.15 = +1 and 15% chance of +2)
        ScalingFactor = 0.1
    },
    LegendGathering = {
        ScalingArray = [0, 1], // personal profession
        ScalingFactor = 0
    },
    LegendGreasedPalms = {
        ScalingArray = [0, 2], // items shown in a caravan's inventory
        ScalingFactor = 0.5
    },
    LegendHammerThemOut = {
        ScalingArray = [0, 0.3], // repair speed bonus
        ScalingFactor = 0.2
    },
    LegendHealing = {
        ScalingArray = [0, 1], // personal profession
        ScalingFactor = 0
    },
    LegendHerbcraft = {
        ScalingArray = [0, 2], // crafting modifier
        ScalingFactor = 0.5
    },
    LegendHighwayman = {
        ScalingArray = [0, 0.85, 1.1, 1.3], // distance below which caravans are shown 70x
        ScalingFactor = 0.1
    },
    LegendHippology = {
        ScalingArray = [0, 0.2, 0.3, 0.35], // extra hp% and slots * 10
        ScalingFactor = 0.05
    },
    LegendHunting = {
        ScalingArray = [0, 0.3], // improves chances of successful hunts and allows more difficult hunts
        ScalingFactor = 0.1
    },
    LegendInterpretation = {
        ScalingArray = [0, 2], // crafting modifier
        ScalingFactor = 0.5
    },
    LegendLayOfTheLand = {
        ScalingArray = [0, 5], // extra chance to draw maps after clearing locations
        ScalingFactor = 0.5
    },
    LegendLeatherworking = {
        ScalingArray = [0, 2], // crafting modifier
        ScalingFactor = 0.5
    },
    LegendLookout = {
        ScalingArray = [0, 0.2], // vision radius
        ScalingFactor = 0.25
    },
    LegendMaterialist = {
        ScalingArray = [0, 0.1, 0.15, 0.20, 0.25, 0.30, 0.35, 0.4, 0.45, 0.50, 0.55, 0.6, 0.65], // better state of repair of undamaged by player items looted
        ScalingFactor = 0
    },
    LegendMealPreparation = {
        ScalingArray = [0, 2], // crafting modifier
        ScalingFactor = 0.5
    },
    LegendMetalworking = {
        ScalingArray = [0, 2], // crafting modifier
        ScalingFactor = 0.5
    },
    LegendMining = {
        ScalingArray = [0, 0.3], // improves chances of successful gathering while mining
        ScalingFactor = 0.1
    },
    LegendNegotiator = {
        ScalingArray = [0, 1.2, 1.4, 1.6], // improves effect of asking for more money during negotiation
        ScalingFactor = 0.05
    },
    LegendNetRepair = {
        ScalingArray = [0, 1.25, 1.5], // reduces the cost of repairing nets (divider, 15/x)
        ScalingFactor = 0.1
    },
    LegendOffBookDeal = {
        ScalingArray = [0, 1], // improves off book deal prices
        ScalingFactor = 0.06
    },
    LegendOnTheGrapevine = {
        ScalingArray = [0, 4], // reveals contracts, prices and situations in nearest settlements
        ScalingFactor = 0.25
    },
    LegendPaymaster = {
        ScalingArray = [0, 1.2, 1.4, 1.5], // lowers wages
        ScalingFactor = 0.05
    },
    LegendPersonalSeal = {
        ScalingArray = [0, 0.5], // renown for crafting 0.1 equals to 1 per 1k value
        ScalingFactor = 0.05
    },
    LegendPetardry = {
        ScalingArray = [0, 2], // crafting modifier
        ScalingFactor = 0.5
    },
    LegendProsthetics = {
        ScalingArray = [0, 2], // crafting modifier
        ScalingFactor = 0.5
    },
    LegendRationing = {
        ScalingArray = [0, 1.2, 1.4, 1.5], // lowers food consumption
        ScalingFactor = 0.05
    },
    LegendRepairing = {
        ScalingArray = [0, 1], // personal profession
        ScalingFactor = 0
    },
    LegendReserveBundles = {
        ScalingArray = [0, 80], // ammo space
        ScalingFactor = 0.2
    },
    LegendScholar = {},
    LegendScouting = {
        ScalingArray = [0, 1], // personal profession
        ScalingFactor = 0
    },
    LegendScrapEfficiency = {
        Name = "One Man's Trash",
        ScalingArray = [0, 0.2], // less condition salvaged per tool
        ScalingFactor = 0.25
    },
    LegendScrapping = {
        ScalingArray = [0, 1], // personal profession
        ScalingFactor = 0
    },
    LegendShadyDeals = {
        ScalingArray = [0, 1, 1.2, 1.4, 1.5], // lowers black market prices
        ScalingFactor = 0.05
    },
    LegendSilverTongued = {
        ScalingArray = [0, 1.2, 1.4, 1.5], // divide recruitment and tryout costs
        ScalingFactor = 0.05
    },
    LegendSizeThemUp = {
        ScalingArray = [0, 0.5, 0.65, 0.75, 0.85, 0.95, 1.0], // attribute range clamping
        ScalingFactor = 0
    },
    LegendSkinning = {
        ScalingArray = [0, 0.2], // chance of extra loot from beasts
        ScalingFactor = 0.2
    },
    LegendSkillfulStacking = {
        ScalingArray = [0, 0.06], // extra inventory space percentage
        ScalingFactor = 0.5
    },
    LegendSpareParts = {
        ScalingArray = [0, 6], // tool efficiency
        ScalingFactor = 0.5
    },
    LegendSpotTheTells = {
        ScalingArray = [0, 0.5, 0.65, 0.75, 0.85, 0.95, 1.0], // chance to recognize traits
        ScalingFactor = 0
    },
    LegendTailoring = {
        ScalingArray = [0, 2], // crafting modifier
        ScalingFactor = 0.5
    },
    LegendThrifty = {
        ScalingArray = [0, 0.2, 0.25, 0.3, 0.35, 0.4, 0.45, 0.5], // chance to save ingredients while crafting
        ScalingFactor = 0
    },
    LegendToolsDrawers = {
        ScalingArray = [0, 40], // tool space
        ScalingFactor = 0.2
    },
    LegendTradesman = {
        ScalingArray = [0, 0.3], // renown for selling trade goods 0.1 equals to 1 per 1k
        ScalingFactor = 0.1
    },
    LegendTrailblazer = {
        ScalingArray = [0, 0.1], // extra speed on difficult terrain
        ScalingFactor = 0.3
    },
    LegendTraining = {
        ScalingArray = [0, 1], // personal profession
        ScalingFactor = 0
    },
    LegendTrophyCarving = {
        ScalingArray = [0, 2], // crafting modifier
        ScalingFactor = 0.5
    },
    LegendVulture = {
        ScalingArray = [0, 0.15], // tools recovered after combat
        ScalingFactor = 0.1
    },
    LegendWheelMaintenance = {
        ScalingArray = [0, 0.05], // extra speed on world map
        ScalingFactor = 0.5
    },
    LegendWhipThemIntoShape = {
        ScalingArray = [0, 0.75, 1.1, 1.3], // extra xp for non veterans on veteran kill
        ScalingFactor = 0.05
    },
    LegendWoodcutting = {
        ScalingArray = [0, 0.3], // improves chances of successful gathering while cutting wood
        ScalingFactor = 0.1
    },
    LegendWoodworking = {
        ScalingArray = [0, 2], // crafting modifier
        ScalingFactor = 0.5
    }
};

::Legends.Professions.addProfessionDefObjects(clone ::Legends.Profession);
