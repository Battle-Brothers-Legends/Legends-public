::Const.World.Spawn.GreenskinHorde =
{
	Name = "GreenskinHorde",
	MovementSpeedMult = 1.0,
	VisibilityMult = 1.0,
	VisionMult = 1.0,
	Body = "figure_orc_02",
	MinR = 136,
	MaxR = 1115,
	Fixed = [
		{
			MinR = 500,
			Weight = 100 //percentage chance after min count is met
			Type = ::Const.World.Spawn.Troops.OrcWarlord,
			Cost = 50,
			MinCount = 1,
			MaxCount = 1,
		},
		{
			Type = ::Const.World.Spawn.Troops.LegendOrcTyrant,
			MinR = 900,
			Cost = 70,
			MinCount = 1,
			MaxCount = 1,
			Weight = 100 //percentage chance after min count is met
		},
		{
			Type = ::Const.World.Spawn.Troops.GoblinOverseer,
			Cost = 35,
			MinCount = 3,
			MaxCount = 3,
			Weight = 100 //percentage chance after min count is met
		}
	],
	Troops = [
		{
			Weight = 20,
			Types = [
				{
					Type = ::Const.World.Spawn.Troops.GoblinSkirmisherLOW,
					Cost = 10
				},
				{
					Type = ::Const.World.Spawn.Troops.GoblinSkirmisher,
					Cost = 15
				},
				{
					Type = ::Const.World.Spawn.Troops.LegendGoblinHarrier,
					MinR = 800,
					Cost = 30
				}
			]
		},
		{
			Weight = 30,
			Types = [
				{
					Type = ::Const.World.Spawn.Troops.GoblinAmbusherLOW,
					Cost = 15
				},
				{
					Type = ::Const.World.Spawn.Troops.GoblinAmbusher,
					Cost = 20
				},
				{
					Type = ::Const.World.Spawn.Troops.LegendGoblinAmbusherHigh,
					MinR = 600,
					Cost = 30
				}
			]
		},
		{
			Weight = 5,
			MinR = 300,
			Types = [
				{
					Type = ::Const.World.Spawn.Troops.GoblinWolfrider,
					MinR = 300,
					Cost = 25
				},
				{
					Type = ::Const.World.Spawn.Troops.LegendGoblinDirewolfRider,
					MinR = 600,
					Cost = 35
				},
				{
					Type = ::Const.World.Spawn.Troops.LegendGoblinDirewolfRiderHigh,
					MinR = 800,
					Cost = 50
				},
				{
					Type = ::Const.World.Spawn.Troops.LegendGoblinWhiteDirewolfRider,
					MinR = 1000,
					Cost = 60
				}
			]
		},
		{
			Weight = 3,
			Types = [
				{
					Type = ::Const.World.Spawn.Troops.GoblinShaman,
					Cost = 35,
					MaxCount = 3
				},
				{
					Type = ::Const.World.Spawn.Troops.LegendGoblinWitchDoctor,
					MinR = 900,
					Cost = 50
					MaxCount = 3
				}
			]
		},
		{
			Weight = 5,
			MinR = 800,
			Types = [
				{
					Type = ::Const.World.Spawn.Troops.LegendGoblinTribeDefender,
					Cost = 40
				}
			]
		},
		{
			Weight = 20,
			Types = [
				{
					Type = ::Const.World.Spawn.Troops.OrcYoungLOW,
					Cost = 13
				},
				{
					Type = ::Const.World.Spawn.Troops.OrcYoung,
					Cost = 16
				}
			]
		},
		{
			MinR = 500,
			Weight = 30,
			Types = [
				{
					Type = ::Const.World.Spawn.Troops.OrcWarriorLOW,
					Cost = 30
				},
				{
					Type = ::Const.World.Spawn.Troops.OrcWarrior,
					MinR = 400,
					Cost = 40
				}
			]
		},
		{
			Weight = 5,
			Types = [
				{
					Type = ::Const.World.Spawn.Troops.OrcBerserker,
					Cost = 25
				},
				{
					Type = ::Const.World.Spawn.Troops.LegendGoblinFiend,
					MinR = 600,
					Cost = 50,
					MaxCount = 6
				},
				{
					Type = ::Const.World.Spawn.Troops.LegendOrcMadBerserker,
					MinR = 600,
					Cost = 40,
					Roll = true,
					MaxCount = 4
				}
			]
		},
		{
			Weight = 15,
			MinR = 800,
			Types = [
				{
					Type = ::Const.World.Spawn.Troops.LegendOrcElite,
					Cost = 50,
				}
			]
		},
		{
			Weight = 5,
			Types = [
				{
					Type = ::Const.World.Spawn.Troops.OrcWarlord,
					Cost = 50,
					MaxCount = 3
				},
				{
					Type = ::Const.World.Spawn.Troops.LegendOrcTyrant,
					MinR = 900,
					Cost = 70,
					MaxCount = 2
				}
			]
		},
		{
			Weight = 5,
			MinR = 400,
			Types = [
				{
					Type = ::Const.World.Spawn.Troops.LegendOrcBehemoth,
					Cost = 80,
					MaxCount = 2
				}
			]
		}
	]
}