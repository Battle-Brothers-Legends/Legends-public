::Const.World.Spawn.GoblinRoamers = {
	Name = "GoblinRoamers",
	IsDynamic = true,
	MovementSpeedMult = 1.0,
	VisibilityMult = 1.0,
	VisionMult = 1.0,
	Body = "figure_goblin_01",
	MaxR = 480,
	MinR = 50,
	Troops = [
		{
			Weight = 20,
			Types = [
				{
					Type = ::Const.World.Spawn.Troops.GoblinSkirmisherLOW,
					Cost = 15
				},
				{
					Type = ::Const.World.Spawn.Troops.GoblinSkirmisher,
					MinR = 400,
					Cost = 20
				},
				{
					Type = ::Const.World.Spawn.Troops.LegendGoblinHarrier,
					MinR = 600,
					Cost = 30
				}
			]
		},
		{
			Weight = 40,
			Types = [
				{
					Type = ::Const.World.Spawn.Troops.GoblinAmbusherLOW,
					Cost = 20
				},
				{
					Type = ::Const.World.Spawn.Troops.GoblinAmbusher,
					MinR = 400,
					Cost = 25
				},
				{
					Type = ::Const.World.Spawn.Troops.LegendGoblinAmbusherHigh,
					MinR = 600,
					Cost = 30
				}
			]
		},
		{
			Weight = 20,
			MinR = 800,
			Types = [
				{
					Type = ::Const.World.Spawn.Troops.LegendGoblinTribeDefender,
					Cost = 40,
					Roll = true
				}
			]
		},
		{
			Weight = 5,
			MinR = 600,
			Types = [
				{
					Type = ::Const.World.Spawn.Troops.LegendGoblinFiend,
					Cost = 40
				}
			]
		},
		{
			Weight = 49,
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
			MinR = 650,
			Types = [
				{
					Type = ::Const.World.Spawn.Troops.GoblinShaman,
					Cost = 35,
					MaxCount = 3
				},
				{
					Type = ::Const.World.Spawn.Troops.LegendGoblinWitchDoctor,
					MinR = 900,
					Cost = 50,
					MaxCount = 3
				}
			]
		}
	]
};

::Const.World.Spawn.GoblinScouts = {
	Name = "GoblinScouts",
	IsDynamic = true,
	MovementSpeedMult = 1.0,
	VisibilityMult = 1.0,
	VisionMult = 1.0,
	Body = "figure_goblin_02",
	MinR = 75,
	MaxR = 400,
	Troops = [
		{
			Weight = 30,
			Types = [
				{
					Type = ::Const.World.Spawn.Troops.GoblinSkirmisherLOW,
					Cost = 15
				},
				{
					Type = ::Const.World.Spawn.Troops.GoblinSkirmisher,
					MinR = 400,
					Cost = 20
				},
				{
					Type = ::Const.World.Spawn.Troops.LegendGoblinHarrier,
					MinR = 600,
					Cost = 30
				}
			]
		},
		{
			Weight = 40,
			Types = [
				// {

				// 	Type = ::Const.World.Spawn.Troops.KoboldFighter,
				// 	Cost = 10
				// },
				{
					Type = ::Const.World.Spawn.Troops.GoblinAmbusherLOW,
					Cost = 20
				},
				{
					Type = ::Const.World.Spawn.Troops.GoblinAmbusher,
					MinR = 400,
					Cost = 25
				},
				{
					Type = ::Const.World.Spawn.Troops.LegendGoblinAmbusherHigh,
					MinR = 600,
					Cost = 30
				}
			]
		},
		{
			MinR = 800,
			Weight = 30,
			Types = [
				{
					Type = ::Const.World.Spawn.Troops.LegendGoblinTribeDefender,
					Cost = 40,
					Roll = true
				}
			]
		},
		{
			Weight = 5,
			MinR = 600,
			Types = [
				{
					Type = ::Const.World.Spawn.Troops.LegendGoblinFiend,
					Cost = 40
				}
			]
		},
		{
			Weight = 30,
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
		}
	]
};

::Const.World.Spawn.GoblinRaiders = {
	Name = "GoblinRaiders",
	IsDynamic = true,
	MovementSpeedMult = 1.0,
	VisibilityMult = 1.0,
	VisionMult = 1.0,
	Body = "figure_goblin_05",
	MinR = 55,
	MaxR = 695,
	Troops = [
		{
			Weight = 45,
			Types = [
				{
					Type = ::Const.World.Spawn.Troops.GoblinSkirmisherLOW,
					Cost = 15
				},
				{
					Type = ::Const.World.Spawn.Troops.GoblinSkirmisher,
					MinR = 400,
					Cost = 20
				},
				{
					Type = ::Const.World.Spawn.Troops.LegendGoblinHarrier,
					MinR = 600,
					Cost = 30
				}
			]
		},
		{
			Weight = 40,
			Types = [
				{
					Type = ::Const.World.Spawn.Troops.GoblinAmbusherLOW,
					Cost = 20
				},
				{
					Type = ::Const.World.Spawn.Troops.GoblinAmbusher,
					MinR = 400,
					Cost = 25
				},
				{
					Type = ::Const.World.Spawn.Troops.LegendGoblinAmbusherHigh,
					MinR = 600,
					Cost = 30
				}
			]
		},
		{
			Weight = 15,
			MinR = 800,
			Types = [
				{
					Type = ::Const.World.Spawn.Troops.LegendGoblinTribeDefender,
					Cost = 40
				}
			]
		},
		{
			Weight = 5,
			MinR = 600,
			Types = [
				{
					Type = ::Const.World.Spawn.Troops.LegendGoblinFiend,
					Cost = 40
				}
			]
		},
		{
			Weight = 25,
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
			MinR = 500,
			Types = [
				{
					Type = ::Const.World.Spawn.Troops.GoblinOverseer,
					Cost = 35,
					MaxCount = 3
				}
			]
		},
		{
			Weight = 3,
			MinR = 650,
			Types = [
				{
					Type = ::Const.World.Spawn.Troops.GoblinShaman,
					Cost = 35,
					MaxCount = 3
				},
				{
					Type = ::Const.World.Spawn.Troops.LegendGoblinWitchDoctor,
					MinR = 900,
					Cost = 50,
					MaxCount = 3
				}
			]
		}
	]
};

::Const.World.Spawn.GoblinDefenders = {
	Name = "GoblinDefenders",
	IsDynamic = true,
	MovementSpeedMult = 1.0,
	VisibilityMult = 1.0,
	VisionMult = 1.0,
	Body = "figure_goblin_04",
	MinR = 40,
	MaxR = 585,
	Fixed = [
		{
			Type = ::Const.World.Spawn.Troops.GoblinOverseer,
			MinR = 500,
			Weight = 0,
			Cost = 35
		}
	],
	Troops = [
		{
			Weight = 45,
			Types = [
				{
					Type = ::Const.World.Spawn.Troops.GoblinSkirmisherLOW,
					Cost = 15
				},
				{
					Type = ::Const.World.Spawn.Troops.GoblinSkirmisher,
					MinR = 400,
					Cost = 20
				},
				{
					Type = ::Const.World.Spawn.Troops.LegendGoblinHarrier,
					MinR = 600,
					Cost = 30
				}
			]
		},
		{
			Weight = 40,
			Types = [
				{
					Type = ::Const.World.Spawn.Troops.GoblinAmbusherLOW,
					Cost = 20
				},
				{
					Type = ::Const.World.Spawn.Troops.GoblinAmbusher,
					MinR = 400,
					Cost = 25
				},
				{
					Type = ::Const.World.Spawn.Troops.LegendGoblinAmbusherHigh,
					MinR = 600,
					Cost = 30
				}
			]
		},
		{
			Weight = 15,
			MinR = 800,
			Types = [
				{
					Type = ::Const.World.Spawn.Troops.LegendGoblinTribeDefender,
					Cost = 40
				}
			]
		},
		{
			Weight = 5,
			MinR = 600,
			Types = [
				{
					Type = ::Const.World.Spawn.Troops.LegendGoblinFiend,
					Cost = 40
				}
			]
		},
		{
			Weight = 25,
			Types = [
				{
					Type = ::Const.World.Spawn.Troops.GoblinWolfrider,
					MinR = 800,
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
			MinR = 500,
			Types = [
				{
					Type = ::Const.World.Spawn.Troops.GoblinOverseer,
					Cost = 35,
					MaxCount = 3
				}
			]
		},
		{
			Weight = 3,
			MinR = 650,
			Types = [
				{
					Type = ::Const.World.Spawn.Troops.GoblinShaman,
					Cost = 35,
					MaxCount = 3
				},
				{
					Type = ::Const.World.Spawn.Troops.LegendGoblinWitchDoctor,
					MinR = 900,
					Cost = 60,
					MaxCount = 3
				}
			]
		}
	]
};

::Const.World.Spawn.GoblinBoss = {
	Name = "GoblinBoss",
	IsDynamic = true,
	MovementSpeedMult = 1.0,
	VisibilityMult = 1.0,
	VisionMult = 1.0,
	Body = "figure_goblin_04",
	MinR = 215,
	MaxR = 585,
	Fixed = [
		{
			Type = ::Const.World.Spawn.Troops.GoblinOverseer,
			Weight = 0,
			Cost = 35
		}
	],
	Troops = [
		{
			Weight = 45,
			Types = [
				{
					Type = ::Const.World.Spawn.Troops.GoblinSkirmisherLOW,
					Cost = 15
				},
				{
					Type = ::Const.World.Spawn.Troops.GoblinSkirmisher,
					MinR = 400,
					Cost = 20
				},
				{
					Type = ::Const.World.Spawn.Troops.LegendGoblinHarrier,
					MinR = 600,
					Cost = 30
				}
			]
		},
		{
			Weight = 25,
			Types = [
				{
					Type = ::Const.World.Spawn.Troops.GoblinAmbusherLOW,
					Cost = 20
				},
				{
					Type = ::Const.World.Spawn.Troops.GoblinAmbusher,
					MinR = 400,
					Cost = 25
				},
				{
					Type = ::Const.World.Spawn.Troops.LegendGoblinAmbusherHigh,
					MinR = 600,
					Cost = 30
				}
			]
		},
		{
			Weight = 15,
			MinR = 800,
			Types = [
				{
					Type = ::Const.World.Spawn.Troops.LegendGoblinTribeDefender,
					Cost = 40
				}
			]
		},
		{
			Weight = 25,
			MinR = 600,
			Types = [
				{
					Type = ::Const.World.Spawn.Troops.LegendGoblinFiend,
					Cost = 40
				}
			]
		},
		{
			Weight = 25,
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
			MinR = 500,
			Types = [
				{
					Type = ::Const.World.Spawn.Troops.GoblinOverseer,
					Cost = 35,
					MaxCount = 3
				}
			]
		},
		{
			Weight = 3,
			MinR = 900,
			Types = [
				{
					Type = ::Const.World.Spawn.Troops.GoblinShaman,
					MinR = 650,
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
		}
	]
};
