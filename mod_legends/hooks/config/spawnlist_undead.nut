if (!("World" in ::Const))
{
	::Const.World <- {};
}

if (!("Spawn" in ::Const.World))
{
	::Const.World.Spawn <- {};
}

::Const.World.Spawn.UndeadArmy =
{
	Name = "UndeadArmy",
	IsDynamic = true,
	MovementSpeedMult = 0.9,
	VisibilityMult = 1.0,
	VisionMult = 1.0,
	Body = "figure_skeleton_01",
	MaxR = 625,
	MinR = 52,
	Troops = [
		{
			Weight = 50,
			Types = [
				{
					Type = ::Const.World.Spawn.Troops.SkeletonLight,
					Cost = 13
				},
				{
					MinR = 200,
					Type = ::Const.World.Spawn.Troops.SkeletonMedium,
					Cost = 20
				},
				{
					Type = ::Const.World.Spawn.Troops.SkeletonHeavy,
					MinR = 420,
					Cost = 35
				}
			]
		},
		{
			Weight = 35,
			Types = [
				{
					Type = ::Const.World.Spawn.Troops.SkeletonMediumPolearm,
					Cost = 25
				},
				{
					Type = ::Const.World.Spawn.Troops.SkeletonHeavyPolearm,
					MinR = 360,
					Cost = 35
				}
			]
		},
		{
			Weight = 20,
			MinR = 450,
			Types = [
				{
					Type = ::Const.World.Spawn.Troops.SkeletonGladiator,
					MinR = 320,
					Cost = 40
				}
			]
		},
		{
			Weight = 3,
			Types = [
				{
					Type = ::Const.World.Spawn.Troops.SkeletonPriest,
					Cost = 40,
					Roll = true
					MinGuards = 1,
					MaxGuards = 2,
					MaxGuardsWeight = 33,
					Guards = [
						{
							Type = ::Const.World.Spawn.Troops.SkeletonHeavyBodyguard,
							Cost = 30,
							function Weight(scale) {
								return 100;
							}
						}
					]
				}
			]
		},
		{
			Weight = 5
			Types = [
				{
					Type = ::Const.World.Spawn.Troops.VampireLOW,
					Cost = 30,
					MaxCount = 3
				},
				{
					Type = ::Const.World.Spawn.Troops.Vampire,
					MinR = 360,
					Cost = 50,
					MaxCount = 5
				},
				{
					Type = ::Const.World.Spawn.Troops.LegendVampireLord,
					MinR = 650,
					Cost = 70,
					Roll = true,
					MaxCount = 5
				}
			]
		},
		{
			Weight = 5,
			MinR = 250,
			Types = [
				{
					Type = ::Const.World.Spawn.Troops.LegendDemonHound,
					Cost = 25,
					MaxCount = 5
				}
			]
		}
	]
};

::Const.World.Spawn.Vampires =
{
	Name = "Vampires",
	IsDynamic = true,
	MovementSpeedMult = 1.0,
	VisibilityMult = 1.0,
	VisionMult = 1.0,
	Body = "figure_vampire_02",
	MaxR = 650,
	MinR = 40,
	Troops = [
		{
			Weight = 90,
			Types = [
				{
					Type = ::Const.World.Spawn.Troops.VampireLOW,
					Cost = 30
				},
				{
					Type = ::Const.World.Spawn.Troops.Vampire,
					Cost = 50
					MinR = 360,
				}
			]
		},
		{
			Weight = 10,
			MinR = 650,
			Types = [
				{
					Type = ::Const.World.Spawn.Troops.LegendVampireLord,
					Cost = 70,
					Roll = true
				}
			]
		}
	]
};

::Const.World.Spawn.VampiresAndSkeletons =
{
	Name = "VampiresAndSkeletons",
	IsDynamic = true,
	MovementSpeedMult = 1.0,
	VisibilityMult = 1.0,
	VisionMult = 1.0,
	Body = "figure_vampire_01",
	MaxR = 600,
	MinR = 108,
	Troops = [
		{
			Weight = 65,
			Types = [
				{
					Type = ::Const.World.Spawn.Troops.SkeletonLight,
					Cost = 13
				},
				{
					Type = ::Const.World.Spawn.Troops.SkeletonMedium,
					MinR = 200,
					Cost = 20
				},
				{
					Type = ::Const.World.Spawn.Troops.SkeletonHeavy,
					MinR = 420,
					Cost = 35
				}
			]
		},
		{
			Weight = 30
			Types = [
				{
					Type = ::Const.World.Spawn.Troops.VampireLOW,
					Cost = 30,
					MaxCount = 3
				},
				{
					Type = ::Const.World.Spawn.Troops.Vampire,
					MinR = 360,
					Cost = 50,
					MaxCount = 5
				},
				{
					Type = ::Const.World.Spawn.Troops.LegendVampireLord,
					MinR = 650,
					Cost = 70,
					Roll = true,
					MaxCount = 5
				}
			]
		},
		{
			Weight = 5,
			MinR = 250,
			Types = [
				{
					Type = ::Const.World.Spawn.Troops.LegendDemonHound,
					Cost = 25,
					MaxCount = 5
				}
			]
		}
	]
};
