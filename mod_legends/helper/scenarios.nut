::Legends.Scenarios <- {};

::Legends.Scenarios.Order <- {
	//Difficulty: 1
	["scenario.early_access"] = 0,
	["scenario.tutorial"] = 1,
	["scenario.southern_quickstart"] = 2,
	["scenario.trader"] = 3,
	["scenario.legends_noble"] = 4,
	["scenario.legends_rangers"] = 5,
	["scenario.legends_free_company"] = 6,
	//Difficulty: 2
	["scenario.rangers"] = 100,
	["scenario.paladins"] = 101,
	["scenario.militia"] = 102,
	["scenario.raiders"] = 103,
	["scenario.anatomists"] = 104,
	["scenario.cultists"] = 105,
	["scenario.beast_hunters"] = 106,
	["scenario.legends_nomad"] = 107,
	["scenario.legends_sisterhood"] = 108,
	["scenario.legends_inquisition"] = 109,
	["scenario.legends_troupe"] = 110,
	//Difficulty: 3
	["scenario.deserters"] = 200,
	["scenario.manhunters"] = 201,
	["scenario.gladiators"] = 202,
	["scenario.legends_escaped_slaves"] = 203,
	//Solo
	["scenario.legends_assassin"] = 300,
	["scenario.legends_crusader"] = 301,
	["scenario.legends_berserker"] = 302,
	["scenario.legends_beggar"] = 303,
	["scenario.lone_wolf"] = 304,
	//special
	["scenario.legends_party"] = 400,
	["scenario.legends_seer"] = 401,
	["scenario.legends_necro"] = 402,
	["scenario.legends_risen_legion"] = 403,
	["scenario.legends_necromancer"] = 404,
	//random
	["scenario.legends_random_3"] = 9900,
	["scenario.legends_random_party"] = 9901,
	["scenario.legends_random_solo"] = 9902,
	["scenario.random"] = 9903,
};

::Legends.Scenarios.Groups <- [];

::Legends.Scenarios.addGroup <- function (_name, _scenarioIDs) {
	::Legends.Scenarios.Groups.push(_name);

	foreach (id, i in _scenarioIDs) {
		::Legends.Scenarios.Order[id] <- (4 + ::Legends.Scenarios.Groups.len()) * 100 + i;
	}
};
