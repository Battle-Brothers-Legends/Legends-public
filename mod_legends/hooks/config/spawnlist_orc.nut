::Const.World.Spawn.OrcRoamers =
{
	Name = "OrcRoamers",
	IsDynamic = true,
	MovementSpeedMult = 1.0,
	VisibilityMult = 1.0,
	VisionMult = 1.0,
	MaxR = 260,
	MinR = 64,
	Body = "figure_orc_02",
	Troops = [
		{
			Weight = 80,
			Types = [
				{
					Type = ::Const.World.Spawn.Troops.OrcYoungLOW,
					MaxR = 360,
					Cost = 13
				},
				{
					Type = ::Const.World.Spawn.Troops.OrcYoung,
					MinR = 200,
					Cost = 16
				}
			]
		},
		{
			Weight = 15,
			MinR = 200,
			Types = [
				{
					Type = ::Const.World.Spawn.Troops.OrcBerserker,
					Cost = 25
				},
				{
					Type = ::Const.World.Spawn.Troops.LegendOrcMadBerserker,
					MinR = 900,
					Cost = 40,
					MaxCount = 4,
					Roll = true
				}
			]
		},
		{
			Weight = 5,
			MinR = 200,
			Types = [
				{
					Type = ::Const.World.Spawn.Troops.LegendOrcBehemoth,
					Cost = 60,
					Roll = true,
					MaxCount = 2
				}
			]
		}
	]
};

::Const.World.Spawn.OrcScouts =
{
	Name = "OrcScouts",
	IsDynamic = true,
	MovementSpeedMult = 1.0,
	VisibilityMult = 1.0,
	VisionMult = 1.0,
	Body = "figure_orc_01",
	MaxR = 300,
	MinR = 52,
	Troops = [
		{
			Weight = 65,
			Types = [
				{
					Type = ::Const.World.Spawn.Troops.OrcYoungLOW,
					MaxR = 260,
					Cost = 13
				},
				{
					Type = ::Const.World.Spawn.Troops.OrcYoung,
					MinR = 180,
					Cost = 16
				}
			]
		},
		{
			Weight = 15,
			MinR = 200,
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
		}
	]
};

::Const.World.Spawn.OrcRaiders =
{
	Name = "OrcRaiders",
	IsDynamic = true,
	MovementSpeedMult = 1.0,
	VisibilityMult = 1.0,
	VisionMult = 1.0,
	Body = "figure_orc_01",
	MaxR = 822,
	MinR = 72,
	Troops = [
		{
			Weight = 50,
			Types = [
				{
					Type = ::Const.World.Spawn.Troops.OrcYoungLOW,
					MaxR = 260,
					Cost = 13
				},
				{
					Type = ::Const.World.Spawn.Troops.OrcYoung,
					MinR = 180,
					Cost = 16
				}
			]
		},
		{
			Weight = 30,
			MinR = 200,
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
			Weight = 15,
			MinR = 800,
			Types = [
				{
					Type = ::Const.World.Spawn.Troops.LegendOrcElite,
					MinR = 800,
					Cost = 50,
				}
			]
		},
		{
			Weight = 10,
			MinR = 200,
			Types = [
				{
					Type = ::Const.World.Spawn.Troops.OrcBerserker,
					Cost = 25
				},
				{
					Type = ::Const.World.Spawn.Troops.LegendOrcMadBerserker,
					MinR = 900,
					Cost = 40,
					Roll = true,
					MaxCount = 4
				}
			]
		},
		{
			Weight = 5,
			MinR = 500
			Types = [
				{
					Type = ::Const.World.Spawn.Troops.OrcWarlord,
					Cost = 50,
					Roll = true,
					MaxCount = 3
				},
				{
					Type = ::Const.World.Spawn.Troops.LegendOrcTyrant,
					MinR = 900,
					Cost = 60,
					Roll = true,
					MaxCount = 3
				}
			]
		},
		{
			Weight = 5,
			MinR = 200,
			Types = [
				{
					Type = ::Const.World.Spawn.Troops.LegendOrcBehemoth,
					Cost = 60,
					Roll = true,
					MaxCount = 2
				}
			]
		}
	]
};

::Const.World.Spawn.OrcDefenders =
{
	Name = "OrcDefenders",
	IsDynamic = true,
	MovementSpeedMult = 1.0,
	VisibilityMult = 1.0,
	VisionMult = 1.0,
	Body = "figure_orc_01",
	MaxR = 720,
	MinR = 52,
	Fixed = [
		{
			MinR = 500,
			Weight = 2 //percentage chance after min count is met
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
			Weight = 2 //percentage chance after min count is met
		}
	],
	Troops = [
		{
			Weight = 50,
			Types = [
				{
					Type = ::Const.World.Spawn.Troops.OrcYoungLOW,
					MaxR = 260,
					Cost = 13
				},
				{
					Type = ::Const.World.Spawn.Troops.OrcYoung,
					MinR = 180,
					Cost = 16
				}
			]
		},
		{
			Weight = 30,
			MinR = 200,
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
			Weight = 10,
			MinR = 200,
			Types = [
				{
					Type = ::Const.World.Spawn.Troops.OrcBerserker,
					Cost = 25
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
			Weight = 5,
			MinR = 500
			Types = [
				{
					Type = ::Const.World.Spawn.Troops.OrcWarlord,
					Cost = 50,
					Roll = true,
					MaxCount = 4
				},
				{
					Type = ::Const.World.Spawn.Troops.LegendOrcTyrant,
					MinR = 600,
					Cost = 60,
					Roll = true,
					MaxCount = 3
				}
			]
		},
		{
			Weight = 5,
			MinR = 200,
			Types = [
				{
					Type = ::Const.World.Spawn.Troops.LegendOrcBehemoth,
					MinR = 200,
					Cost = 80,
					Roll = true,
					MaxCount = 2
				}
			]
		}
	]
};

::Const.World.Spawn.OrcBoss =
{
	Name = "OrcBoss",
	IsDynamic = true,
	MovementSpeedMult = 1.0,
	VisibilityMult = 1.0,
	VisionMult = 1.0,
	Body = "figure_orc_01",
	MaxR = 798,
	MinR = 164,
	Fixed = [
		{
			MinR = 500,
			Weight = 25 //percentage chance after min count is met
			Type = ::Const.World.Spawn.Troops.OrcWarlord,
			Cost = 50,
			MinCount = 1,
			MaxCount = 3,
		},
		{
			Type = ::Const.World.Spawn.Troops.LegendOrcTyrant,
			MinR = 900,
			Cost = 70,
			MinCount = 1,
			MaxCount = 3,
			Weight = 25 //percentage chance after min count is met
		}
	],
	Troops = [
		{
			Weight = 20,
			Types = [
				{
					Type = ::Const.World.Spawn.Troops.OrcYoung,
					Cost = 16
				}
			]
		},
		{
			Weight = 30,
			MinR = 400,
			Types = [
				{
					Type = ::Const.World.Spawn.Troops.OrcWarrior,
					Cost = 40
				}
			]
		},
		{
			Weight = 15,
			MinR = 800,
			Types = [
				{
					Type = ::Const.World.Spawn.Troops.LegendOrcElite,
					Cost = 50
				}
			]
		},
		{
			Weight = 10,
			Types = [
				{
					Type = ::Const.World.Spawn.Troops.OrcBerserker,
					Cost = 25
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
			Weight = 5,
			MinR = 400,
			Types = [
				{
					Type = ::Const.World.Spawn.Troops.LegendOrcBehemoth,
					Cost = 80,
					Roll = true,
					MaxCount = 2
				}
			]
		}
	]
};

::Const.World.Spawn.YoungOrcsOnly =
{
	Name = "YoungOrcsOnly",
	IsDynamic = true,
	MovementSpeedMult = 1.0,
	VisibilityMult = 1.0,
	VisionMult = 1.0,
	Body = "figure_orc_01",
	MaxR = 350,
	MinR = 50,
	Troops = [
		{
			Weight = 100,
			Types = [
				{
					Type = ::Const.World.Spawn.Troops.OrcYoungLOW,
					MaxR = 260,
					Cost = 13
				},
				{
					Type = ::Const.World.Spawn.Troops.OrcYoung,
					MinR = 180,
					Cost = 16
				}
			]
		}
	]
};

::Const.World.Spawn.YoungOrcsAndBerserkers =
{
	Name = "YoungOrcsAndBerserkers",
	IsDynamic = true,
	MovementSpeedMult = 1.0,
	VisibilityMult = 1.0,
	VisionMult = 1.0,
	Body = "figure_orc_01",
	MaxR = 388,
	MinR = 50,
	Troops = [
		{
			Weight = 70,
			Types = [
				{
					Type = ::Const.World.Spawn.Troops.OrcYoungLOW,
					MaxR = 260,
					Cost = 13
				},
				{
					Type = ::Const.World.Spawn.Troops.OrcYoung,
					MinR = 180,
					Cost = 16
				}
			]
		},
		{
			Weight = 20,
			MinR = 200,
			Types = [
				{
					Type = ::Const.World.Spawn.Troops.OrcBerserker,
					Cost = 25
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
			Weight = 20,
			MinR = 250,
			Types = [
				{
					Type = ::Const.World.Spawn.Troops.LegendOrcBehemoth,
					MinR = 250,
					Cost = 80,
					Roll = true,
					MaxCount = 2
				}
			]
		}
	]
};

::Const.World.Spawn.BerserkersOnly =
{
	Name = "BerserkersOnly",
	IsDynamic = true,
	MovementSpeedMult = 1.0,
	VisibilityMult = 1.0,
	VisionMult = 1.0,
	Body = "figure_orc_01",
	MaxR = 448,
	MinR = 50,
	Troops = [
		{
			Weight = 20,
			MaxR = 400
			Types = [
				{
					Type = ::Const.World.Spawn.Troops.OrcYoungLOW,
					MaxR = 260,
					Cost = 13
				},
				{
					Type = ::Const.World.Spawn.Troops.OrcYoung,
					MinR = 180,
					Cost = 16
				}
			]
		},
		{
			Weight = 70,
			Types = [
				{
					Type = ::Const.World.Spawn.Troops.OrcBerserker,
					Cost = 25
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
			Weight = 10,
			MinR = 200,
			Types = [
				{
					Type = ::Const.World.Spawn.Troops.LegendOrcBehemoth,
					Cost = 80,
					Roll = true,
					MaxCount = 2
				}
			]
		}
	]
};
