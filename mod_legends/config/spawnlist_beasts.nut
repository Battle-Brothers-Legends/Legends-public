::Const.World.Spawn.LegendHexeLeader <-
{
	Name = "LegendHexeLeader",
	IsDynamic = true,
	MovementSpeedMult = 1.0,
	VisibilityMult = 1.0,
	VisionMult = 1.0,
	Body = "figure_hexe_01",
	MinR = 100,
	Fixed = [
		{
			Type = ::Const.World.Spawn.Troops.LegendHexeLeader,
			Cost = 50,
			MaxCount = 2,
			MinGuards = 2,
			MaxGuards = 3,
			MaxGuardsWeight = 50,
			Weight = 0, // 0 guarantees this will be added
			Guards = [
				{
					Type = ::Const.World.Spawn.Troops.LegendWhiteDirewolfBodyguard,
					Cost = 200,
					function Weight(scale) {
						return 50;
					}
				},
				{
					Type = ::Const.World.Spawn.Troops.LegendRedbackSpiderBodyguard,
					Cost = 150,
					function Weight(scale) {
						return 50;
					}
				}
			]
		}
	],
	Troops = [
		{
			Weight = 10,
			Types = [
				{
					Type = ::Const.World.Spawn.Troops.Hyena,
					Cost = 15
				},
				{
					Type = ::Const.World.Spawn.Troops.HyenaHIGH,
					MinR = 200,
					Cost = 20
				},
				{
					Type = ::Const.World.Spawn.Troops.LegendEnragedHyena,
					MinR = 600,
					Cost = 400
				}
			]
		},
		{
			Weight = 10,
			Types = [
				{
					Type = ::Const.World.Spawn.Troops.Direwolf,
					Cost = 21
				},
				{
					Type = ::Const.World.Spawn.Troops.DirewolfHIGH,
					Cost = 25
				},
				{
					Type = ::Const.World.Spawn.Troops.LegendWhiteDirewolf,
					MinR = 550,
					Cost = 400
				}
			]
		},
		{
			Weight = 25,
			Types = [
				{
					Type = ::Const.World.Spawn.Troops.Spider,
					Cost = 12
				},
				{
					Type = ::Const.World.Spawn.Troops.LegendRedbackSpider,
					MinR = 500,
					Cost = 250
				},
				{
					Type = ::Const.World.Spawn.Troops.Serpent,
					Cost = 25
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
			Weight = 2,
			MinR = 500,
			Types =
			[
				{
					Type = ::Const.World.Spawn.Troops.HedgeKnight,
					Cost = 60,
					Roll = true
				}
			]
		},
		{
			Weight = 2,
			MinR = 450,
			Types =
			[
				{
					Type = ::Const.World.Spawn.Troops.Swordmaster,
					Cost = 40,
					Roll = true
				}
			]
		},
		{
			Weight = 2,
			MinR = 500,
			Types =
			[
				{
					Type = ::Const.World.Spawn.Troops.BanditLeader,
					Cost = 40,
					Roll = true
				}
			]
		},
		{
			Weight = 2,
			MinR = 125,
			Types =
			[
				{
					Type = ::Const.World.Spawn.Troops.LegendRobberBaron,
					Cost = 60,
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
					Cost = 35,
					Roll = true
				}
			]
		},
		{
			Weight = 10,
			Types = [
				{
					Type = ::Const.World.Spawn.Troops.OrcYoungLOW,
					Cost = 13
				},
				{
					Type = ::Const.World.Spawn.Troops.OrcYoung,
					MinR = 160,
					Cost = 16
				},
				{
					Type = ::Const.World.Spawn.Troops.OrcWarriorLOW,
					MinR = 200,
					Cost = 30
				},
				{
					Type = ::Const.World.Spawn.Troops.OrcWarrior,
					MinR = 400,
					Cost = 40
				},
				{
					Type = ::Const.World.Spawn.Troops.LegendOrcElite,
					MinR = 800,
					Cost = 50
				}
			]
		},
		{
			Weight = 5,
			Types = [
				{
					Type = ::Const.World.Spawn.Troops.Unhold,
					Cost = 50
				},
				{
					Type = ::Const.World.Spawn.Troops.UnholdBog,
					Cost = 50
				},
				{
					Type = ::Const.World.Spawn.Troops.LegendRockUnhold,
					Cost = 400
				}
			]
		},
		{
			Weight = 5,
			Types = [
				{
					Type = ::Const.World.Spawn.Troops.Schrat,
					Cost = 70
				},
				{
					Type = ::Const.World.Spawn.Troops.LegendGreenwoodSchrat,
					Cost = 400
				},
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
							Cost = 0,
							function Weight(scale) {
								return 50;
							}
						},
						{
							Type = ::Const.World.Spawn.Troops.SpiderBodyguard,
							Cost = 0,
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
							Cost = 200,
							function Weight(scale) {
								return 50;
							}
						},
						{
							Type = ::Const.World.Spawn.Troops.LegendRedbackSpiderBodyguard,
							Cost = 150,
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

//May need MinR && Legend Beast Cost Change
::Const.World.Spawn.LegendRockUnhold <-
{
	Name = "LegendRockUnhold",
	IsDynamic = true,
	MovementSpeedMult = 1.0,
	VisibilityMult = 1.0,
	VisionMult = 1.0,
	Body = "figure_rock_unhold_01",
	MaxR = 1000,
	Fixed = [
		{
			Type = ::Const.World.Spawn.Troops.LegendRockUnhold,
			Cost = 180,
			Weight = 0
		}
	],
	Troops = [
		{
			Weight = 90,
			Types = [
				{
					Type = ::Const.World.Spawn.Troops.LegendRockUnhold,
					Cost = 300
				}
			]
		},
		{
			Weight = 10,
			Types = [
				{
					Type = ::Const.World.Spawn.Troops.Unhold,
					Cost = 60
				},
				{
					Type = ::Const.World.Spawn.Troops.UnholdBog,
					Cost = 60
				},
				{
					Type = ::Const.World.Spawn.Troops.UnholdFrost,
					Cost = 60
				}
			]
		}
	]
}

//May need MinR && Legend Beast Cost Change
::Const.World.Spawn.LegendSkinGhouls <-
{
	Name = "LegendSkinGhouls",
	IsDynamic = true,
	MovementSpeedMult = 1.0,
	VisibilityMult = 1.0,
	VisionMult = 1.0,
	Body = "figure_skin_ghoul_01", //also has 02 model - not in use but could be for harder groups.
	MaxR = 1000,
	Troops = [
		{
			Weight = 90,
			Types = [
				{
					Type = ::Const.World.Spawn.Troops.LegendSkinGhoulLOW,
					Cost = 50
				},
				{
					Type = ::Const.World.Spawn.Troops.LegendSkinGhoulMED,
					Cost = 120
				}
			]
		},
		{
			Weight = 10,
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

//May need MinR && Legend Beast Cost Change
::Const.World.Spawn.LegendWhiteDirewolf <-
{
	Name = "LegendWhiteDirewolf",
	IsDynamic = true,
	MovementSpeedMult = 1.0,
	VisibilityMult = 1.0,
	VisionMult = 1.0,
	Body = "figure_white_direwolf_01",
	MaxR = 1000, //this may need to be changed i have no idea if this is good or not
	Fixed = [
		{
			Type = ::Const.World.Spawn.Troops.LegendWhiteDirewolf,
			Cost = 150,
			Weight = 100
		}
	],
	Troops = [
		{
			Weight = 20
			Types = [
				{
					Type = ::Const.World.Spawn.Troops.LegendWhiteDirewolf,
					Cost = 400,
					MaxCount = 5
				}
			]
		},
		{
			Weight = 80
			Types = [
				{
					Type = ::Const.World.Spawn.Troops.Direwolf,
					Cost = 20
				},
				{
					Type = ::Const.World.Spawn.Troops.DirewolfHIGH,
					Cost = 25
				}
			]
		}
	]
}

//May need MinR && Legend Beast Cost Change
::Const.World.Spawn.LegendRedbackSpider <-
{
	Name = "LegendRedbackSpider",
	IsDynamic = true,
	MovementSpeedMult = 1.0,
	VisibilityMult = 1.0,
	VisionMult = 1.0,
	Body = "figure_redback_spider_01",
	MaxR = 500,
	Fixed = [
		{
			Type = ::Const.World.Spawn.Troops.LegendRedbackSpider,
			Cost = 0,
			Weight = 0
		}
	],
	Troops = [
		{
			Weight = 90
			Types = [
				{
					Type = ::Const.World.Spawn.Troops.LegendRedbackSpider,
					Cost = 250,
					Roll = true
				}
			]
		},
		{
			Weight = 10
			Types = [
				{
					Type = ::Const.World.Spawn.Troops.Spider,
					Cost = 12
				}
			]
		}
	]
}

//May need MinR && Legend Beast Cost Change
//May want to be kept non-changed too
//Probably won't add these to the beast_roamers_action.nut
::Const.World.Spawn.LegendDemonAlp <-
{
	Name = "LegendDemonAlp",
	IsDynamic = true,
	MovementSpeedMult = 1.1,
	VisibilityMult = 0.7,
	VisionMult = 1.3,
	Body = "figure_demonalp_01",
	MaxR = 1000,
	Fixed = [
		{
			Type = ::Const.World.Spawn.Troops.LegendDemonAlp,
			Cost = 0,
			Weight = 0
		}
	],
	Troops = [
		{
			Weight = 88
			Types = [
				{
					Type = ::Const.World.Spawn.Troops.Alp,
					Cost = 30
				}
			]
		},
		{
			Weight = 12
			Types = [
				{
					Type = ::Const.World.Spawn.Troops.LegendDemonAlp,
					Cost = 105,
					Roll = true
				}
			]
		}
	]
}

//May need MinR && Legend Beast Cost Change
::Const.World.Spawn.LegendStollwurm <-
{
	Name = "LegendStollwurm",
	IsDynamic = true,
	MovementSpeedMult = 0.9,
	VisibilityMult = 1.0,
	VisionMult = 1.1,
	Body = "figure_stollwurm_01",
	MaxR = 500,
	Fixed = [
		{
			Type = ::Const.World.Spawn.Troops.LegendStollwurm,
			Cost = 250,
			Weight = 0
		}
	],
	Troops = [
		{
			Weight = 60
			Types = [
				{
					Type = ::Const.World.Spawn.Troops.Lindwurm,
					Cost = 80
				}
			]
		},
		{
			Weight = 40
			Types = [
				{
					Type = ::Const.World.Spawn.Troops.LegendStollwurm,
					Cost = 500,
					Roll = true
				}
			]
		}
	]
}

//May need MinR && Legend Beast Cost Change
::Const.World.Spawn.LegendGreenwoodSchrat <-
{
	Name = "LegendGreenwoodSchrat",
	IsDynamic = true,
	MovementSpeedMult = 0.8,
	VisibilityMult = 0.9,
	VisionMult = 1.2,
	Body = "figure_greenwood_schrat_01",
	MaxR = 500,
	Fixed = [
		{
			Type = ::Const.World.Spawn.Troops.LegendGreenwoodSchrat,
			Cost = 100,
			Weight = 0
		}
	],
	Troops = [
		{
			Weight = 80
			Types = [
				{
					Type = ::Const.World.Spawn.Troops.Schrat,
					Cost = 70
				}
			]
		},
		{
			Weight = 20
			Types = [
				{
					Type = ::Const.World.Spawn.Troops.LegendGreenwoodSchrat,
					Cost = 350,
					Roll = true
				}
			]
		}
	]
}

::Const.World.Spawn.LegendBasiliskLOW <-
{
	Name = "Basilisks",
	IsDynamic = true,
	MovementSpeedMult = 1.0,
	VisibilityMult = 1.0,
	VisionMult = 1.0,
	Body = "figure_basilisk_01",
	MaxR = 560,
	Troops = [
		{
			Weight = 80,
			Types = [
				{
					Type = ::Const.World.Spawn.Troops.LegendBasiliskDroneLow,
					Cost = 28
				},
				{
					Type = ::Const.World.Spawn.Troops.LegendBasiliskDrone,
					MinR = 200,
					Cost = 40
				},
				{
					Type = ::Const.World.Spawn.Troops.LegendBasiliskSentry,
					MinR = 300,
					Cost = 50
				}
			]
		},
		{
			Weight = 20,
			MinR = 200,
			Types = [
				{
					Type = ::Const.World.Spawn.Troops.LegendBasiliskSentry,
					MinR = 200,
					Cost = 50
				}
			]
		}
	]
}

::Const.World.Spawn.LegendBasiliskMED <-
{
	Name = "Basilisks",
	IsDynamic = true,
	MovementSpeedMult = 1.0,
	VisibilityMult = 1.0,
	VisionMult = 1.0,
	Body = "figure_basilisk_01",
	MaxR = 560,
	Troops = [
		{
			Weight = 80,
			Types = [
				{
					Type = ::Const.World.Spawn.Troops.LegendBasiliskDrone,
					Cost = 20
				}
			]
		},
		{
			Weight = 20,
			MinR = 200,
			Types = [
				{
					Type = ::Const.World.Spawn.Troops.LegendBasiliskSentry,
					MinR = 200,
					Cost = 50
				}
			]
		}
	]
}

::Const.World.Spawn.LegendEnragedHyena <- {
	Name = "LegendEnragedHyena",
	IsDynamic = true,
	MovementSpeedMult = 1.0,
	VisibilityMult = 1.0,
	VisionMult = 1.0,
	Body = "figure_hyena_01",
	MaxR = 800,
	Fixed = [
		{
			Type = ::Const.World.Spawn.Troops.LegendEnragedHyena,
			Cost = 150,
			Weight = 0
		}
	],
	Troops = [
		{
			Weight = 90
			Types = [
				{
					Type = ::Const.World.Spawn.Troops.LegendEnragedHyena,
					Cost = 400,
					Roll = true
				}
			]
		},
		{
			Weight = 10
			Types = [
				{
					Type = ::Const.World.Spawn.Troops.Hyena,
					Cost = 15
				},
				{
					Type = ::Const.World.Spawn.Troops.HyenaHIGH,
					Cost = 20
				}
			]
		}
	]
}
