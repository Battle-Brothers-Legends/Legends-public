::Const.Corpse.isHuman <- 0;
::Const.BackgroundTypeName <- {
	None = "None",
	Crusader = "Crusader",
	Combat = "Combat",
	ConvertedCultist = "Converted Cultist",
	Druid = "Druid",
	Educated = "Educated",
	Female = "Female",
	Noble = "Noble",
	Lowborn = "Lowborn",
	OffendedByViolence = "Offended By Violence",
	Outlaw = "Outlaw",
	Performing = "Performing",
	Scenario = "Scenario",
	Ranger = "Ranger",
	Stabled = "Stabled",
	Untalented = "Untalented",
	Cultist = "Cultist",
	ExpertHunter = "Expert Hunter",
};

// Note: due to limitations of 32-Bit Signed Integers, we can only have up to 31 types
::Const.BackgroundType <- {
	None = 0,
	Crusader = 1,
	Combat = 2,
	ConvertedCultist = 4,
	Druid = 8,
	Educated = 16,
	Female = 32,
	Noble = 64,
	Lowborn = 128,
	OffendedByViolence = 256,
	Outlaw = 512,
	Performing = 1024,
	Scenario = 2048,
	Ranger = 4096,
	Stabled = 8192,
	Untalented = 16384,
	Cultist = 32768,
	ExpertHunter = 65536,
};

::Const.addNewBackgroundType <- function (_typeKey) {
	local max = 0;
	foreach (_, value in ::Const.BackgroundType) {
		if (max < value) {
			max = value;
		}
	}

	::Const.BackgroundType[_typeKey] <- max << 1;
}

::Const.ProjectileType.Missile <- ::Const.ProjectileType.COUNT;
::Const.ProjectileType.COUNT += 1;
::Const.ProjectileType.Blood <- ::Const.ProjectileType.COUNT;
::Const.ProjectileType.COUNT += 1;
::Const.ProjectileType.Dart <- ::Const.ProjectileType.COUNT;
::Const.ProjectileType.COUNT += 1;
::Const.ProjectileType.Dagger <- ::Const.ProjectileType.COUNT;
::Const.ProjectileType.COUNT += 1;

::Const.ProjectileDecals.extend([
	[],
	[],
	[],
	[
		"dagger_missed_01",
		"dagger_missed_02",
		"dagger_missed_03"
	]
]);

::Const.ProjectileSprite.extend([
	"projectile_missile",
	"projectile_blood",
	"projectile_dart",
	"projectile_dagger"
]);

::Const.ZombieMovementAPCost <- [
	0,  // none
	3,  // paved ground
	3,  // flat ground
	4,  // rough ground
	4,  // forest
	5,  // rocks
	5,  // swamp
	3,  // sand
	5  // shallow water
];

::Const.HorseMovementAPCost <- [
	0,
	1,
	1,
	3,
	3,
	5,
	5,
	5,
	5
];

::Const.HorsePassageMovementAPCost <- [
	0,
	1,
	1,
	2,
	2,
	4,
	4,
	4,
	4
];

::Const.LegendFlightMovementAPCost <- [
	0,
	1,
	1,
	1,
	1,
	1,
	1,
	1,
	1
];

::Const.CatapultMovementAPCost <- [
	0,
	10,
	10,
	10,
	10,
	10,
	10,
	10,
	10
];

::Const.HorseMovementFatigueCost <- [
	0,
	1,
	1,
	4,
	4,
	6,
	12,
	10,
	10
];

::Const.HorsePassageMovementFatigueCost <- [
	0,
	1,
	1,
	2,
	2,
	3,
	6,
	5,
	5
];

::Const.LegendFlightMovementFatigueCost <- [
	0,
	2,
	2,
	2,
	2,
	2,
	2,
	2,
	2
];

::Const.CatapultMovementFatigueCost <- [
	0,
	4,
	8,
	12,
	12,
	16,
	28,
	24,
	24
];

::Const.CharacterProperties.IsParrying <- false;
::Const.CharacterProperties.IsEvadingAllAttacks <- false;
::Const.CharacterProperties.IsAffectedByRain <- true;
::Const.CharacterProperties.SurvivesAsUndead <- false;
::Const.CharacterProperties.IsAffectedByMovementMorale <- true;
::Const.CharacterProperties.IsSpecializedInNets <- false;
::Const.CharacterProperties.IsSpecializedInNetCasting <- false;
::Const.CharacterProperties.IsSpecializedInFists <- false;
::Const.CharacterProperties.IsSpecializedInSlings <- false;
::Const.CharacterProperties.IsSpecializedInStaves <- false;
::Const.CharacterProperties.IsSpecializedInMusic <- false;
::Const.CharacterProperties.IsSpecializedInStaffStun <- false;
::Const.CharacterProperties.IsSpecializedInSummons <- false;
::Const.CharacterProperties.Block <- 0;
::Const.CharacterProperties.BlockMelee <- 0;
::Const.CharacterProperties.InitiativeFatigueOffset <- 0;
::Const.CharacterProperties.BlockMult <- 1.0;
::Const.CharacterMaxValue.Block <- 50;
::Const.CharacterProperties.RerollAttackChance <- 0;
::Const.CharacterProperties.IsImmuneToTaunt <- false;
::Const.CharacterProperties.IsImmuneToInsects <- false;
::Const.CharacterProperties.AggroMult <- 1.0;
::Const.CharacterProperties.DamageInitiativeMin <- 0;
::Const.CharacterProperties.DamageInitiativeMax <- 0;
::Const.CharacterProperties.DamageInitiativeCutoff <- 100;
::Const.CharacterProperties.FlatOnKillOtherActorModifier <- 0;
::Const.CharacterProperties.PercentOnKillOtherActorModifier <- 1.0;
::Const.CharacterProperties.FatigueDealtAsPercentOfMaxFatigue <- 0.0;
::Const.CharacterProperties.Modifiers <- {
	Ammo = 13,
	ArmorParts = 5,
	Meds = 8,
	Stash = 3,
	Healing = 0.0,
	Injury = 0.0,
	Repair = 0.0,
	Salvage = 0.0,
	Crafting = 0.0,
	Haggle = 0.0,
	ToolConsumption = 0.0,
	MedConsumption = 0.0,
	Cooking = 0.0,
	Fletching = 0.0,
	Scout = 0.0,
	Gathering = 0.0,
	Training = 0.0,
	Enchanting = 0.0,
	Terrain = function () {
		local ret = {};
		foreach (k, _ in ::Const.World.TerrainType) {
			if (k != "COUNT" && k != "Land") {
				ret[k] <- 0.0;
			}
		}
		return ret;
	}
	()
};

::Const.CharacterProperties.TerrainTypes <- function () {
	local ret = {};
	foreach (k, id in ::Const.World.TerrainType) {
		if (k != "COUNT" && k != "Land") {
			ret[id] <- k;
		}
	}
	return ret;
}
();

::Const.CharacterProperties.TerrainTypesDisplayedInTooltips <- [
	::Const.World.TerrainType.Plains,
	::Const.World.TerrainType.Swamp,
	::Const.World.TerrainType.Hills,
	::Const.World.TerrainType.Forest,
	::Const.World.TerrainType.Mountains,
	::Const.World.TerrainType.Farmland,
	::Const.World.TerrainType.Snow,
	::Const.World.TerrainType.Tundra,
	::Const.World.TerrainType.Steppe,
	::Const.World.TerrainType.Desert,
	::Const.World.TerrainType.Oasis,
];

::Const.CharacterProperties.getInitiativeMinDamage <- function () {
	return this.DamageInitiativeMin + ::Math.max(0, this.getInitiative() - this.DamageInitiativeCutoff);
};

::Const.CharacterProperties.getInitiativeMaxDamage <- function () {
	return this.DamageInitiativeMax + ::Math.max(0, this.getInitiative() - this.DamageInitiativeCutoff);
};

::Const.CharacterProperties.getBlock <- function () {
	return ::Math.floor(::Math.max(0, this.Block) * this.BlockMult);
};
