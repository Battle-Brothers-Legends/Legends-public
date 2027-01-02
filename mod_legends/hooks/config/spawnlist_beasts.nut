::Const.World.Spawn.Kraken =
{
	Name = "Kraken",
	IsDynamic = true,
	MovementSpeedMult = 0.0,
	VisibilityMult = 0.5,
	VisionMult = 1.0,
	Body = "figure_kraken_01",
	MaxR = 1,
	Fixed = [
		{
			Type = ::Const.World.Spawn.Troops.Kraken,
			Cost = 1,
			Weight = 100
		}
	],
	Troops = []
}

::Const.World.Spawn.Direwolves =
{
	Name = "Direwolves",
	IsDynamic = true,
	MovementSpeedMult = 1.0,
	VisibilityMult = 1.0,
	VisionMult = 1.0,
	Body = "figure_werewolf_01",
	MaxR = 535,
	Troops = [
		{
			Weight = 20,
			MinR = 550,
			Types = [
				{
					Type = ::Const.World.Spawn.Troops.LegendWhiteDirewolf,
					Cost = 400,
					MaxCount = 3,
					Roll = true
				}
			]
		},
		{
			Weight = 80,
			Types = [
				{
					Type = ::Const.World.Spawn.Troops.Direwolf,
					Cost = 21
				},
				{
					MinR = 220,
					Type = ::Const.World.Spawn.Troops.DirewolfHIGH,
					Cost = 28
				}
			]
		}
	]
}

::Const.World.Spawn.Ghouls =
{
	Name = "Ghouls",
	IsDynamic = true,
	MovementSpeedMult = 1.0,
	VisibilityMult = 1.0,
	VisionMult = 1.0,
	Body = "figure_ghoul_01",
	MaxR = 484,
	MinR = 30,
	Troops = [
		{
			Weight = 90,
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
			Weight = 10,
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
			Weight = 20,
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
			Weight = 10,
			MinR = 650,
			Types = [
				{
					Type = ::Const.World.Spawn.Troops.LegendSkinGhoulMED,
					Cost = 120,
				}
			]
		},
		{
			Weight = 5,
			MinR = 750
			Types = [
				{
					Type = ::Const.World.Spawn.Troops.LegendSkinGhoulHIGH,
					Cost = 250,
					Roll = true
				}
			]
		}
	]
}

::Const.World.Spawn.Lindwurm =
{
	Name = "Lindwurm",
	IsDynamic = true,
	MovementSpeedMult = 1.0,
	VisibilityMult = 1.0,
	VisionMult = 1.0,
	Body = "figure_lindwurm_01",
	MaxR = 600, //WAS 800
	Troops = [
		{
			Weight = 100,
			Types = [
				{
					Type = ::Const.World.Spawn.Troops.Lindwurm,
					Cost = 80
				}
			]
		},
		{
			Weight = 20,
			MinR = 1200,
			Types = [
				{
					Type = ::Const.World.Spawn.Troops.LegendStollwurm,
					Cost = 400,
					Roll = true,
					MaxCount = 3
				}
			]
		}
	]
}

::Const.World.Spawn.Unhold =
{
	Name = "Unhold",
	IsDynamic = true,
	MovementSpeedMult = 1.0,
	VisibilityMult = 1.0,
	VisionMult = 1.0,
	Body = "figure_unhold_01",
	MaxR = 500,
	Troops = [
		{
			Weight = 100,
			Types = [
				{
					Type = ::Const.World.Spawn.Troops.Unhold,
					Cost = 50
				}
			]
		},
		{
			Weight = 5,
			MinR = 650,
			Types = [
				{
					Type = ::Const.World.Spawn.Troops.LegendRockUnhold,
					Cost = 400,
					Roll = true,
					MaxCount = 3
				}
			]
		}
	]
}

::Const.World.Spawn.UnholdFrost =
{
	Name = "UnholdFrost",
	IsDynamic = true,
	MovementSpeedMult = 1.0,
	VisibilityMult = 1.0,
	VisionMult = 1.0,
	Body = "figure_unhold_02",
	MaxR = 550,
	Troops = [
		{
			Weight = 100,
			Types = [
				{
					Type = ::Const.World.Spawn.Troops.UnholdFrost,
					Cost = 60
				}
			]
		},
		{
			Weight = 5,
			MinR = 650,
			Types = [
				{
					Type = ::Const.World.Spawn.Troops.LegendRockUnhold,
					Cost = 400,
					Roll = true,
					MaxCount = 3
				}
			]
		}
	]
}

::Const.World.Spawn.UnholdBog =
{
	Name = "UnholdBog",
	IsDynamic = true,
	MovementSpeedMult = 1.0,
	VisibilityMult = 1.0,
	VisionMult = 1.0,
	Body = "figure_unhold_03",
	MaxR = 500,
	Troops = [
		{
			Weight = 100,
			Types = [
				{
					Type = ::Const.World.Spawn.Troops.UnholdBog,
					Cost = 50
				}
			]
		},
		{
			Weight = 5,
			MinR = 650,
			Types = [
				{
					Type = ::Const.World.Spawn.Troops.LegendRockUnhold,
					Cost = 400,
					Roll = true,
					MaxCount = 3
				}
			]
		}
	]
}

::Const.World.Spawn.Spiders =
{
	Name = "Spiders",
	IsDynamic = true,
	MovementSpeedMult = 1.0,
	VisibilityMult = 1.0,
	VisionMult = 1.0,
	Body = "figure_spider_01",
	MaxR = 384,
	Troops = [
		{
			Weight = 20,
			MinR = 500,
			Types = [
				{
					Type = ::Const.World.Spawn.Troops.LegendRedbackSpider,
					Cost = 250,
					Roll = true,
					MaxCount = 5
				}
			]
		},
		{
			Weight = 50,
			Types = [
				{
					Type = ::Const.World.Spawn.Troops.Spider,
					Cost = 15
				}
			]
		},
		{
			Weight = 20,
			MinR = 100,
			Types = [
				{
					Type = ::Const.World.Spawn.Troops.LegendSpiderSoldier,
					Cost = 25
				}
			]
		},
		{
			Weight = 12,
			MinR = 150,
			Types = [
				{
					Type = ::Const.World.Spawn.Troops.LegendSpiderLeaper,
					Cost = 30
				}
			]
		},
		{
			Weight = 12,
			MinR = 150,
			Types = [
				{
					Type = ::Const.World.Spawn.Troops.LegendSpiderWeaver,
					Cost = 30
				}
			]
		}
	]
}

::Const.World.Spawn.LegendSpiderNest <-
{
	Name = "SpiderNest",
	IsDynamic = true,
	MovementSpeedMult = 1.0,
	VisibilityMult = 1.0,
	VisionMult = 1.0,
	Body = "figure_spider_01",
	MaxR = 384,
	Troops = [
		{
			Weight = 10,
			MinR = 500,
			Types = [
				{
					Type = ::Const.World.Spawn.Troops.LegendRedbackSpider,
					Cost = 250,
					Roll = true,
					MaxCount = 5
				}
			]
		},
		{
			Weight = 20,
			Types = [
				{
					Type = ::Const.World.Spawn.Troops.Spider,
					Cost = 15
				}
			]
		},
		{
			Weight = 20,
			Types = [
				{
					Type = ::Const.World.Spawn.Troops.LegendSpiderSoldier,
					Cost = 25
				}
			]
		},
		{
			Weight = 20,
			Types = [
				{
					Type = ::Const.World.Spawn.Troops.LegendSpiderLeaper,
					Cost = 30
				}
			]
		},
		{
			Weight = 40,
			Types = [
				{
					Type = ::Const.World.Spawn.Troops.LegendSpiderWeaver,
					Cost = 30
				}
			]
		}
	]
}

::Const.World.Spawn.LegendSpiderBrood <-
{
	Name = "SpiderBrood",
	IsDynamic = true,
	MovementSpeedMult = 1.0,
	VisibilityMult = 1.0,
	VisionMult = 1.0,
	Body = "figure_spider_01",
	MaxR = 384,
	Troops = [
		{
			Weight = 30,
			Types = [
				{
					Type = ::Const.World.Spawn.Troops.LegendSpiderSoldier,
					Cost = 25
				}
			]
		},
		{
			Weight = 25,
			Types = [
				{
					Type = ::Const.World.Spawn.Troops.LegendSpiderLeaper,
					Cost = 30
				}
			]
		},
		{
			Weight = 25,
			Types = [
				{
					Type = ::Const.World.Spawn.Troops.LegendSpiderWeaver,
					Cost = 30
				}
			]
		},
		{
			Weight = 20,
			Types = [
				{
					Type = ::Const.World.Spawn.Troops.LegendRedbackSpider,
					Cost = 100
				}
			]
		}
	]
}

//Kept alps the same because they're cool already and I dunno what demon alps terrain would reall be
::Const.World.Spawn.Alps =
{
	Name = "Alps",
	IsDynamic = true,
	MovementSpeedMult = 1.0,
	VisibilityMult = 1.0,
	VisionMult = 1.0,
	Body = "figure_alp_01",
	MaxR = 600,
	Troops = [
		{
			Weight = 85,
			Types = [
				{
					Type = ::Const.World.Spawn.Troops.Alp,
					Cost = 30
				}
			]
		},
		{
			Weight = 10,
			Types = [
				{
					Type = ::Const.World.Spawn.Troops.Direwolf,
					Cost = 20
				}
			]
		},
		{
			Weight = 5,
			MinR = 450,
			Types = [
				{
					Type = ::Const.World.Spawn.Troops.LegendDemonAlp,
					Cost = 105
				}
			]
		}
	]
}

::Const.World.Spawn.Schrats =
{
	Name = "Schrats",
	IsDynamic = true,
	MovementSpeedMult = 1.0,
	VisibilityMult = 1.0,
	VisionMult = 1.0,
	Body = "figure_schrat_01",
	MaxR = 800,
	Troops = [
		{
			Weight = 100,
			Types = [
				{
					Type = ::Const.World.Spawn.Troops.Schrat,
					Cost = 70
				}
			]
		},
		{
			Weight = 10,
			MinR = 750,
			Types = [
				{
					Type = ::Const.World.Spawn.Troops.LegendGreenwoodSchrat,
					Cost = 320,
					Roll = true,
					MaxCount = 3
				}
			]
		}
	]
}

::Const.World.Spawn.HexenAndMore =
{
	Name = "HexenAndMore",
	IsDynamic = true,
	MovementSpeedMult = 1.0,
	VisibilityMult = 1.0,
	VisionMult = 1.0,
	Body = "figure_hexe_01",
	MinR = 100,
	MaxR = 500,
	Fixed = [
		{
			Type = ::Const.World.Spawn.Troops.Hexe,
			Cost = 50,
			MinGuards = 1,
			MaxGuards = 2,
			MaxGuardsWeight = 66,
			Weight = 0, //0 Weight guarantees this will be added
			Guards = [
				{
					Type = ::Const.World.Spawn.Troops.DirewolfBodyguard,
					Cost = 20,
					function Weight(scale) {
						return 50;
					}
				},
				{
					Type = ::Const.World.Spawn.Troops.SpiderBodyguard,
					Cost = 20,
					function Weight(scale) {
						return 50;
					}
				}
			]
		}
	],
	Troops = [
		{
			Weight = 22,
			Types = [
				{
					Type = ::Const.World.Spawn.Troops.Direwolf,
					Cost = 21
				},
				{
					Type = ::Const.World.Spawn.Troops.DirewolfHIGH,
					MinR = 220,
					Cost = 28
				}
			]
		},
		{
			Weight = 3,
			MinR = 420,
			Types = [
				{
					Type = ::Const.World.Spawn.Troops.LegendBear,
					Cost = 60
				}
			]
		},
		{
			Weight = 25,
			Types = [
				{
					Type = ::Const.World.Spawn.Troops.Spider,
					Cost = 15
				}
			]
		},
		{
			Weight = 10,
			Types = [
				{
					Type = ::Const.World.Spawn.Troops.BanditThug,
					Cost = 8
				},
				{
					Type = ::Const.World.Spawn.Troops.BanditRaiderLOW,
					Cost = 16
				},
				{
					Type = ::Const.World.Spawn.Troops.BanditRaider,
					MinR = 225,
					Cost = 20
				},
				{
					MinR = 400,
					Type = ::Const.World.Spawn.Troops.BanditMarauder,
					Cost = 30
				}
			]
		},
		{
			Weight = 10,
			Types =
			[
				{
					Type = ::Const.World.Spawn.Troops.BanditMarksmanLOW,
					Cost = 12
				},
				{
					MinR = 320,
					Type = ::Const.World.Spawn.Troops.BanditMarksman,
					Cost = 18
				},
				{
					MinR = 450,
					Type = ::Const.World.Spawn.Troops.MasterArcher,
					Cost = 40,
					Roll = true
				}
			]
		},
		{
			Weight = 10,
			Types = [
				{
					Type = ::Const.World.Spawn.Troops.GhoulLOW,
					Cost = 9
				},
				{
					Type = ::Const.World.Spawn.Troops.Ghoul,
					Cost = 19
				},
				{
					Type = ::Const.World.Spawn.Troops.GhoulHIGH,
					MinR = 350,
					Cost = 35,
					Roll = true
				}
			]
		},
		{
			Weight = 5,
			MinR = 420,
			Types = [
				{
					Type = ::Const.World.Spawn.Troops.Unhold,
					Cost = 50
				},
				{
					Type = ::Const.World.Spawn.Troops.UnholdBog,
					Cost = 50
				}
			]
		},
		{
			Weight = 5,
			MinR = 420,
			Types = [
				{
					Type = ::Const.World.Spawn.Troops.Schrat,
					Cost = 70
				}
			]
		},
		{
			Weight = 20,
			Types = [
				{
					Type = ::Const.World.Spawn.Troops.Hexe,
					Cost = 50,
					MinGuards = 1,
					MaxGuards = 2,
					MaxGuardsWeight = 50,
					Guards = [
						{
							Type = ::Const.World.Spawn.Troops.DirewolfBodyguard,
							Cost = 20,
							function Weight(scale) {
								return 50;
							}
						},
						{
							Type = ::Const.World.Spawn.Troops.SpiderBodyguard,
							Cost = 20,
							function Weight(scale) {
								return 50;
							}
						}
					]
				},
				{
					Type = ::Const.World.Spawn.Troops.LegendHexeLeader,
					MinR = 600,
					Cost = 400,
					MaxCount = 3,
					MinGuards = 2,
					MaxGuards = 3,
					MaxGuardsWeight = 50,
					Guards = [
						{
							Type = ::Const.World.Spawn.Troops.LegendWhiteDirewolfBodyguard,
							Cost = 400,
							function Weight(scale) {
								return 50;
							}
						},
						{
							Type = ::Const.World.Spawn.Troops.LegendRedbackSpiderBodyguard,
							Cost = 250,
							function Weight(scale) {
								return 50;
							}
						}
					]
				}
			]
		}
	]
}

::Const.World.Spawn.HexenAndNoSpiders =
{
	Name = "HexenAndNoSpiders",
	IsDynamic = true,
	MovementSpeedMult = 1.0,
	VisibilityMult = 1.0,
	VisionMult = 1.0,
	Body = "figure_hexe_01",
	MinR = 100,
	MaxR = 500,
	Fixed = [
		{
			Type = ::Const.World.Spawn.Troops.Hexe,
			Cost = 50,
			MinGuards = 1,
			MaxGuards = 2,
			MaxGuardsWeight = 66,
			Weight = 0, // 0 guarantees this will be added
			Guards = [
				{
					Type = ::Const.World.Spawn.Troops.DirewolfBodyguard,
					Cost = 20,
					function Weight(scale) {
						return 50;
					}
				}
			]
		}
	],
	Troops = [
		{
			Weight = 35,
			Types = [
				{
					Type = ::Const.World.Spawn.Troops.Direwolf,
					Cost = 21
				},
				{
					Type = ::Const.World.Spawn.Troops.DirewolfHIGH,
					MinR = 220,
					Cost = 28
				}
			]
		},
		{
			Weight = 5,
			Types = [
				{
					Type = ::Const.World.Spawn.Troops.LegendBear,
					MinR = 0.3 * 100,
					Cost = 30
				}
			]
		},
		{
			Weight = 15,
			Types = [
				{
					Type = ::Const.World.Spawn.Troops.BanditThug,
					Cost = 8
				},
				{
					Type = ::Const.World.Spawn.Troops.BanditRaiderLOW,
					Cost = 16
				},
				{
					Type = ::Const.World.Spawn.Troops.BanditRaider,
					MinR = 225,
					Cost = 20
				},
				{
					MinR = 400,
					Type = ::Const.World.Spawn.Troops.BanditMarauder,
					Cost = 30
				}
			]
		},
		{
			Weight = 10,
			Types =
			[
				{
					Type = ::Const.World.Spawn.Troops.BanditMarksmanLOW,
					Cost = 12
				},
				{
					MinR = 320,
					Type = ::Const.World.Spawn.Troops.BanditMarksman,
					Cost = 18
				},
				{
					MinR = 450,
					Type = ::Const.World.Spawn.Troops.MasterArcher,
					Cost = 40,
					Roll = true
				}
			]
		},
		{
			Weight = 15,
			Types = [
				{
					Type = ::Const.World.Spawn.Troops.GhoulLOW,
					Cost = 9
				},
				{
					Type = ::Const.World.Spawn.Troops.Ghoul,
					Cost = 19
				},
				{
					Type = ::Const.World.Spawn.Troops.GhoulHIGH,
					MinR = 0.6 * 500,
					Cost = 35,
					Roll = true
				}
			]
		},
		{
			Weight = 10,
			MinR = 0.75 * 500,
			Types = [
				{
					Type = ::Const.World.Spawn.Troops.Unhold,
					Cost = 50
				},
				{
					Type = ::Const.World.Spawn.Troops.UnholdBog,
					Cost = 50
				}
			]
		},
		{
			Weight = 5,
			MinR = 0.75 * 500,
			Types = [
				{
					Type = ::Const.World.Spawn.Troops.Schrat,
					Cost = 70
				}
			]
		},
		{
			Weight = 20,
			Types = [
				{
					Type = ::Const.World.Spawn.Troops.Hexe,
					Cost = 50,
					MinGuards = 1,
					MaxGuards = 2,
					MaxGuardsWeight = 50,
					Guards = [
						{
							Type = ::Const.World.Spawn.Troops.DirewolfBodyguard,
							Cost = 20,
							function Weight(scale) {
								return 50;
							}
						}
					]
				},
				{
					Type = ::Const.World.Spawn.Troops.LegendHexeLeader,
					MinR = 650,
					Cost = 300,
					MinGuards = 2,
					MaxGuards = 3,
					MaxGuardsWeight = 50,
					Guards = [
						{
							Type = ::Const.World.Spawn.Troops.LegendWhiteDirewolfBodyguard,
							Cost = 400,
							function Weight(scale) {
								return 50;
							}
						},
						{
							Type = ::Const.World.Spawn.Troops.LegendRedbackSpiderBodyguard,
							Cost = 250,
							function Weight(scale) {
								return 50;
							}
						}
					]
				}
			]
		}
	]
}

::Const.World.Spawn.Hyenas =
{
	Name = "Hyenas",
	IsDynamic = true,
	MovementSpeedMult = 1.0,
	VisibilityMult = 1.0,
	VisionMult = 1.0,
	Body = "figure_hyena_01",
	MaxR = 650,
	Troops = [
		{
			Weight = 20,
			Types = [
				{
					Type = ::Const.World.Spawn.Troops.LegendEnragedHyena,
					MinR = 600,
					Cost = 400,
					Roll = true,
					MaxCount = 3
				}
			]
		},
		{
			Weight = 80,
			Types = [
				{
					Type = ::Const.World.Spawn.Troops.Hyena,
					Cost = 15
				},
				{
					Type = this.Const.World.Spawn.Troops.HyenaHIGH,
					MinR = 400,
					Cost = 20
				}
			]
		}
	]
}

::Const.World.Spawn.Serpents =
{
	Name = "Serpents",
	IsDynamic = true,
	MovementSpeedMult = 1.0,
	VisibilityMult = 1.0,
	VisionMult = 1.0,
	Body = "figure_serpent_01",
	MaxR = 560,
	Troops = [
		{
			Weight = 100,
			Types = [
				{
					Type = ::Const.World.Spawn.Troops.Serpent,
					Cost = 25
				}
			]
		}
	]
}

::Const.World.Spawn.SandGolems =
{
	Name = "SandGolems",
	IsDynamic = true,
	MovementSpeedMult = 1.0,
	VisibilityMult = 1.0,
	VisionMult = 1.0,
	Body = "figure_golem_01",
	MaxR = 560,
	Troops = [
		{
			Weight = 100,
			Types = [
				{
					Type = ::Const.World.Spawn.Troops.SandGolem,
					Cost = 18
				},
				{
					Type = ::Const.World.Spawn.Troops.SandGolemMEDIUM,
					MinR = 200,
					Cost = 40
				}
			]
		}
	]
}

::Const.World.Spawn.RandomHexenBeastsNoSpiders <-
{
	Name = "RandomHexenBeastsNoSpiders",
	IsDynamic = true,
	MovementSpeedMult = 1.0,
	VisibilityMult = 1.0,
	VisionMult = 1.0,
	Body = "figure_hexe_01",
	MinR = 100,
	MaxR = 500,
	Fixed = [],
	Troops = [
		{
			Weight = 35,
			Types = [
				{
					Type = ::Const.World.Spawn.Troops.Direwolf,
					Cost = 21
				},
				{
					Type = ::Const.World.Spawn.Troops.DirewolfHIGH,
					MinR = 220,
					Cost = 28
				}
			]
		},
		{
			Weight = 5,
			MinR = 420,
			Types = [
				{
					Type = ::Const.World.Spawn.Troops.LegendBear,
					Cost = 30
				}
			]
		},
		{
			Weight = 15,
			Types = [
				{
					Type = ::Const.World.Spawn.Troops.BanditThug,
					Cost = 8
				},
				{
					Type = ::Const.World.Spawn.Troops.BanditRaiderLOW,
					Cost = 16
				},
				{
					Type = ::Const.World.Spawn.Troops.BanditRaider,
					MinR = 225,
					Cost = 20
				},
				{
					MinR = 400,
					Type = ::Const.World.Spawn.Troops.BanditMarauder,
					Cost = 30
				}
			]
		},
		{
			Weight = 10,
			Types =
			[
				{
					Type = ::Const.World.Spawn.Troops.BanditMarksmanLOW,
					Cost = 12
				},
				{
					MinR = 320,
					Type = ::Const.World.Spawn.Troops.BanditMarksman,
					Cost = 18
				},
				{
					MinR = 450,
					Type = ::Const.World.Spawn.Troops.MasterArcher,
					Cost = 40,
					Roll = true
				}
			]
		},
		{
			Weight = 15,
			Types = [
				{
					Type = ::Const.World.Spawn.Troops.GhoulLOW,
					Cost = 9
				},
				{
					Type = ::Const.World.Spawn.Troops.Ghoul,
					Cost = 19
				},
				{
					Type = ::Const.World.Spawn.Troops.GhoulHIGH,
					MinR = 320,
					Cost = 35,
					Roll = true
				}
			]
		},
		{
			Weight = 10,
			MinR = 420,
			Types = [
				{
					Type = ::Const.World.Spawn.Troops.Unhold,
					Cost = 50
				},
				{
					Type = ::Const.World.Spawn.Troops.UnholdBog,
					Cost = 50
				}
			]
		},
		{
			Weight = 5,
			MinR = 420,
			Types = [
				{
					Type = ::Const.World.Spawn.Troops.Schrat,
					Cost = 70
				}
			]
		}
	]
}
