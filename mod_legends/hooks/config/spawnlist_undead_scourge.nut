if (!("World" in ::Const))
{
	::Const.World <- {};
}

if (!("Spawn" in ::Const.World))
{
	::Const.World.Spawn <- {};
}

::Const.World.Spawn.UndeadScourge <-
{
	Name = "UndeadScourge",
	IsDynamic = true,
	MovementSpeedMult = 0.9,
	VisibilityMult = 1.0,
	VisionMult = 1.0,
	Body = "figure_skeleton_01",
	MaxR = 1214,
	MinR = 76,
	Troops = [
		{
			Weight = 25,
			Types = [
				{
					Type = ::Const.World.Spawn.Troops.SkeletonLight,
					Cost = 13
				},
				{
					Type = ::Const.World.Spawn.Troops.SkeletonMedium,
					Cost = 20
				},
				{
					MinR = 420
					Type = ::Const.World.Spawn.Troops.SkeletonHeavy,
					Cost = 35
				}
			]
		},
		{
			MinR = 250,
			Weight = 20,
			Types = [
				{
					Type = ::Const.World.Spawn.Troops.SkeletonMediumPolearm,
					Cost = 25
				},
				{
					MinR = 360
					Type = ::Const.World.Spawn.Troops.SkeletonHeavyPolearm,
					Cost = 35
				}
			]
		},
		{
			Weight = 5,
			MinR = 450,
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
			Weight = 25,
			Types = [
				{
					Type = ::Const.World.Spawn.Troops.Zombie,
					Cost = 5
				},
				{
					Type = ::Const.World.Spawn.Troops.ZombieYeoman,
					Cost = 12
				},
				{
					MinR = 400,
					Type = ::Const.World.Spawn.Troops.ZombieKnight,
					Cost = 25
				},
				{
					MinR = 600,
					Type = ::Const.World.Spawn.Troops.ZombieBetrayer,
					Cost = 65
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
			Weight = 10,
			MinR = 450,
			Types = [
				{
					Type = ::Const.World.Spawn.Troops.LegendWicht,
					Cost = 40,
					MaxCount = 5
				}
			]
		},
		{
			Weight = 10,
			Types = [
				{
					Type = ::Const.World.Spawn.Troops.Ghost,
					Cost = 20
				}
			]
		},
		{
			Weight = 10,
			MinR = 600,
			Types = [
				{
					Type = ::Const.World.Spawn.Troops.LegendBanshee,
					Cost = 70,
					MaxCount = 3
				}
			]
		},
		{
			Weight = 5
			Types = [
				{
					Type = ::Const.World.Spawn.Troops.LegendMummyLight,
					Cost = 23
				},
				{
					Type = ::Const.World.Spawn.Troops.LegendMummyMedium,
					MinR = 200,
					Cost = 30
				},
				{
					Type = ::Const.World.Spawn.Troops.LegendMummyHeavy,
					MinR = 420,
					Cost = 45
				}
			]
		},
		{
			Weight = 5,
			Types = [
				{
					Type = ::Const.World.Spawn.Troops.Necromancer,
					Cost = 30,
					Roll = true,
					MinGuards = 1,
					MaxGuards = 2,
					MaxGuardsWeight = 50,
					Guards = [
						{
							Type = ::Const.World.Spawn.Troops.ZombieYeomanBodyguard,
							Cost = 12,
							function Weight(scale) {
								local c = 100 - (scale * 100);
								return ::Math.max(0, c);
							}
						},
						{
							Type = ::Const.World.Spawn.Troops.ZombieKnightBodyguard,
							Cost = 25,
							function Weight(scale) {
								local c = 100 - ((1.0 - scale) * 100);
								return ::Math.min(100, c);
							}
						}
					]
				}
			]
		},
		{
			Weight = 5,
			Types = [
				{
					Type = ::Const.World.Spawn.Troops.GhoulLOW,
					Cost = 9
				},
				{
					Type = ::Const.World.Spawn.Troops.Ghoul,
					Cost = 15 // Was 19
				}
			]
		},
		{
			Weight = 5,
			MinR = 320,
			Types = [
				{
					Type = ::Const.World.Spawn.Troops.GhoulHIGH,
					Cost = 35,
					Roll = true
				}
			]
		},
		{
			Weight = 5,
			MinR = 550,
			Types = [
				{
					Type = ::Const.World.Spawn.Troops.LegendSkinGhoulLOW,
					Cost = 80,
					MinR = 550
				}
			]
		},
		{
			Weight = 2,
			MinR = 650,
			Types = [
				{
					Type = ::Const.World.Spawn.Troops.LegendSkinGhoulMED,
					Cost = 120,
				}
			]
		},
		{
			Weight = 1,
			MinR = 750
			Types = [
				{
					Type = ::Const.World.Spawn.Troops.LegendSkinGhoulHIGH,
					Cost = 250,
					Roll = true
				}
			]
		},
		{
			Weight = 5,
			Types = [
				{
					Type = ::Const.World.Spawn.Troops.LegendDemonHound,
					Cost = 20,
					MaxCount = 5
				}
			]
		}
	]
}
