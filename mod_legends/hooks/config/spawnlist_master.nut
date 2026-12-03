::Const.World.Spawn.Troops.Zombie.Strength = 5;
::Const.World.Spawn.Troops.Zombie.Cost = 5;

::Const.World.Spawn.Troops.OrcWarrior.TitleList = ::Const.Strings.GoblinTitles;

::Const.World.Spawn.Troops.OrcWarlord.TitleList = ::Const.Strings.GoblinTitles;

::Const.World.Spawn.Troops.OrcBerserker.TitleList <- ::Const.Strings.GoblinTitles;
::Const.World.Spawn.Troops.OrcBerserker.NameList <- ::Const.Strings.OrcWarlordNames;
::Const.World.Spawn.Troops.OrcBerserker.Variant = 1;

::Const.World.Spawn.Troops.Greatsword.TitleList <- ::Const.Strings.NobleGreatswordTitles;
::Const.World.Spawn.Troops.Greatsword.NameList <- ::Const.Strings.KnightNames;
::Const.World.Spawn.Troops.Greatsword.Variant = 1;

::Const.World.Spawn.Troops.SkeletonHeavyPolearm.NameList <- ::Const.Strings.AncientDeadNames;
::Const.World.Spawn.Troops.SkeletonHeavyPolearm.TitleList <- null;
::Const.World.Spawn.Troops.SkeletonHeavyPolearm.Variant = 1;

::Const.World.Spawn.Troops.SkeletonHeavyBodyguard.NameList <- ::Const.Strings.AncientDeadNames;
::Const.World.Spawn.Troops.SkeletonHeavyBodyguard.TitleList <- null;
::Const.World.Spawn.Troops.SkeletonHeavyBodyguard.Variant = 1;

::Const.World.Spawn.Troops.GreaterFleshGolem.NameList <- ::Const.Strings.FleshGolemNames;
::Const.World.Spawn.Troops.GreaterFleshGolem.TitleList <- null;
::Const.World.Spawn.Troops.GreaterFleshGolem.Variant = 1;

::Const.World.Spawn.Troops.ZombieBetrayer.NameList <- ::Const.Strings.KnightNames;
::Const.World.Spawn.Troops.ZombieBetrayer.TitleList <- ::Const.Strings.FallenHeroTitles;
::Const.World.Spawn.Troops.ZombieBetrayer.Strength = 50;
::Const.World.Spawn.Troops.ZombieBetrayer.Cost = 50;
::Const.World.Spawn.Troops.ZombieBetrayer.Variant = 2;

::Const.World.Spawn.Troops.Vampire.NameList <- ::Const.Strings.VampireLordNames;
::Const.World.Spawn.Troops.Vampire.TitleList <- ::Const.Strings.FallenHeroTitles;
::Const.World.Spawn.Troops.Vampire.Variant = 1;

::Const.World.Spawn.Troops.Peasant.Script = "scripts/entity/tactical/humans/legend_peasant";

::Const.World.Spawn.Troops.CaravanHand.Script = "scripts/entity/tactical/humans/legend_caravan_hand";

::Const.World.Spawn.Troops.CaravanGuard.Script = "scripts/entity/tactical/humans/legend_caravan_guard";

::Const.World.Spawn.Troops.BanditThug.Strength = 8;
::Const.World.Spawn.Troops.BanditThug.Cost = 8;
::Const.World.Spawn.Troops.BanditThug.Script = "scripts/entity/tactical/enemies/legend_bandit_thug";

::Const.World.Spawn.Troops.BanditMarksmanLOW.Strength = 8;
::Const.World.Spawn.Troops.BanditMarksmanLOW.Cost = 8;
::Const.World.Spawn.Troops.BanditMarksmanLOW.Script = "scripts/entity/tactical/enemies/legend_bandit_poacher";

::Const.World.Spawn.Troops.BanditRaider.Script = "scripts/entity/tactical/enemies/legend_bandit_raider";

::Const.World.Spawn.Troops.BanditRaiderLOW.Script = "scripts/entity/tactical/enemies/legend_bandit_raider_low";

::Const.World.Spawn.Troops.BanditRaiderWolf.Script = "scripts/entity/tactical/enemies/legend_bandit_raider_wolf";

::Const.World.Spawn.CaravanFort <- {
	Name = "CaravanFort",
	IsDynamic = true,
	MovementSpeedMult = 0.4,
	VisibilityMult = 1.0,
	VisionMult = 0.25,
	Body = "cart_02",
	MaxR = 400,
	MinR = 150,
	Fixed = [
		{
			MinCount = 3,
			MaxCount = 5,
			Weight = 40 //percentage chance after min count is met
			Type = ::Const.World.Spawn.Troops.CaravanDonkey,
			Cost = 0
		}
	],
	Troops = [
		{
			Weight = 100,
			Types = [
				{
					Type = ::Const.World.Spawn.Troops.CaravanGuard,
					Cost = 22
				},
				{
					Type = ::Const.World.Spawn.Troops.MercenaryLOW,
					Cost = 25
				},
				{
					Type = ::Const.World.Spawn.Troops.Mercenary,
					Cost = 35
				}
			]
		},
		{
			Weight = 10,
			Types = [
				{
					Type = ::Const.World.Spawn.Troops.LegendCaravanPolearm,
					Cost = 8
				}
			]
		}
	]
};

::Const.World.Spawn.Caravan = {
	Name = "Caravan",
	IsDynamic = true,
	MovementSpeedMult = 0.5,
	VisibilityMult = 1.0,
	VisionMult = 0.25,
	Body = "cart_02",
	MaxR = 250,
	MinR = 30,
	Fixed = [
		{
			MinCount = 2,
			MaxCount = 3,
			Weight = 30
			Type = ::Const.World.Spawn.Troops.CaravanDonkey,
			Cost = 0
		}
	],
	Troops = [
		{
			Weight = 100,
			Types = [
				{
					Type = ::Const.World.Spawn.Troops.CaravanHand,
					Cost = 14
				},
				{
					Type = ::Const.World.Spawn.Troops.CaravanGuard,
					Cost = 17
				},
				{
					Type = ::Const.World.Spawn.Troops.MilitiaVeteran,
					Cost = 25
				}
			]
		},
		{
			Weight = 15,
			Types = [
				{
					Type = ::Const.World.Spawn.Troops.LegendCaravanPolearm,
					Cost = 12
				}
			]
		}
	]
};
