::Const.World.Spawn.NomadRoamers =
{
	Name = "NomadRoamers",
	IsDynamic = true,
	MovementSpeedMult = 1.0,
	VisibilityMult = 1.0,
	VisionMult = 1.0,
	Body = "figure_nomad_03",
	Fixed = [],
	MinR = 56, // TEST
	MaxR = 188,
	Troops = [
		{
			Weight = 50,
			Types = [
				{
					Type = ::Const.World.Spawn.Troops.Slave,
					MaxR = 75,
					Cost = 5
				},
				{
					Type = ::Const.World.Spawn.Troops.NomadCutthroat,
					Cost = 14
				},
				{
					Type = ::Const.World.Spawn.Troops.NomadOutlaw,
					MinR = 225,
					Cost = 20
				}
			]
		},
		{
			Weight = 10,
			Types = [
				{
					Type = ::Const.World.Spawn.Troops.LegendSighthound,
					Cost = 5,
					MaxCount = 5
				}
			]
		},
		{
			Weight = 12,
			Types = [
				{
					Type = ::Const.World.Spawn.Troops.NomadSlinger,
					Cost = 12
				},
				{
					Type = ::Const.World.Spawn.Troops.NomadArcher,
					MinR = 250,
					Cost = 30
				}
			]
		}
	]
};

::Const.World.Spawn.NomadRaiders =
{
	Name = "NomadRaiders",
	IsDynamic = true,
	MovementSpeedMult = 1.0,
	VisibilityMult = 1.0,
	VisionMult = 1.0,
	Body = "figure_nomad_01",
	Fixed = [],
	MinR = 63, // TEST
	MaxR = 600
	Troops =
	[
		{
			Weight = 60,
			Types = [
				{
					Type = ::Const.World.Spawn.Troops.Slave,
					MaxR = 75,
					Cost = 5
				},
				{
					Type = ::Const.World.Spawn.Troops.NomadCutthroat,
					Cost = 15
				},
				{
					Type = ::Const.World.Spawn.Troops.NomadOutlaw,
					MinR = 100,
					Cost = 20
				}
			]
		},
		{
			Weight = 5,
			Types = [
				{
					Type = ::Const.World.Spawn.Troops.LegendSighthound,
					Cost = 5,
					MaxCount = 5
				}
			]
		},
		{
			Weight = 20,
			MinR = 120,
			Types =
			[
				{
					Type = ::Const.World.Spawn.Troops.NomadArcher,
					MinR = 120,
					Cost = 20
				},
				{
					Type = ::Const.World.Spawn.Troops.DesertStalker, //looks like M.Archer
					MinR = 420,
					Cost = 65,
					Roll = true
				}
			]
		},
		{
			Weight = 15,
			Types =
			[
				{
					Type = ::Const.World.Spawn.Troops.NomadSlinger,
					Cost = 15
				}
			]
		},
		{
			Weight = 5,
			MinR = 140,
			Types =
			[
				{
					Type = ::Const.World.Spawn.Troops.NomadLeader,
					Cost = 40,
					Roll = true,
					MaxCount = 3
				}
			]
		},
		{
			Weight = 10,
			MinR = 300,
			Types = [
				{
					Type = ::Const.World.Spawn.Troops.Assassin,
					Roll = true,
					Cost = 45,
					MaxCount = 6
				}
			]
		},
		{
			Weight = 10,
			MinR = 420,
			Types = [
				{
					Type = ::Const.World.Spawn.Troops.DesertDevil,
					Cost = 55,
					Roll = true,
					MaxCount = 6
				}
			]
		},
		{
			Weight = 10,
			MinR = 420,
			Types = [
				{
					Type = ::Const.World.Spawn.Troops.LegendEscapedGladiator,
					Cost = 55,
					Roll = true,
					MaxCount = 6
				}
			]
		},
		{
			Weight = 10,
			MinR = 420,
			Types = [
				{
					Type = ::Const.World.Spawn.Troops.Executioner,
					Cost = 50,
					Roll = true,
					MaxCount = 4
				},
				{
					MinR = 600,
					Type = ::Const.World.Spawn.Troops.LegendExecutionerHigh,
					Cost = 60,
					Roll = true,
					MaxCount = 4
				}
			]
		}
	]
};

::Const.World.Spawn.NomadDefenders =
{
	Name = "NomadDefenders",
	IsDynamic = true,
	MovementSpeedMult = 1.0,
	VisibilityMult = 1.0,
	VisionMult = 1.0,
	Body = "figure_nomad_01",
	Fixed = [],
	MinR = 63, // TEST
	MaxR = 600
	Troops =
	[
		{
			Weight = 60,
			Types =
			[
				{
					Type = ::Const.World.Spawn.Troops.NomadCutthroat,
					Cost = 13
				},
				{
					Type = ::Const.World.Spawn.Troops.NomadOutlaw,
					Cost = 18
				}
			]
		},
		{
			Weight = 5,
			Types = [
				{
					Type = ::Const.World.Spawn.Troops.LegendSighthound,
					Cost = 5,
					MaxCount = 5
				}
			]
		},
		{
			Weight = 20,
			MinR = 120,
			Types =
			[
				{
					Type = ::Const.World.Spawn.Troops.NomadArcher,
					MinR = 120,
					Cost = 20
				},
				{
					Type = ::Const.World.Spawn.Troops.DesertStalker, //looks like M.Archer
					MinR = 420,
					Cost = 65,
					Roll = true
				}
			]
		},
		{
			Weight = 15,
			Types =
			[
				{
					Type = ::Const.World.Spawn.Troops.NomadSlinger,
					Cost = 15
				}
			]
		},
		{
			Weight = 5,
			MinR = 140,
			Types =
			[
				{
					Type = ::Const.World.Spawn.Troops.NomadLeader,
					Cost = 40,
					Roll = true,
					MaxCount = 3
				}
			]
		},
		{
			Weight = 10,
			MinR = 300,
			Types = [
				{
					Type = ::Const.World.Spawn.Troops.Assassin,
					Roll = true,
					Cost = 45,
					MaxCount = 6
				}
			]
		},
		{
			Weight = 10,
			MinR = 420,
			Types = [
				{
					Type = ::Const.World.Spawn.Troops.DesertDevil,
					Cost = 55,
					Roll = true,
					MaxCount = 6
				}
			]
		},
		{
			Weight = 10,
			MinR = 420,
			Types = [
				{
					Type = ::Const.World.Spawn.Troops.LegendEscapedGladiator,
					Cost = 55,
					Roll = true,
					MaxCount = 6
				}
			]
		},
		{
			Weight = 10,
			MinR = 420,
			Types = [
				{
					Type = ::Const.World.Spawn.Troops.Executioner,
					Cost = 50,
					Roll = true,
					MaxCount = 4
				},
				{
					MinR = 600,
					Type = ::Const.World.Spawn.Troops.LegendExecutionerHigh,
					Cost = 60,
					Roll = true,
					MaxCount = 4
				}
			]
		}
	]
};
