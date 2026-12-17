if (!("Effects" in ::Legends)) {
	::Legends.Effects <- {};
}

::Legends.Effects.defaultDef <- function(_def) {
	local snakeCase = ::Legends.DefsHelpers.convertToSnakeCase(_def.Const);
	return {
		Const = _def.Const,
		ID = ::format("%s.%s", _def.Type == "effects_world" ? "effects" : _def.Type, snakeCase),
		Script = ::format("scripts/skills/%s/%s_effect", _def.Type, snakeCase),
		Name = ::Legends.DefsHelpers.convertToDisplayName(_def.Const),
		Icon = ::format("skills/%s_effect.png", snakeCase),
		IconMini = ::format("%s_effect_mini", snakeCase),
		Overlay = ::format("%s_effect", snakeCase),
		Type = _def.Type
	}
}

::Legends.Effects.transformDef <- function (_def) {
	local defaultDef = ::Legends.Effects.defaultDef(_def);
	if (_def.Type == "rune_sigils") {
		local nameTokens = ::Legends.DefsHelpers.tokenizeConst(_def.Const);
		defaultDef.Name <- "Rune Sigil: " + nameTokens[nameTokens.len() - 1];
		defaultDef.Icon <- "ui/rune_sigils/legend_rune_sigil.png";
		defaultDef.IconMini <- "";
		defaultDef.Overlay <- "";
	}
	foreach (key, value in _def) {
		if (key in defaultDef) {
			defaultDef[key] = value; // overwrite
		} else {
			// here's weird situation, we have a slot that was not defined in default, which most likely means bug
			defaultDef[key] <- value;
			::logWarning(::format("effect '%s' defines unknown field '%s' in effects_defs", defaultDef.ID, key));
		}
	}
	return defaultDef;
};

::Legends.Effects.EffectDefObjects <- {};

::Legends.Effects.addEffectDefObjects <- function (_effectDefObjects) {
	foreach (constName, def in _effectDefObjects) {
		if (!("Type" in def))
			def.Type <- "effects";
		def.Const <- constName;
		def = ::Legends.Effects.transformDef(def);
		local hash = ::IO.scriptHashByFilename(def.Script);
		if (hash == null)
			::logError(::format("%s: hash is null for '%s'", def.Const, def.Script));
		::Legends.Effects.EffectDefObjects[hash] <- def;
		if (def.Const in ::Legends.Effect) {
			::Legends.Effect[def.Const] = hash;
		} else {
			::Legends.Effect[def.Const] <- hash;
		}
	}
}

/**
* Provide non-standard slot overwrites here
* Defs get overwritten by int index at runtime.
*/
::Legends.Effect <- {
	// be advised that only a few hooks are using onCreate
	Acid = {
		Name = "Sprayed with Acid",
		Icon = "skills/status_effect_78.png",
		IconMini = "status_effect_78_mini",
		Overlay = ""
	},
	Adrenaline = {
		Icon = "ui/perks/perk_37.png",
		IconMini = "perk_37_mini",
		Overlay = "perk_37"
	},
	AlpPotion = {
		Name = "Enhanced Eye Rods",
		Icon = "skills/status_effect_147.png",
		IconMini = "status_effect_147_mini",
		Overlay = "status_effect_147"
	},
	AncientPriestPotion = {
		Name = "Synapse Blockage",
		Icon = "skills/status_effect_134.png",
		IconMini = "status_effect_134_mini",
		Overlay = "status_effect_134"
	},
	ApotheosisPotion = {
		Name = "Apotheosis"
		Icon = "skills/status_effect_158.png",
		IconMini = "",
		Overlay = "status_effect_158"
	},
	BattleStandard = {
		Name = "For the company!",
		Icon = "ui/perks/perk_28.png",
		IconMini = "perk_28_mini",
		Overlay = ""
	},
	BerserkerMushrooms = {
		Name = "RAGE!!!",
		Icon = "skills/status_effect_67.png",
		IconMini = "status_effect_67_mini",
		Overlay = ""
	},
	BerserkerRage = {
		Name = "Rage",
		Icon = "skills/status_effect_34.png",
		IconMini = "status_effect_34_mini",
		Overlay = "status_effect_34"
	},
	Bleeding = {
		Icon = "skills/status_effect_01.png",
		IconMini = "status_effect_01_mini",
		Overlay = "status_effect_01"
	},
	Captain = {
		Name = "Inspired by a nearby Leader",
		Icon = "ui/perks/perk_26.png",
		IconMini = "perk_26_mini",
		Overlay = ""
	},
	CatPotion = {
		Name = "Heightened Reflexes",
		Icon = "skills/status_effect_93.png",
		IconMini = "status_effect_93_mini",
		Overlay = "status_effect_93"
	},
	Charmed = {
		Icon = "skills/status_effect_85.png",
		IconMini = "status_effect_85_mini",
		Overlay = "status_effect_85"
	},
	Chilled = {
		Icon = "skills/status_effect_109.png",
		IconMini = "status_effect_109_mini",
		Overlay = "status_effect_109"
	},
	Dazed = {
		Icon = "skills/status_effect_87.png",
		IconMini = "status_effect_87_mini",
		Overlay = "status_effect_87"
	},
	DebilitatingAttack = {
		Icon = "ui/perks/perk_34.png",
		IconMini = "perk_34_mini",
		Overlay = "perk_34"
	},
	Debilitated = {
		Icon = "ui/perks/perk_34.png",
		IconMini = "perk_34_mini",
		Overlay = "perk_34"
	},
	DirewolfPotion = {
		Name = "Elasticized Sinew",
		Icon = "skills/status_effect_139.png",
		IconMini = "",
		Overlay = "status_effect_139"
	},
	Disarmed = {
		Icon = "skills/status_effect_111.png",
		IconMini = "status_effect_111_mini",
		Overlay = "status_effect_111"
	},
	Distracted = {
		Icon = "skills/status_effect_122.png",
		IconMini = "status_effect_122_mini",
		Overlay = "status_effect_122"
	},
	Dodge = {
		Icon = "ui/perks/perk_01.png",
		IconMini = "perk_01_mini",
		Overlay = ""
	},
	DoubleStrike = {
		Name = "Flux!",
		Overlay = ""
	},
	DrumsOfWar = {
		Icon = "skills/status_effect_105.png",
		IconMini = "",
		Overlay = "status_effect_105"
	},
	FakeCharmed = {
		Name = "Charmed",
		Icon = "skills/status_effect_85.png",
		IconMini = "status_effect_85_mini",
		Overlay = "status_effect_85"
	},
	FallenHeroPotion = {
		Name = "Reactive Muscle Tissue",
		Icon = "skills/status_effect_136.png",
		IconMini = "",
		Overlay = "status_effect_136"
	},
	GeistPotion = {
		Name = "Kinetic Coating",
		Icon = "skills/status_effect_137.png",
		IconMini = "",
		Overlay = "status_effect_137"
	},
	GoblinGruntPotion = {
		Name = "Reactive Leg Muscles",
		Icon = "skills/status_effect_124.png",
		IconMini = "",
		Overlay = "status_effect_124"
	},
	GoblinOverseerPotion = {
		Name = "Mutated Cornea",
		Icon = "skills/status_effect_126.png",
		IconMini = "",
		Overlay = "status_effect_126"
	},
	GoblinPoison = {
		Name = "Poisoned (goblin)",
		Icon = "skills/status_effect_54.png",
		IconMini = "status_effect_54_mini",
		Overlay = ""
	},
	GoblinShamanPotion = {
		Name = "Hyperactive Sweat Glands",
		Icon = "skills/status_effect_125.png",
		IconMini = "status_effect_125_mini",
		Overlay = "status_effect_125"
	},
	GrandDivinerPotion = {
		Name = "Cursed Sight",
		Icon = "skills/status_effect_152.png",
		IconMini = "",
		Overlay = "status_effect_152"
	},
	GreaterFleshGolemPotion = {
		Name = "Mutated Glands",
		Icon = "skills/status_effect_156.png",
		IconMini = "",
		Overlay = "status_effect_156"
	},
	GruesomeFeast = {
		Name = "Feasted",
		Icon = "skills/status_effect_10.png",
		IconMini = "status_effect_10_mini",
		Overlay = ""
	},
	HexMaster = {
		Name = "Protected by a Hex",
		Icon = "skills/status_effect_84.png",
		IconMini = "status_effect_84_mini",
		Overlay = ""
	},
	HexSlave = {
		Name = "Hex",
		Icon = "skills/status_effect_84.png",
		IconMini = "status_effect_84_mini",
		Overlay = ""
	},
	HexePotion = {
		Name = "Sympathetic Call",
		Icon = "skills/status_effect_148.png",
		IconMini = "status_effect_148_mini",
		Overlay = "status_effect_148"
	},
	HolyWater = {
		Name = "Sprayed with Blessed Water",
		Icon = "skills/status_effect_68.png",
		IconMini = "status_effect_68_mini",
		Overlay = "status_effect_68"
	},
	HonorGuardPotion = {
		Name = "Subdermal Stitching",
		Icon = "skills/status_effect_132.png",
		IconMini = "status_effect_132_mini",
		Overlay = "status_effect_132"
	},
	Horrified = {
		Icon = "skills/status_effect_70.png",
		IconMini = "status_effect_70_mini",
		Overlay = "status_effect_70"
	},
	HyenaPotion = {
		Name = "Subdermal Clotting",
		Icon = "skills/status_effect_143.png",
		IconMini = "",
		Overlay = "status_effect_143"
	},
	ImmuneToPoison = {
		Script = "scripts/skills/effects/antidote_effect",
		Icon = "skills/status_effect_118.png",
		IconMini = "status_effect_118_mini",
		Overlay = "status_effect_118"
	},
	IfritPotion = {
		Name = "Stone Skin",
		Icon = "skills/status_effect_141.png",
		IconMini = "status_effect_141_mini",
		Overlay = "status_effect_141"
	},
	IjirokPotion = {
		Name = "Auspice of the Mad God",
		Icon = "skills/status_effect_150.png",
		IconMini = "status_effect_150_mini",
		Overlay = "status_effect_150"
	},
	Indomitable = {
		Icon = "ui/perks/perk_30.png",
		IconMini = "perk_30_mini",
		Overlay = "perk_30"
	},
	InsectSwarm = {
		Name = "Swarm of Insects",
		Icon = "skills/status_effect_57.png",
		IconMini = "status_effect_57_mini",
		Overlay = "status_effect_57"
	},
	IronWill = {
		Icon = "skills/status_effect_92.png",
		IconMini = "status_effect_92_mini",
		Overlay = "status_effect_92"
	},
	KillingFrenzy = {
		Name = "Killing Frenzy!",
		Icon = "ui/perks/perk_36.png",
		IconMini = "perk_36_mini",
		Overlay = "perk_36"
	},
	KrakenEnsnare = {
		Name = "Entangled",
		Icon = "skills/status_effect_95.png",
		IconMini = "status_effect_95_mini",
		Overlay = "status_effect_95"
	},
	KrakenPotion = {
		Name = "Ascendant Flesh",
		Icon = "skills/status_effect_154.png",
		IconMini = "",
		Overlay = "status_effect_154"
	},
	LesserFleshGolemPotion = {
		Name = "Bizarre Steroid",
		Icon = "skills/status_effect_155.png",
		IconMini = "",
		Overlay = "status_effect_155"
	},
	LindwurmAcid = {
		Name = "Sprayed with Acid",
		Icon = "skills/status_effect_78.png",
		IconMini = "status_effect_78_mini",
		Overlay = ""
	},
	LindwurmPotion = {
		Name = "Acidic blood",
		Icon = "skills/status_effect_140.png",
		IconMini = "status_effect_140_mini",
		Overlay = "status_effect_140"
	},
	LionheartPotion = {
		Name = "Enhanced Bravery",
		Icon = "skills/status_effect_90.png",
		IconMini = "status_effect_90_mini",
		Overlay = "status_effect_90"
	}
	LoneWolf = {
		Icon = "ui/perks/perk_61.png",
		IconMini = "perk_61_mini",
		Overlay = ""
	},
	LorekeeperPotion = {
		Name = "Lorekeeper\'s Rib Bone",
		Icon = "skills/status_effect_151.png",
		IconMini = "status_effect_151_mini",
		Overlay = "status_effect_151"
	},
	NachzehrerPotion = {
		Name = "Hyperactive Tissue Growth",
		Icon = "skills/status_effect_149.png",
		IconMini = "",
		Overlay = "status_effect_149"
	},
	NecromancerPotion = {
		Name = "Visions",
		Icon = "skills/status_effect_138.png",
		IconMini = "",
		Overlay = "status_effect_138"
	},
	NecrosavantPotion = {
		Name = "Parasitic Blood",
		Icon = "skills/status_effect_133.png",
		IconMini = "status_effect_133_mini",
		Overlay = "status_effect_133"
	},
	Net = {
		Name = "Trapped in Net",
		Icon = "skills/status_effect_58.png",
		IconMini = "status_effect_58_mini",
		Overlay = "status_effect_58"
	},
	Nightmare = {
		Name = "Nightmares",
		Icon = "skills/status_effect_81.png",
		IconMini = "status_effect_81_mini",
		Overlay = "status_effect_81"
	},
	NightVision = {
		Icon = "skills/status_effect_98.png",
		IconMini = "status_effect_98_mini",
		Overlay = "status_effect_98"
	},
	NineLives = {
		Icon = "ui/perks/perk_07.png",
		IconMini = "", // why do we clear these?
		Overlay = ""
	},
	OrcBerserkerPotion = {
		Name = "Berserker Rage",
		Icon = "skills/status_effect_129.png",
		IconMini = "status_effect_129_mini",
		Overlay = "status_effect_129"
	},
	OrcWarlordPotion = {
		Name = "Font of Strength",
		Icon = "skills/status_effect_130.png",
		IconMini = "",
		Overlay = "status_effect_130"
	},
	OrcWarriorPotion = {
		Name = "Sensory Redundancy",
		Icon = "skills/status_effect_128.png",
		IconMini = "status_effect_128_mini",
		Overlay = "status_effect_128"
	},
	OrcYoungPotion = {
		Name = "Kinetic Blows",
		Icon = "skills/status_effect_127.png",
		IconMini = "",
		Overlay = "status_effect_127"
	},
	Overwhelmed = {
		Icon = "skills/status_effect_74.png",
		IconMini = "status_effect_74_mini",
		Overlay = "status_effect_74"
	},
	PoisonCoat = {
		Name = "Weapon Coated with Poison",
		Icon = "skills/status_effect_66.png",
		IconMini = "status_effect_66_mini",
		Overlay = ""
	},
	PossessedUndead = {
		Name = "Possessed",
		Icon = "skills/status_effect_69.png",
		IconMini = "status_effect_69_mini",
		Overlay = "status_effect_69"
	},
	PossessingUndead = {
		Icon = "skills/status_effect_69.png",
		IconMini = "status_effect_69_mini",
		Overlay = "status_effect_69"
	},
	RachegeistPotion = {
		Name = "Ghastly Aura",
		Icon = "skills/status_effect_153.png",
		IconMini = "status_effect_153_mini",
		Overlay = "status_effect_153"
	},
	Rallied = {
		Icon = "skills/status_effect_56.png",
		IconMini = "status_effect_56_mini",
		Overlay = ""
	},
	RecoveryPotion = {
		Name = "Enhanced Stamina",
		Icon = "skills/status_effect_89.png",
		IconMini = "status_effect_89_mini",
		Overlay = "status_effect_89"
	},
	Reforming = {
		Icon = "skills/status_effect_05.png",
		IconMini = "status_effect_05_mini",
		Overlay = "status_effect_05"
	},
	Riposte = {
		Name = "Riposting",
		Icon = "skills/status_effect_33.png",
		IconMini = "status_effect_33_mini",
		Overlay = "status_effect_33"
	},
	Rooted = {
		Name = "Trapped in Vines",
		Icon = "skills/status_effect_55.png",
		IconMini = "status_effect_55_mini",
		Overlay = "status_effect_55"
	},
	SchratPotion = {
		Name = "Flexile Ligaments",
		Icon = "skills/status_effect_146.png",
		IconMini = "status_effect_146_mini",
		Overlay = "status_effect_146"
	},
	SerpentEnsnare = {
		Name = "Entangled",
		Icon = "skills/status_effect_113.png",
		IconMini = "status_effect_113_mini",
		Overlay = "status_effect_113"
	},
	SerpentPotion = {
		Name = "Enhanced Opportunism",
		Icon = "skills/status_effect_142.png",
		IconMini = "",
		Overlay = "status_effect_142"
	},
	Shellshocked = {
		Icon = "skills/status_effect_119.png",
		IconMini = "status_effect_119_mini",
		Overlay = "status_effect_119"
	},
	Shieldwall = {
		Icon = "skills/status_effect_03.png",
		IconMini = "status_effect_03_mini",
		Overlay = "status_effect_03"
	},
	SkeletonWarriorPotion = {
		Name = "Locking Joints",
		Icon = "skills/status_effect_131.png",
		IconMini = "",
		Overlay = "status_effect_131"
	},
	Sleeping = {
		Icon = "skills/status_effect_82.png",
		IconMini = "status_effect_82_mini",
		Overlay = "status_effect_82"
	},
	Smoke = {
		Name = "Covered by Smoke",
		Icon = "skills/status_effect_117.png",
		IconMini = "status_effect_117_mini",
		Overlay = "status_effect_117"
	},
	Stealth = {
		Name = "Stealthed",
		Icon = "skills/status_effect_03.png",
		IconMini = "status_effect_03_mini",
		Overlay = "status_effect_03"
	},
	Spearwall = {
		Icon = "skills/status_effect_04.png",
		IconMini = "status_effect_04_mini",
		Overlay = "status_effect_04"
	},
	SpiderPoisonCoat = {
		Name = "Weapon Coated with Poison",
		Icon = "skills/status_effect_88.png",
		IconMini = "status_effect_88_mini",
		Overlay = ""
	},
	SpiderPoison = {
		Name = "Poisoned (spider)"
		Icon = "skills/status_effect_54.png",
		IconMini = "status_effect_54_mini",
		Overlay = ""
	},
	Staggered = {
		Icon = "skills/status_effect_65.png",
		IconMini = "status_effect_65_mini",
		Overlay = "" // why do we clear this?
	},
	Stunned = {
		Icon = "skills/status_effect_05.png",
		IconMini = "status_effect_05_mini",
		Overlay = "status_effect_05"
	},
	SwallowedWhole = {
		Name = "Devour",
		Icon = "skills/status_effect_72.png",
		IconMini = "status_effect_72_mini",
		Overlay = "status_effect_72"
	},
	Taunt = {
		Name = "Taunting", // nerfed pretty hard from vanilla?
		Icon = "ui/perks/perk_38.png",
		IconMini = "perk_38_mini",
		Overlay = ""
	},
	Taunted = {
		Icon = "ui/perks/perk_38.png",
		IconMini = "perk_38_mini",
		Overlay = "perk_38"
	},
	UnholdPotion = {
		Name = "Hyperactive Cell Growth",
		Icon = "skills/status_effect_145.png",
		IconMini = "",
		Overlay = "status_effect_145"
	},
	VoiceOfDavkul = {
		Icon = "skills/status_effect_112.png",
		IconMini = "status_effect_112_mini",
		Overlay = "status_effect_112"
	},
	Web = {
		Name = "Trapped in Web",
		Icon = "skills/status_effect_80.png",
		IconMini = "status_effect_80_mini",
		Overlay = "status_effect_80"
	},
	WebknechtPotion = {
		Name = "Mutated Circulatory System",
		Icon = "skills/status_effect_144.png",
		IconMini = "status_effect_144_mini",
		Overlay = "status_effect_144"
	},
	Whipped = {
		Icon = "skills/status_effect_121.png",
		IconMini = "status_effect_121_mini",
		Overlay = "status_effect_121"
	},
	WiedergangerPotion = {
		Name = "Subdermal Reactivity",
		Icon = "skills/status_effect_135.png",
		IconMini = "",
		Overlay = "status_effect_135"
	},
	Withered = {
		Icon = "skills/status_effect_123.png",
		IconMini = "status_effect_123_mini",
		Overlay = "status_effect_123"
	},
	LegendAlpRealmOfShadow = {
		Name = "Engulfed By Darkness",
		Icon = "skills/status_effect_81.png",
		IconMini = "status_effect_81_mini",
		Overlay = "status_effect_81"
	},
	LegendApothecaryMushrooms = {
		Name = "Purple Haze",
		Icon = "skills/status_effect_67.png",
		IconMini = "status_effect_67_mini",
		Overlay = ""
	},
	//LegendArmorTracking = {}, tbd, tracking all armor bonuses in one tooltip
	LegendBaffled = {},
	LegendBandOfBrothers = {
		Overlay = ""
	},
	LegendBasiliskDronePotion = {
		Name = "Headhunter's Focus"
		IconMini = "",
		Overlay = "status_effect_139" // NEEDS CHANGING (the entire line can be removed then when named accordingly) 
	},
	LegendBasiliskPoison = {
		Name = "Poisoned (basilisk)",
		Icon = "skills/status_effect_54.png",
		IconMini = "status_effect_54_mini",
		Overlay = ""
	},
	LegendBasiliskSentryPotion = {
		Name = "Grand Resilience"
		IconMini = "",
		Overlay = "status_effect_139" // NEEDS CHANGING (the entire line can be removed then when named accordingly) 
	},
	LegendBeerBuzz = {
		// to be remade?
		Name = "Buzzed",
		Icon = "skills/status_effect_92.png",
		IconMini = "status_effect_92_mini",
		Overlay = "status_effect_92"
	},
	LegendBerserkerRage = {
		Name = "Rage",
	},
	LegendBlooddrinker = {
		Icon = "",
		IconMini = "",
		Overlay = ""
	},
	LegendBonePlating = {},
	LegendBucklerDefense = {
		Icon = "ui/perks/perk_02.png",
		IconMini = "" //"perk_02_mini",
		Overlay = ""
	},
	LegendCheeredOn = {},
	LegendChoked = {},
	LegendCommanded = {},
	LegendCompromisedArmor = {},
	LegendConquerorPotion = {
		Name = "Thick Skin",
		Icon = "skills/status_effect_132.png",
		IconMini = "",
		Overlay = "status_effect_132"
	},
	LegendConsecrated = {},
	LegendConstrained = {
		// could use new icons, these ones are acid eating chain mail
		Icon = "skills/status_effect_78.png",
		IconMini = "status_effect_78_mini",
		Overlay = "status_effect_78"
	},
	LegendCurseOfTheMummy = {},
	LegendDemonAlpPotion = {
		Name = "The Third Eye",
		Icon = "skills/status_effect_147.png",
		IconMini = "",
		Overlay = "status_effect_147"
	},
	LegendDemonHoundAura = {
		Name = "Sluggish"
	},
	LegendDemonHoundAuraSource = {
		Icon = "",
		IconMini = "",
		Overlay = ""
	},
	LegendDemonHoundBite = {
		Name = "Höllenhund Curse"
	},
	LegendDemonHoundPotion = {
		Name = "Death Inducement",
		Icon = "skills/status_effect_137.png",
		IconMini = "",
		Overlay = "status_effect_137"
	},
	LegendDisintegrating = {
		Icon = "skills/status_effect_01.png",
		IconMini = "status_effect_01_mini",
		Overlay = "status_effect_01"
	},
	LegendBracingForImpact = {
		Overlay = ""
	},
	LegendBrothersInChains = {
		Icon = "ui/settlement_status/settlement_effect_40.png",
		IconMini = "",
		Overlay = ""
	},
	LegendCoordinatingVolleys = {},
	LegendDualWielding = {
		IconMini = "",
		Overlay = ""
	},
	LegendEnragedHyenaBite = {
		Name = "Locked in Jaws"
	},
	LegendEnragedHyenaGrip = {
		Name = "Predatory Grip",
		Icon = "skills/legend_enraged_hyena_bite_effect.png", // uses bite icons
		IconMini = "legend_enraged_hyena_bite_effect_mini",
		Overlay = "legend_enraged_hyena_bite_effect"
	},
	LegendEvasion = {
		// marked for changes, can be LegendEvading if it stays
		Name = "Evading",
		Icon = "skills/evasion.png",
		IconMini = "",
		Overlay = "evasion"
	},
	LegendFallenBetrayerPotion = {
		Name = "Serum of Resentment",
		Icon = "skills/status_effect_136.png",
		IconMini = "",
		Overlay = "status_effect_136"
	},
	LegendFlourish = {
		Icon = "ui/perks/perk_41.png",
		Overlay = ""
	},
	LegendForcefulSwings = {},
	LegendGrappled = {},
	LegendGravedigging = {
		IconMini = "", //"shovel_01_mini.png";
	},
	LegendGrazed = {
		Name = "Bleeding from Grazes"
	},
	LegendHeartwoodFocus = {},
	LegendGreenwoodSchratPotion = {
		Name = "Mutated Muscles",
		Icon = "skills/status_effect_146.png",
		IconMini = "",
		Overlay = "status_effect_146"
	}
	LegendHexeIchor = {},
	LegendHexeLeaderPotion = {
		Name = "Uplifting Touch",
		Icon = "skills/status_effect_148.png",
		IconMini = "",
		Overlay = "status_effect_148"
	},
	LegendHiddenKobold = {
		// purposefully left because kobolds are dead but the effect is cool
		Name = "Hidden",
		Icon = "skills/status_effect_08.png",
		IconMini = "status_effect_08_mini",
		Overlay = ""
	},
	LegendHoldingTheLine = {
		Overlay = ""
	},
	LegendInspired = {
		Icon = "ui/perks/perk_28.png",
		IconMini = "perk_28_mini",
		Overlay = "perk_28"
	},
	LegendInfatuated = {
		Icon = "skills/status_effect_85.png",
		IconMini = "status_effect_85_mini",
		Overlay = "status_effect_85"
	},
	LegendKnockbackPrepared = {
		Name = "Prepared to Inflict Knockback",
		Overlay = ""
	},
	LegendKnockedOver = {},
	LegendLevitating = {},
	LegendLightningReflexes = {
		Overlay = ""
	},
	LegendLiquorBurn = {
		// to be remade/removed
		Icon = "skills/status_effect_92.png",
		IconMini = "status_effect_92_mini",
		Overlay = "status_effect_92"
	},
	LegendImmobilized = {},
	LegendLurking = {
		Overlay = ""
	},
	LegendMarked = {},
	LegendMartialMarch = {},
	LegendMeadWarmth = {
		// to be remade/removed
		Icon = "skills/status_effect_92.png",
		IconMini = "status_effect_92_mini",
		Overlay = "status_effect_92"
	},
	LegendNamedAxe = {
		Icon = "",
		IconMini = "",
		Overlay = ""
	},
	LegendNamedBlock = {
		Icon = "",
		IconMini = "",
		Overlay = ""
	},
	LegendNamedFencingSword = {
		Icon = "",
		IconMini = "",
		Overlay = ""
	},
	LegendNamedFlail = {
		Icon = "",
		IconMini = "",
		Overlay = ""
	},
	LegendNamedHammerStun = {
		Icon = "",
		IconMini = "",
		Overlay = ""
	},
	LegendNamedMaceStagger = {
		Icon = "",
		IconMini = "",
		Overlay = ""
	},
	LegendNamedShamshir = {
		Icon = "",
		IconMini = "",
		Overlay = ""
	},
	LegendNamedLifesong = {
		Icon = "",
		IconMini = "",
		Overlay = ""
	},
	LegendNamedWarsong = {
		Icon = "",
		IconMini = "",
		Overlay = ""
	},
	LegendNamedWhipBleed = {
		Icon = "",
		IconMini = "",
		Overlay = ""
	},
	LegendNamedWhipFeint = {
		Icon = "",
		IconMini = "",
		Overlay = ""
	},
	LegendNecrosavantLordPotion = {
		Name = "Dustmourn Coating",
		Icon = "skills/status_effect_133.png",
		IconMini = "",
		Overlay = "status_effect_133"
	},
	LegendOrcBehemothPotion = {
		Name = "Unchained Fury",
		Icon = "skills/status_effect_129.png",
		IconMini = "status_effect_129_mini",
		Overlay = "status_effect_129"
	},
	LegendOrcElitePotion = {
		Name = "Brutal Savage",
		Icon = "skills/status_effect_130.png",
		IconMini = "",
		Overlay = "status_effect_130"
	},
	LegendParried = {},
	LegendPatientHunter = {},
	LegendPeacefulReassured = {
		Name = "Reassured",
		IconMini = "",
		Overlay = ""
	},
	LegendPerfectFocus = {},
	LegendPossessed = {
		Icon = "skills/status_effect_69.png",
		IconMini = "status_effect_69_mini",
		Overlay = "status_effect_69"
	},
	LegendPrayerOfFaith = {},
	LegendPrayerOfHope = {},
	LegendPrepareBullet = {},
	LegendPushingForward = {},
	LegendRagingHyenaPotion = {
		Name = "Predator's Agility"
		IconMini = "",
		Overlay = "status_effect_139" // NEEDS CHANGING (the entire line can be removed then when named accordingly) 
	},
	LegendRamHammer = {
		// is this used? if so, needs icons
		Icon = "ui/perks/perk_53.png",
		IconMini = "mini_smackdown_circle",
		Overlay = "active_89"
	},
	LegendRedbackPoisonCoat = {
		Name = "Weapon coated with poison",
		Overlay = ""
	},
	LegendRedbackPotion = {
		Name = "Hyper-Mutated Circulatory System",
		Icon = "skills/status_effect_144.png",
		IconMini = "",
		Overlay = "status_effect_144"
	},
	LegendRedbackSpiderPoison = {
		Name = "Poisoned (redback)",
		Icon = "skills/status_effect_54.png",
		IconMini = "status_effect_54_mini",
		Overlay = ""
	},
	LegendReturnFavor = {
		Name = "Retaliation",
		Icon = "ui/perks/perk_31.png",
		IconMini = "perk_31_mini",
		Overlay = "perk_31"
	},
	LegendRockUnholdPotion = {
		Name = "Titan's Power",
		Icon = "skills/status_effect_145.png",
		IconMini = "",
		Overlay = "status_effect_145"
	},
	LegendSafeguarded = {
		Overlay = ""
	},
	LegendSafeguarding = {
		Icon = "skills/legend_safeguarded_effect.png",
		IconMini = "legend_safeguarded_effect_mini",
		Overlay = ""
	},
	LegendSanctified = {
		Icon = "skills/legend_consecrated_effect.png",
		IconMini = "legend_consecrated_effect_mini",
		Overlay = "legend_consecrated_effect"
	},
	LegendSecondWind = {},
	LegendSkinGhoulBlood = {},
	LegendSkinGhoulPotion = {
		Name = "Malice Unguis",
		Icon = "skills/status_effect_149.png",
		IconMini = "",
		Overlay = "status_effect_149"
	},
	LegendSongOfLife = {
		IconMini = ""
	},
	LegendStollwurmPotion = {
		Name = "Thorny Dragonhide",
		Icon = "skills/status_effect_140.png",
		IconMini = "",
		Overlay = "status_effect_140"
	},
	LegendStollwurmVigor = {},
	LegendStupefied = {},
	LegendSummonedBear = {
		Name = "Summoned a Bear"
	},
	LegendSummonedFalcon = {
		Name = "Summoned a Falcon"
	},
	LegendSummonedHound = {
		Name = "Summoned a Hound"
	},
	LegendSummonedSighthound = {
		Name = "Summoned a Sighthound"
	},
	LegendSummonedWolf = {
		Name = "Summoned a Wolf"
	},
	LegendTasteThePain = {},
	LegendThrewSand = {},
	// these 3 vala chant effects have a weird system of setting and resetting icons in effects themselves, we should fix that when changing them eventually
	LegendValaChantDisharmony = {
		Name = "Disharmony",
		Icon = "ui/perks/legend_vala_chant_disharmony.png",
		IconMini = "legend_vala_chant_disharmony_effect_mini",
		Overlay = "status_effect_65"
	},
	LegendValaChantFury = {
		Name = "Fury",
		Icon = "ui/perks/legend_vala_chant_fury.png",
		IconMini = "legend_vala_chant_fury_effect_mini",
		Overlay = "perk_36",
	},
	LegendValaChantSenses = {
		Name = "Heightened Senses",
		Icon = "ui/perks/legend_vala_chant_senses.png",
		IconMini = "legend_vala_chant_senses_effect_mini",
		Overlay = "status_effect_73"
	},
	LegendValaCurrentlyChanting = {
		Name = "Currently Chanting",
		Icon = "ui/perks/legend_vala_chant_mastery.png",
		IconMini = "legend_vala_currently_chanting_effect_mini",
		Overlay = "perk_28"
	},
	LegendValaInTrance = {
		Name = "In Trance",
		Icon = "skills/status_effect_53.png",
		IconMini = "status_effect_53_mini",
		Overlay = "status_effect_53"
	},
	LegendValaSpiritualBond = {
		Name = "Spiritual Bond",
		Icon = "skills/status_effect_87.png", // uses Dazed, may need a new icon
		IconMini = "status_effect_87_mini",
		Overlay = "status_effect_87"
	},
	LegendValaThreads = {
		Name = "Threads of Fate",
		Icon = "skills/status_effect_78.png", // uses Lindwurm Acid effect, may need a new icon
		IconMini = "status_effect_78_mini",
		Overlay = "status_effect_78"
	},
	LegendValaTranceMalevolent = {
		Icon = "skills/status_effect_52.png", // uses Afraid effect, may need a new icon
		IconMini = "status_effect_52_mini",
		Overlay = "status_effect_52"
	},
	LegendVengeance = {
		Name = "Vengeance!",
		Overlay = ""
	},
	LegendViolentDecomposition = {
		Icon = "skills/status_effect_78.png", // lindwurm acid again...
		IconMini = "status_effect_78_mini",
		Overlay = ""
	},
	LegendWarChant = {},
	LegendWhiteDirewolfPotion = {
		Name = "Unflagging Energy"
		Icon = "skills/status_effect_139.png",
		IconMini = "",
		Overlay = "status_effect_139"
	},
	LegendWineTipsy = {
		// to be remade/removed
		Icon = "skills/status_effect_92.png",
		IconMini = "status_effect_92_mini",
		Overlay = "status_effect_92"
	},
	LegendZombiePoison = {
		Name = "Infected",
		Icon = "skills/status_effect_54.png",
		IconMini = "status_effect_54_mini",
		Overlay = ""
	},

	// world effects
	Afraid = {
		Icon = "skills/status_effect_52.png",
		IconMini = "status_effect_52_mini",
		Overlay = "",
		Type = "effects_world"
	},
	Drunk = {
		Icon = "skills/status_effect_61.png",
		IconMini = "",
		Overlay = "",
		Type = "effects_world"
	},
	Exhausted = {
		Icon = "skills/status_effect_53.png",
		IconMini = "status_effect_53_mini",
		Overlay = "",
		Type = "effects_world"
	},
	Hangover = {
		Icon = "skills/status_effect_62.png",
		IconMini = "",
		Overlay = "",
		Type = "effects_world"
	},
	KnowledgePotion = {
		Name = "Enhanced Learning",
		Icon = "skills/status_effect_94.png",
		IconMini = "",
		Overlay = "",
		Type = "effects_world"
	},
	Trained = {
		Script = "scripts/skills/effects_world/new_trained_effect",
		Name = "Training Experience",
		Icon = "skills/status_effect_62.png",
		IconMini = "",
		Overlay = "",
		Type = "effects_world"
	},
	LegendHeadache = {
		Icon = "skills/status_effect_62.png",
		IconMini = "",
		Overlay = "",
		Type = "effects_world"
	},
	LegendIrritable = {
		Icon = "skills/status_effect_62.png",
		IconMini = "",
		Overlay = "",
		Type = "effects_world"
	},
	LegendWellTended = {
		IconMini = "",
		Overlay = "",
		Type = "effects_world"
	},

	// special effects
	BagFatigue = {
		Script = "scripts/skills/special/bag_fatigue",
		Icon = "",
		IconMini = "",
		Overlay = "",
		Type = "special"
	},
	DoubleGrip = {
		Script = "scripts/skills/special/double_grip",
		Icon = "skills/passive_07.png",
		IconMini = "passive_07_mini",
		Overlay = "",
		Type = "special"
	},
	MoodCheck = {
		Script = "scripts/skills/special/mood_check",
		Icon = "skills/status_effect_02.png",
		IconMini = "",
		Overlay = "",
		Type = "special"
	},
	MoraleCheck = {
		Script = "scripts/skills/special/morale_check",
		Icon = "skills/status_effect_02.png",
		IconMini = "status_effect_02_mini",
		Overlay = "",
		Type = "special"
	},
	Night = {
		Name = "Nighttime",
		Icon = "skills/status_effect_35.png",
		IconMini = "status_effect_35_mini",
		Overlay = "",
		Type = "special"
	},
	NoAmmoWarning = {
		Script = "scripts/skills/special/no_ammo_warning",
		Name = "No Ammunition!",
		Icon = "skills/status_effect_63.png",
		IconMini = "status_effect_63_mini",
		Overlay = "",
		Type = "special"
	},
	OathOfFortificationWarning = {
		Script = "scripts/skills/special/oath_of_fortification_warning",
		Name = "Fortifying!",
		Icon = "skills/status_effect_159.png",
		IconMini = "status_effect_159_mini",
		Overlay = "status_effect_159",
		Type = "special"
	},
	OathOfHonorWarning = {
		Script = "scripts/skills/special/oath_of_honor_warning",
		Name = "Honorable Combat!",
		Icon = "skills/status_effect_160.png",
		IconMini = "status_effect_160_mini",
		Overlay = "",
		Type = "special"
	},
	StatsCollector = {
		Script = "scripts/skills/special/stats_collector",
		Icon = "",
		IconMini = "",
		Overlay = "",
		Type = "special"
	},
	WeaponBreakingWarning = {
		Script = "scripts/skills/special/weapon_breaking_warning",
		Name = "Weapon in poor condition!",
		Icon = "skills/status_effect_59.png",
		IconMini = "status_effect_59_mini",
		Overlay = "",
		Type = "special"
	},
	LegendRain = {
		Name = "Raining",
		Overlay = "",
		Type = "special"
	},
	// unused
	LegendRelationshipCheck = {
		Icon = "skills/status_effect_01.png",
		IconMini = "",
		Overlay = "",
		Type = "special"
	},
	LegendHorserider = {
		Icon = "",
		IconMini = "",
		Overlay = "",
		Type = "special"
	}

	// runes

	LegendRsaEndurance = {
		Type = "rune_sigils"
	},
	LegendRsaResilience = {
		Type = "rune_sigils"
	},
	LegendRsaSafety = {
		Type = "rune_sigils"
	},
	LegendRshBravery = {
		Type = "rune_sigils"
	},
	LegendRshClarity = {
		Type = "rune_sigils"
	},
	LegendRshLuck = {
		Type = "rune_sigils"
	},
	LegendRshPatience = {
		Type = "rune_sigils"
	},
	LegendRssDefense = {
		Type = "rune_sigils"
	},
	LegendRssDurability = {
		Type = "rune_sigils"
	},
	LegendRssRadiance = {
		Type = "rune_sigils"
	},
	LegendRssRadianceBlind = {
		Name = "Blinded",
		Icon = "skills/status_effect_52.png",
		IconMini = "status_effect_52_mini",
		Overlay = "status_effect_52",
		Type = "rune_sigils"
	},
	LegendRswAccuracy = {
		Type = "rune_sigils"
	},
	LegendRswBlazing = {
		Type = "rune_sigils"
	},
	LegendRswBleeding = {
		Type = "rune_sigils"
	},
	LegendRswBleedingBleed = {
		Name = "Bleeding",
		Icon = "skills/status_effect_01.png",
		IconMini = "status_effect_01_mini",
		Overlay = "status_effect_01",
		Type = "rune_sigils"
	},
	LegendRswFeeding = {
		Type = "rune_sigils"
	},
	LegendRswPoison = {
		Type = "rune_sigils"
	},
	LegendRswPoisonPoison = {
		Name = "Poisoned (rune)",
		Icon = "skills/status_effect_54.png",
		IconMini = "status_effect_54_mini",
		Overlay = "status_effect_54",
		Type = "rune_sigils"
	},
	LegendRswPower = {
		Type = "rune_sigils"
	},
	LegendRswUnbreaking = {
		Type = "rune_sigils"
	}
};

::Legends.Effects.addEffectDefObjects(clone ::Legends.Effect);
