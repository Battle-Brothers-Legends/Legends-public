::mods_hookExactClass("entity/tactical/player", function (o) {
	// HiringCost is serialized using Float 32 on 7/5/23 by Luft
	o.m.IsCommander <- false;
	o.m.LifetimeStats.Tags <- null;
	o.m.Formations <- null;
	o.m.VeteranPerks <- 4;
	o.m.CampAssignment <- "camp.rest";
	o.m.LastCampAssignment <- "camp.rest";
	o.m.ActiveCampAssignment <- null;
	o.m.CampHealing <- 0;
	o.m.LastCampTime <- 0;
	o.m.InReserves <- false;
	o.m.StarWeights <- [50, 50, 50, 50, 50, 50, 50, 50];
	// o.m.Alignment <- null,
	o.m.CompanyID <- 0;
	o.m.ProfessionPoints <- 0;
	o.m.ProfessionPointsSpent <- 0;
	o.m.ProfessionLevel <- 0;
	o.m.ProfessionExp <- 0.0;
	o.m.CombatStartHP <- 0;

	// recruitment
	o.m.Hiring <- {};
	o.m.Hiring.Traits <- {};
	o.m.Hiring.Talents <- [];
	o.m.Hiring.AttributeLimits <- {};
	o.m.Hiring.AttributeBias <- {};

	// perks plan
	o.m.PerkPlan <- {};
	o.m.ProfessionPlan <- {};

	o.getPerkPlan <- function () {
		return this.m.PerkPlan;
	};

	o.getProfessionPlan <- function () {
		return this.m.ProfessionPlan;
	};

	o.getProfessionPoints <- function () {
		return this.m.ProfessionPoints;
	};

	o.setProfessionPoints <- function (_value) {
		this.m.ProfessionPoints = _value;
	};

	o.getProfessionPointsSpent <- function () {
		return this.m.ProfessionPointsSpent;
	};

	o.getProfessionLevel <- function () {
		return this.m.ProfessionLevel;
	};

	o.getProfessionExp <- function () {
		return this.m.ProfessionExp;
	};

	// Profession experience is counted in hours of camp work, each level grants a profession point
	o.addProfessionExp <- function (_exp) {
		local levels = ::Legends.Professions.Exp.Levels;
		this.m.ProfessionExp += _exp;

		while (this.m.ProfessionLevel < levels.len() && this.m.ProfessionExp >= levels[this.m.ProfessionLevel]) {
			this.m.ProfessionExp -= levels[this.m.ProfessionLevel];
			++this.m.ProfessionLevel;
			++this.m.ProfessionPoints;

			if (this.m.ProfessionLevel == ::Legends.Professions.Exp.ScholarPointLevel && ::Legends.Professions.has(this, ::Legends.Profession.LegendScholar)) {
				++this.m.ProfessionPoints;
			}
		}
	};

	o.getTryoutCost = function () {
		local cost = ::Math.max(10, ::Math.min(this.m.HiringCost - 25, 25 + this.m.HiringCost * ::Const.Tryouts.CostMult) * ::World.Assets.m.TryoutPriceMult);
		if (::World.Assets.m.ProfessionEffect.LegendSilverTongued > 0) {
			cost /= ::World.Assets.m.ProfessionEffect.LegendSilverTongued;
		}
		return ::Math.ceil(cost);
	};

	o.getDailyCost = function () {
		if (!("State" in ::World)) {
			return 0;
		}
		local worldMult = ::World.State != null ? ::World.Assets.getDailyWageMult() : 1.0;
		local wageMult = (this.m.CurrentProperties.DailyWageMult * worldMult);
		return ::Math.max(0, this.m.CurrentProperties.DailyWage * wageMult);
	};

	o.getDailyFood = function () {
		local food = ::Math.maxf(0.0, this.m.CurrentProperties.DailyFood);
		if (this.isInReserves() && !this.m.Skills.hasPerk(::Legends.Perk.LegendPeaceful)) {
			food *= 2;
		}
		if (::World.Assets.m.ProfessionEffect.LegendRationing > 0) {
			food /= ::World.Assets.m.ProfessionEffect.LegendRationing;
		}
		if (::World.Retinue.hasFollower(::Legends.Camp.Upgrades[::Legends.Camp.CampBuildings.Kitchen])) {
			food *= 0.8;
		}
		return ::Math.maxf(0.0, food);
	};

	//for zombies
	o.getDailyMedicine <- function () {
		return ::Math.maxf(0.0, this.m.CurrentProperties.DailyMedicine);
	};

	o.getCombatStartHP <- function () {
		return this.m.CombatStartHP;
	};

	o.isLeveled <- function () {
		return (this.m.PerkPoints != 0 || this.m.ProfessionPoints != 0 || this.m.LevelUps != 0) && !this.m.IsGuest;
	};

	o.setCommander <- function (_f) {
		this.m.IsCommander = _f;
	};

	o.setVeteranPerks <- function (_f) {
		this.m.VeteranPerks = _f;
	};

	o.getVeteranPerks <- function () {
		return this.m.VeteranPerks;
	};

	o.isCommander <- function () {
		return this.m.IsCommander;
	};

	o.getCampAssignment <- function () {
		return this.m.ActiveCampAssignment == null ? this.m.CampAssignment : this.m.ActiveCampAssignment;
	};

	o.setCampAssignment <- function (_id) {
		this.m.CampAssignment = _id;
		this.m.ActiveCampAssignment = null;
	};

	o.getPrimaryCampAssignment <- function () {
		return this.m.CampAssignment;
	};

	o.getSecondaryCampAssignment <- function () {
		return this.getFlags().has("CampSecondaryAssignment") ? this.getFlags().get("CampSecondaryAssignment") : null;
	};

	o.setSecondaryCampAssignment <- function (_id) {
		if (_id == null) {
			this.getFlags().remove("CampSecondaryAssignment");
		} else {
			this.getFlags().set("CampSecondaryAssignment", _id);
		}
	};

	// Set by the camp when it moves characters between their Primary and Secondary tasks
	o.setActiveCampAssignment <- function (_id) {
		this.m.ActiveCampAssignment = _id == this.m.CampAssignment ? null : _id;
	};

	o.getLastCampAssignment <- function () {
		return this.m.LastCampAssignment;
	};

	o.setLastCampAssignment <- function (_id) {
		this.m.LastCampAssignment = _id;
	};

	local improveMood = o.improveMood;
	o.improveMood = function (_a = 1.0, _reason = "") {
		improveMood(_a * (1 + ::World.Assets.m.ProfessionEffect.LegendAmusingOurselvesToDeath), _reason);
	};

	o.getHiringTraits = function () {
		local ret = [];

		foreach (s in this.m.Skills.m.Skills) {
			if (s.getType() == ::Const.SkillType.Trait && !s.isHidden()) {
				if (!(s.getID() in this.m.Hiring.Traits)) {
					// trait was granted after setStartValuesEx, e.g. by a scenario in onGenerateBro
					this.m.Hiring.Traits[s.getID()] <- ::Math.rand(1, 100);
				}
				local def = s.getID() in ::Legends.Traits.LookupMap ? ::Legends.Traits.LookupMap[s.getID()] : null; // null for a trait another mod never registered
				ret.push({
					id = s.getID(),
					icon = s.getIconColored(),
					exact = this.m.IsTryoutDone || (def != null && "VisibleOnRecruitment" in def && def.VisibleOnRecruitment) || (::World.Assets.m.ProfessionEffect.LegendSpotTheTells * 100) >= this.m.Hiring.Traits[s.getID()]
				});
			}
		}

		return ret;
	};

	o.getHiringTalents <- function () {
		local ret = [];

		local starsRevealed = 0;
		local talents = this.getTalents();
		local attributes = ["Hitpoints", "Bravery", "Stamina", "Initiative", "MeleeSkill", "RangedSkill", "MeleeDefense", "RangedDefense"];
		local allowedStars = this.m.IsTryoutDone ? 9 : ::Math.max(0, ::World.Assets.m.ProfessionEffect.LegendEyeForTalent); // can add stars visible by default here instead of 0

		foreach (attrIndex in this.m.Hiring.Talents) {
			local stars = talents[attrIndex];
			if (stars > 0 && starsRevealed < allowedStars) {
				local visibleStars = ::Math.min(stars, allowedStars - starsRevealed);
				starsRevealed += visibleStars;
				ret.push({
					talent = attributes[attrIndex],
					value = visibleStars,
					exact = visibleStars == stars
				});
			}
		}

		return ret;
	};

	o.getHiringAttributes <- function () {
		local ret = {};

		foreach (key, _ in ::Legends.Backgrounds.BaseAttr.Default) {
			local val = this.getBaseProperties()[key];
			if (this.m.IsTryoutDone || ::World.Assets.m.ProfessionEffect.LegendSizeThemUp >= 1.0) {
				ret[key] <- {
					value = val,
					min = val,
					max = val,
					exact = true
				};
			} else {
				// recruits that did not go through setStartValuesEx, or come from an older save, can lack these
				local hasLimits = key in this.m.Hiring.AttributeLimits;
				local minBound = hasLimits ? this.m.Hiring.AttributeLimits[key][0] : val;
				local maxBound = hasLimits ? this.m.Hiring.AttributeLimits[key][1] : val;
				local bias = key in this.m.Hiring.AttributeBias ? this.m.Hiring.AttributeBias[key] : 0.5;
				local targetSize = ::Math.round((maxBound - minBound) * (1.0 - ::World.Assets.m.ProfessionEffect.LegendSizeThemUp));
				local lowestPossibleMin = ::Math.max(minBound, val - targetSize);
				local highestPossibleMin = ::Math.min(val, maxBound - targetSize);
				local displayMin = ::Math.round(lowestPossibleMin + ((highestPossibleMin - lowestPossibleMin) * bias));
				local displayMax = displayMin + targetSize;
				if (::World.Assets.m.ProfessionEffect.LegendSizeThemUp == 0 && !::Legends.Mod.ModSettings.getSetting("ShowPotentialOnRecruits").getValue() && !this.m.IsTryoutDone) {
					displayMin = " ? ";
					displayMax = "? ";
				}
				ret[key] <- {
					value = val,
					min = displayMin,
					max = displayMax,
					exact = (displayMin == displayMax)
				};
			}
		}

		return ret;
	};

	o.getTooltip = function (_targetedWithSkill = null) {
		if (!this.isPlacedOnMap() || !this.isAlive() || this.isDying()) {
			return [];
		}

		local turnsToGo = ::Tactical.TurnSequenceBar.getTurnsUntilActive(this.getID());
		local tooltip = [
			{
				id = 1,
				type = "title",
				text = this.getName(),
				icon = "ui/tooltips/height_" + this.getTile().Level + ".png"
			}
		];

		if (_targetedWithSkill != null && this.isKindOf(_targetedWithSkill, "skill")) {
			local tile = this.getTile();

			if (tile.IsVisibleForEntity && _targetedWithSkill.isUsableOn(this.getTile())) {
				tooltip.push({
					id = 3,
					type = "headerText",
					icon = "ui/icons/hitchance.png",
					text = "[color=%positive%]" + _targetedWithSkill.getHitchance(this) + "%[/color] chance to hit",
					children = _targetedWithSkill.getHitFactors(tile)
				});
			}
		}

		tooltip.extend([
			{
				id = 2,
				type = "text",
				icon = "ui/icons/initiative.png",
				text = ::Tactical.TurnSequenceBar.getActiveEntity() == this ? "Acting right now!" : this.m.IsTurnDone || turnsToGo == null ? "Turn done" : "Acts in " + turnsToGo + (turnsToGo > 1 ? " turns" : " turn")
			},
			{
				id = 3,
				type = "progressbar",
				icon = "ui/icons/armor_head.png",
				value = this.getArmor(::Const.BodyPart.Head),
				valueMax = this.getArmorMax(::Const.BodyPart.Head),
				text = "" + this.getArmor(::Const.BodyPart.Head) + " / " + this.getArmorMax(::Const.BodyPart.Head) + "",
				style = "armor-head-slim"
			},
			{
				id = 4,
				type = "progressbar",
				icon = "ui/icons/armor_body.png",
				value = this.getArmor(::Const.BodyPart.Body),
				valueMax = this.getArmorMax(::Const.BodyPart.Body),
				text = "" + this.getArmor(::Const.BodyPart.Body) + " / " + this.getArmorMax(::Const.BodyPart.Body) + "",
				style = "armor-body-slim"
			},
			{
				id = 5,
				type = "progressbar",
				icon = "ui/icons/health.png",
				value = this.getHitpoints(),
				valueMax = this.getHitpointsMax(),
				text = "" + this.getHitpoints() + " / " + this.getHitpointsMax() + "",
				style = "hitpoints-slim"
			},
			{
				id = 6,
				type = "progressbar",
				icon = "ui/icons/morale.png",
				value = this.getMoraleState(),
				valueMax = ::Const.MoraleState.COUNT - 1,
				text = ::Const.MoraleStateName[this.getMoraleState()],
				style = "morale-slim"
			},
			{
				id = 7,
				type = "progressbar",
				icon = "ui/icons/fatigue.png",
				value = this.getFatigue(),
				valueMax = this.getFatigueMax(),
				text = "" + this.getFatigue() + " / " + this.getFatigueMax() + "",
				style = "fatigue-slim"
			}
		]);
		local statusEffects = this.getSkills().query(::Const.SkillType.StatusEffect | ::Const.SkillType.TemporaryInjury, false, true);

		foreach (i, statusEffect in statusEffects) {
			tooltip.push({
				id = 100 + i,
				type = "text",
				icon = statusEffect.getIcon(),
				text = statusEffect.getName()
			});
		}

		return ::Legends.JimmysTooltips.modTacticalTooltip(tooltip, _targetedWithSkill, this);
	};

	o.getRosterTooltip = function () {
		local tooltip = [
			{
				id = 1,
				type = "title",
				text = this.getName()
			}
		];
		local time = this.getDaysWithCompany();
		local text;

		if (!this.isGuest()) {
			if (::Legends.Mod.ModSettings.getSetting("ShowCharacterBackgroundType").getValue()) {
				tooltip.push({
					id = 2,
					type = "description",
					text = this.m.Background.getBackgroundTypes() + "\n\n"
				});
			}

			if (this.m.Background != null && this.m.Background.getID() == ::Legends.Backgrounds.getID(::Legends.Background.Companion)) {
				text = "With the company from the very beginning.";
			} else if (time > 1) {
				text = "With the company for " + time + " days.";
			} else {
				text = "Has just joined the company.";
			}

			if (this.m.LifetimeStats.Battles != 0) {
				if (this.m.LifetimeStats.Battles == 1) {
					text = text + (" Took part in " + this.m.LifetimeStats.Battles + " battle");
				} else {
					text = text + (" Took part in " + this.m.LifetimeStats.Battles + " battles");
				}

				if (this.m.LifetimeStats.Kills == 1) {
					text = text + (" and has " + this.m.LifetimeStats.Kills + " kill.");
				} else if (this.m.LifetimeStats.Kills > 1) {
					text = text + (" and has " + this.m.LifetimeStats.Kills + " kills.");
				} else {
					text = text + ".";
				}

				if (this.m.LifetimeStats.MostPowerfulVanquished != "") {
					local vanquishedText = "{" + (" The most powerful opponent %they% vanquished was " + this.m.LifetimeStats.MostPowerfulVanquished + ".") + "}";
					local vars = [];
					::Const.LegendMod.extendVarsWithPronouns(vars, this);
					vanquishedText = this.buildTextFromTemplate(vanquishedText, vars);
					text = text + vanquishedText;
				}
			}

			tooltip.push({
				id = 2,
				type = "description",
				text = text
			});
			tooltip.push({
				id = 5,
				type = "text",
				icon = "ui/icons/xp_received.png",
				text = "Level " + this.m.Level
			});

			if (this.getDailyCost() != 0) {
				tooltip.push({
					id = 3,
					type = "text",
					icon = "ui/icons/asset_daily_money.png",
					text = "Paid [img]gfx/ui/tooltips/money.png[/img]" + this.getDailyCost() + " daily"
				});
			}

			tooltip.push({
				id = 4,
				type = "text",
				icon = ::Const.MoodStateIcon[this.getMoodState()],
				text = ::Const.MoodStateName[this.getMoodState()]
			});

			if (!this.isInReserves()) {
				tooltip.push({
					id = 6,
					type = "hint",
					icon = "ui/icons/stat_screen_dmg_dealt.png",
					text = "In the fighting line"
				});
			} else {
				tooltip.push({
					id = 6,
					type = "hint",
					icon = "ui/icons/camp.png",
					text = "In reserve"
				});
			}

			tooltip.extend(this.getBackground().getBackgroundDescriptionTooltip(false));
		}

		local injuries = this.getSkills().query(::Const.SkillType.Injury | ::Const.SkillType.SemiInjury);

		foreach (injury in injuries) {
			if (injury.isType(::Const.SkillType.TemporaryInjury)) {
				local ht = injury.getHealingTime();

				if (ht.Min != ht.Max) {
					tooltip.push({
						id = 90,
						type = "text",
						icon = injury.getIcon(),
						text = injury.getName() + " (" + ht.Min + "-" + ht.Max + " days)"
					});
				} else if (ht.Min > 1) {
					tooltip.push({
						id = 90,
						type = "text",
						icon = injury.getIcon(),
						text = injury.getName() + " (" + ht.Min + " days)"
					});
				} else {
					tooltip.push({
						id = 90,
						type = "text",
						icon = injury.getIcon(),
						text = injury.getName() + " (" + ht.Min + " day)"
					});
				}
			} else {
				tooltip.push({
					id = 90,
					type = "text",
					icon = injury.getIcon(),
					text = injury.getName()
				});
			}
		}

		if (this.getHitpoints() < this.getHitpointsMax()) {
			local ht = ::Math.ceil((this.getHitpointsMax() - this.getHitpoints()) / (::Const.World.Assets.HitpointsPerHour * (("State" in ::World) && ::World.State != null ? ::World.Assets.m.HitpointsPerHourMult : 1.0)) / 24.0);

			if (ht > 1) {
				tooltip.push({
					id = 133,
					type = "text",
					icon = "ui/icons/days_wounded.png",
					text = "Light Wounds (" + ht + " days)"
				});
			} else {
				tooltip.push({
					id = 133,
					type = "text",
					icon = "ui/icons/days_wounded.png",
					text = "Light Wounds (" + ht + " day)"
				});
			}
		}

		return tooltip;
	};

	o.isInReserves <- function () {
		return this.m.InReserves;
	};

	o.setInReserves <- function (_v) {
		this.m.InReserves = _v;
	};

	o.isStabled <- function () {
		if (this.getBackground() == null) {
			return false;
		}

		return this.getBackground().isBackgroundType(::Const.BackgroundType.Stabled);
	};

	local create = o.create;
	o.create = function () {
		create();
		this.m.Formations = this.new("scripts/entity/tactical/formations_container");
		this.m.LifetimeStats.Tags = this.new("scripts/tools/tag_collection");
	};

	local onInit = o.onInit;
	o.onInit = function () {
		onInit();
		//::Legends.Effects.grant(this, ::Legends.Effect.LegendArmorTracking);
		::Legends.Actives.grant(this, ::Legends.Active.LegendGrapple);
		::Legends.Actives.grant(this, ::Legends.Active.LegendKick);
	};

	local onHired = o.onHired;
	o.onHired = function () {
		// this.m.CompanyID = ::World.State.addNewID(this);

		onHired();

		// a recruit can already know professions, they only count once the recruit is in the company
		::Legends.Professions.recalculateAllProfessions();

		if (!this.isStabled() && this.getSkills().hasTrait(::Legends.Trait.LegendIntensiveTraining) && this.getLevel() > 1) {
			local inTraining = ::Legends.Traits.get(this, ::Legends.Trait.LegendIntensiveTraining);
			local addSkills = ::Math.rand(0, this.getLevel() + 2);
			addSkills = ::Math.min(addSkills, inTraining.getMaxSkillsCanBeAdded() - 1);
			inTraining.addRandomSkills(this, addSkills);
		}

		::World.Assets.getOrigin().onHiredByScenario(this);

		if (::World.State.getBrothersInFrontline() > ::World.Assets.getBrothersMaxInCombat()) {
			this.setInReserves(true);
		}

		if (::World.State.getPlayer() != null) {
			::World.State.getPlayer().calculateModifiers();
		}
	};

	local isReallyKilled = o.isReallyKilled;
	o.isReallyKilled = function (_fatalityType) {
		if (this.getBackground() == null) {
			return true;
		}

		local shouldNotGet = [], original = [];
		original.extend(::Const.Injury.Permanent); // save the original

		foreach (index, injury in ::Const.Injury.Permanent) {
			if (::Const.Injury.PermaInjuryToProsthetic.rawin(injury.ID) && this.getSkills().hasSkill(::Const.Injury.PermaInjuryToProsthetic[injury.ID])) {
				shouldNotGet.push(index);
			}
		}

		for (local i = shouldNotGet.len() - 1; i >= 0; --i) {
			::Const.Injury.Permanent.remove(i);
		}

		if (!this.getSkills().hasSkill("injury.legend_burned_injury")) {
			foreach (burn in ::Const.Injury.Burning) {
				if (this.getSkills().hasSkill(burn.ID)) {
					::Const.Injury.Permanent.push({
						ID = "injury.legend_burned_injury",
						Script = "injury_permanent/legend_burned_injury",
						Threshold = 0.5,
					});
					break;
				}
			}
		}
		if ("Assets" in ::World && ::World.Assets != null) {
			this.getCurrentProperties().SurviveWithInjuryChanceMult *= (1 + ::World.Assets.m.ProfessionEffect.LegendFieldSurgery);
			::World.Assets.m.IsSurvivalGuaranteed = (::World.Assets.m.ProfessionEffect.LegendButcherBarber > 0); // using this so there's no need to hook the entire thing and the flag is only used for this anyway so no need to revert to original value after

			if (::World.Assets.m.ProfessionEffect.LegendButcherBarber > 0 && ::Math.rand(1, 100) <= ::World.Assets.m.ProfessionEffect.LegendButcherBarber) {
				::Const.Injury.Permanent = ::Const.Injury.PermanentLesser;
			}
		}
		// call the original
		local result = isReallyKilled(_fatalityType);
		// return this array back to normal
		::Const.Injury.Permanent = original;

		if (this.getCurrentProperties().SurvivesAsUndead // i'm back as undead baby
		 && !this.isStabled() // isn't donkey
		 && !this.getFlags().has("undead") // isn't undead already
		 && !::Tactical.State.isScenarioMode() // not real run
		 && !::Tactical.State.isAutoRetreat() // left behind
		 && !this.isGuest() // not player
		)
		{
			this.getFlags().add("undead");
			this.getFlags().add("zombie_minion");
			this.getFlags().add("PlayerZombie");
			this.improveMood(1.0, "Reborn to live again");
			this.setMoraleState(::Const.MoraleState.Ignore);

			::Legends.Traits.grant(this, ::Legends.Trait.LegendRottingFlesh);
			::Legends.Perks.grant(this, ::Legends.Perk.LegendZombieBite, function (perk) {
				if (!this.getBackground().addPerk(::Legends.Perk.LegendZombieBite, 0, false)) {
					this.getBackground().m.PerkTreeMap[perk.getID()].IsRefundable = false;
				}
			}.bindenv(this));

			local has9L = this.getSkills().hasPerk(::Legends.Perk.NineLives);
			::Legends.Perks.grant(this, ::Legends.Perk.NineLives, function (perk) {
				if (has9L && perk.getID() in this.getBackground().m.PerkTreeMap && this.getBackground().m.PerkTreeMap[perk.getID()].IsRefundable) {
					this.m.PerkPoints += 1;
					this.m.PerkPointsSpent -= 1;
				}

				if (!this.getBackground().addPerk(::Legends.Perk.NineLives, 0, false)) {
					this.getBackground().m.PerkTreeMap[perk.getID()].IsRefundable = false;
				}
			}.bindenv(this));

			if (result) {
				this.m.IsDying = false;
				::updateAchievement("ScarsForLife", 1, 1);
				::Tactical.getSurvivorRoster().add(this);
			}

			return false;
		}

		return result;
	};

	o.finalizeFallen <- function (_fallen) {
		_fallen.level <- this.getLevel();
		_fallen.traits <- this.getDeadTraits();
		_fallen.perks <- this.getDeadPerks();
		_fallen.professions <- this.getDeadProfessions();
		_fallen.perminjuries <- this.getDeadPermanentInjury();
		_fallen.talents <- this.getTalents();
		_fallen.stats <- [
			this.getBaseProperties().Hitpoints,
			this.getBaseProperties().Bravery,
			this.getBaseProperties().Stamina,
			this.getBaseProperties().Initiative,
			this.getBaseProperties().MeleeSkill,
			this.getBaseProperties().RangedSkill,
			this.getBaseProperties().MeleeDefense,
			this.getBaseProperties().RangedDefense
		];
		return _fallen;
	};

	local onDeath = o.onDeath;
	o.onDeath = function (_killer, _skill, _tile, _fatalityType) {
		if (::Tactical.State.isScenarioMode()) {
			return onDeath(_killer, _skill, _tile, _fatalityType);
		}
		local bro = this;

		if (this.getItems() != null && this.getItems().getItemAtSlot(::Const.ItemSlot.Mainhand) != null && this.getItems().getItemAtSlot(::Const.ItemSlot.Mainhand).getID() == "weapon.player_banner") {
			foreach (ally in ::Tactical.Entities.getInstancesOfFaction(this.getFaction()).filter(@(_, _ally) (_ally.getID() != bro.getID() && _ally.isPlacedOnMap()))) {
				ally.getSkills().update(); // clear banner buff overlay on banner bearer's death
				ally.setDirty(true);
			}
		}

		local appearance = this.getItems().getAppearance();
		appearance.HelmetCorpse = "";
		onDeath(_killer, _skill, _tile, _fatalityType);
	};

	local getObituaryInfo = o.getObituaryInfo;
	o.getObituaryInfo = function (_skill, _killer, _fatalityType) {
		return this.finalizeFallen(getObituaryInfo(_skill, _killer, _fatalityType));
	};

	local onActorKilled = o.onActorKilled;
	o.onActorKilled = function (_actor, _tile, _skill) {
		onActorKilled(_actor, _tile, _skill);
		local brothers = ::Tactical.Entities.getInstancesOfFaction(::Const.Faction.Player);
		local groupXPPerBro = _actor.getXPValue() * (1.0 - ::Const.XP.XPForKillerPct) / brothers.len();

		foreach (bro in ::World.getPlayerRoster().getAll().filter(@(_, _bro) (_bro.isInReserves() && _bro.getSkills().hasPerk(::Legends.Perk.LegendPacifist)))) {
			bro.addXP(::Math.max(1, ::Math.floor(groupXPPerBro)));
		}

		if (::Tactical.State.isScenarioMode()) {
			return;
		}

		if (("State" in ::World) && ::World.State != null && ::World.Assets.m.ProfessionEffect.LegendWhipThemIntoShape > 0.0 && this.getLevel() >= 12) {
			foreach (bro in brothers.filter(@(_, _bro) (!_bro.getCurrentProperties().IsAllyXPBlocked && _bro.getLevel() < 12))) {
				bro.addXP(::Math.max(1, ::Math.floor(::World.Assets.m.ProfessionEffect.LegendWhipThemIntoShape * groupXPPerBro)));
			}
		}
	};

	o.checkMorale = function (_change, _difficulty, _type = ::Const.MoraleCheckType.Default, _showIconBeforeMoraleIcon = "", _noNewLine = false) {
		if (_change > 0 && this.m.MoraleState == ::Const.MoraleState.Steady && this.m.Skills.hasTrait(::Legends.Trait.Insecure)) {
			return false;
		}

		if (_change > 0 && this.m.MoraleState == ::Const.MoraleState.Steady && ("State" in ::World) && ::World.State != null && ::World.Assets.getOrigin().getID() == "scenario.anatomists") {
			return false;
		}

		if (_change < 0 && this.m.MoraleState == ::Const.MoraleState.Breaking && this.m.Skills.hasEffect(::Legends.Effect.AncientPriestPotion)) {
			return false;
		}

		if (_change < 0 && this.m.MoraleState == ::Const.MoraleState.Breaking && this.m.Skills.hasTrait(::Legends.Trait.OathOfValor)) {
			return false;
		}

		if (_change > 0 && this.m.Skills.hasTrait(::Legends.Trait.Optimist)) {
			_difficulty = _difficulty + 5;
		} else if (_change < 0 && this.m.Skills.hasTrait(::Legends.Trait.Pessimist)) {
			_difficulty = _difficulty - 5;
		} else if (this.m.Skills.hasTrait(::Legends.Trait.Irrational)) {
			_difficulty = _difficulty + (::Math.rand(0, 1) == 0 ? 10 : -10);
		}
		// else if (this.m.Skills.hasTrait(::Legends.Trait.Mad))
		// {
		// 	_difficulty = _difficulty + (::Math.rand(0, 1) == 0 ? 15 : -15);
		// }
		if (_change < 0 && _type == ::Const.MoraleCheckType.MentalAttack && this.m.Skills.hasTrait(::Legends.Trait.Superstitious)) {
			_difficulty = _difficulty - 10;
		}

		return this.actor.checkMorale(_change, _difficulty, _type, _showIconBeforeMoraleIcon, _noNewLine);
	};

	// overwriting entire function
	o.addXP = function (_xp, _scale = true) {
		local isScenarioMode = !(("State" in ::World) && ::World.State != null);

		if (this.m.Level >= ::Const.LevelXP.len() || this.isGuest() || !isScenarioMode && ::World.Assets.getOrigin().getID() == "scenario.manhunters" && this.m.Level >= 7 && ::Legends.Backgrounds.has(this, ::Legends.Background.Slave)) {
			return;
		}
		_xp = ::Legends.Player.calculateExperienceOnKill(this, _xp, _scale);

		if (this.m.XP + _xp >= ::Const.LevelXP[::Const.LevelXP.len() - 1]) {
			this.m.CombatStats.XPGained += ::Const.LevelXP[::Const.LevelXP.len() - 1] - this.m.XP;
			this.m.XP = ::Const.LevelXP[::Const.LevelXP.len() - 1];
			return;
		} else if (!isScenarioMode && ::World.Assets.getOrigin().getID() == "scenario.manhunters" && this.m.XP + _xp >= ::Const.LevelXP[6] && ::Legends.Backgrounds.has(this, ::Legends.Background.Slave)) {
			this.m.CombatStats.XPGained += ::Const.LevelXP[6] - this.m.XP;
			this.m.XP = ::Const.LevelXP[6];
			return;
		}

		this.m.XP += ::Math.floor(_xp);
		this.m.CombatStats.XPGained += ::Math.floor(_xp);
	};

	o.unlockPerk = function (_id) {
		if (this.hasPerk(_id)) {
			return true;
		}

		local perk = this.getBackground().getPerk(_id);

		if (perk == null) {
			return false;
		}

		if (this.m.PerkPoints > 0) {
			--this.m.PerkPoints;
		}

		++this.m.PerkPointsSpent;
		local p = this.new(perk.Script);
		this.m.Skills.add(p);
		p.onUnlocked();
		this.m.Skills.update();

		if (this.m.Level >= 12 && _id == ::Legends.Perks.getID(::Legends.Perk.Student)) {
			++this.m.PerkPoints;
		}

		if (("State" in ::World) && ::World.State != null && ::World.Assets.getOrigin() != null) {
			::World.Assets.getOrigin().onUnlockPerk(this, _id);
		}

		if (_id in this.getPerkPlan()) {
			delete this.getPerkPlan()[_id];
		}
		//++this.m.PerkPoints //// DEBUG, UNCOMMENT FOR UNLIMITED UNLOCKS

		return true;
	};

	o.unlockProfession <- function (_id) {
		if (this.hasProfession(_id)) {
			return true;
		}

		local profession = this.getBackground().getProfession(_id);

		if (profession == null) {
			return false;
		}

		if (::Legends.Professions.Branches.isLocked(this, ::Legends.Professions.Branches.getDef(_id))) {
			return false;
		}

		if (this.m.ProfessionPoints > 0) {
			--this.m.ProfessionPoints;
		}

		++this.m.ProfessionPointsSpent;
		local p = this.new(profession.Script);
		this.m.Skills.add(p);
		p.onUnlocked();
		this.m.Skills.update();

		if (_id in this.getProfessionPlan()) {
			delete this.getProfessionPlan()[_id];
		}

		return true;
	};

	o.resetProfessions <- function () {
		local known = this.getBackground().getProfessionBranches().Known;
		local refunded = 0;
		local keepScholar = this.m.ProfessionLevel >= ::Legends.Professions.Exp.ScholarPointLevel;

		foreach (skill in this.getSkills().query(::Const.SkillType.Profession, true)) {
			local profession = ::Legends.Professions.Branches.getDef(skill.getID());
			if (profession == null || known.find(profession) != null) {
				continue;
			}

			if (keepScholar && skill.getID() == ::Legends.Professions.getID(::Legends.Profession.LegendScholar) || this.getFlags().get("Legends_" + skill.getID() + "_notRefundable") /*(::MSU.isIn("isRefundable", skill, true) && !skill.isRefundable) tbd serialize this on skill*/) {
				continue;
			}

			this.getSkills().removeByID(skill.getID());
			++refunded;
		}

		this.m.ProfessionPoints += refunded;
		this.m.ProfessionPointsSpent = ::Math.max(0, this.m.ProfessionPointsSpent - refunded);
		this.getSkills().update();
		::Legends.Professions.Branches.prunePlan(this);
	};

	o.updateLevel = function () {
		while (this.m.Level < ::Const.LevelXP.len() && this.m.XP >= ::Const.LevelXP[this.m.Level]) {
			++this.m.Level;
			++this.m.LevelUps;

			if (this.m.Level <= ::Const.XP.MaxLevelWithPerkpoints) {
				++this.m.PerkPoints;
			} else if (this.getVeteranPerks() > 0) {
				if ((this.m.Level - ::Const.XP.MaxLevelWithPerkpoints) % this.getVeteranPerks() == 0) {
					++this.m.PerkPoints;
				}
			}

			if (this.m.Level == 12 && this.m.Skills.hasPerk(::Legends.Perk.Student)) {
				++this.m.PerkPoints;
			}

			if (("State" in ::World) && ::World.State != null && ::World.Assets.getOrigin() != null) {
				::World.Assets.getOrigin().onUpdateLevel(this);
			}

			if (this.m.Level == 12) {
				this.updateAchievement("OldAndWise", 1, 1);
			}

			if (this.m.Level == 12 && this.m.Skills.hasTrait(::Legends.Trait.Player)) {
				this.updateAchievement("TooStubbornToDie", 1, 1);
			}
		}
	};

	o.isPerkUnlockable = function (_id) {
		if (this.m.PerkPoints == 0 || this.hasPerk(_id)) {
			return false;
		}

		local perk = this.getBackground().getPerk(_id);
		if (perk == null) {
			return false;
		}

		if (this.m.PerkPointsSpent >= perk.Unlocks) {
			return true;
		}

		return false;
	};

	o.isProfessionUnlockable <- function (_id) {
		if (this.m.ProfessionPoints == 0 || this.hasProfession(_id)) {
			return false;
		}

		local profession = this.getBackground().getProfession(_id);
		if (profession == null) {
			return false;
		}

		if (::Legends.Professions.Branches.isLocked(this, ::Legends.Professions.Branches.getDef(_id))) {
			return false;
		}

		if (this.m.ProfessionPointsSpent >= profession.Unlocks) {
			return true;
		}

		return false;
	};

	o.hasProfession <- function (_id) {
		return this.m.Skills.hasSkill(_id);
	};

	o.isPerkTierUnlocked = function (_category, _tier) {
		local numPerks = 0;

		for (local j = 0; j < this.m.PerksUnlocked[_category].len(); j = ++j) {
			numPerks = numPerks + this.m.PerksUnlocked[_category][j];
		}

		if (numPerks < ::Const.Perks.UnlockRequirementsPerTier[_tier]) {
			return false;
		}

		return true;
	};

	o.isProfessionTierUnlocked <- function (_category, _tier) {
		return true;
	};

	o.assignRandomMeleeEquipment = function () {

		this.m.Items.equip(::Legends.Items.pickArmor([
			[1, ::Legends.Armor.Standard.padded_surcoat],
			[1, ::Legends.Armor.Standard.mail_shirt],
			[1, ::Legends.Armor.Standard.coat_of_plates],
			[1, ::Legends.Armor.Standard.gambeson],
			[1, ::Legends.Armor.Standard.leather_tunic],
			[1, ::Legends.Armor.Standard.lamellar_harness],
			[1, ::Legends.Armor.Standard.sackcloth],
			[1, ::Legends.Armor.Standard.heavy_lamellar_armor],
			[1, ::Legends.Armor.Standard.basic_mail_shirt],
			[1, ::Legends.Armor.Standard.scale_armor],
			[1, ::Legends.Armor.Standard.coat_of_scales],
			[1, ::Legends.Armor.Standard.linen_tunic],
			[1, ::Legends.Armor.Standard.tattered_sackcloth],
			[1, ::Legends.Armor.Standard.heraldic_mail],
			[1, ::Legends.Armor.Named.black_leather_armor],
			[1, ::Legends.Armor.Named.golden_scale_armor],
			[1, ::Legends.Armor.Named.blue_studded_mail_armor],
			[1, ::Legends.Armor.Named.brown_coat_of_plates_armor],
			[1, ::Legends.Armor.Named.green_coat_of_plates_armor],
			[1, ::Legends.Armor.Standard.reinforced_mail_hauberk],
			[1, ::Legends.Armor.Standard.mail_hauberk],
			[1, ::Legends.Armor.Standard.leather_lamellar],
		]));

		local item = ::Legends.Items.pickHelmet([
			[6, ::Legends.Helmet.None],
			[1, ::Legends.Helmet.Standard.hood],
			[1, ::Legends.Helmet.Standard.mail_coif],
			[1, ::Legends.Helmet.Standard.closed_mail_coif],
			[1, ::Legends.Helmet.Standard.reinforced_mail_coif],
			[1, ::Legends.Helmet.Standard.kettle_hat],
			[1, ::Legends.Helmet.Standard.nasal_helmet],
			[1, ::Legends.Helmet.Standard.padded_nasal_helmet],
			[1, ::Legends.Helmet.Standard.nasal_helmet_with_mail],
			[1, ::Legends.Helmet.Standard.full_helm],
			[1, ::Legends.Helmet.Standard.flat_top_helmet],
			[1, ::Legends.Helmet.Standard.padded_flat_top_helmet],
			[1, ::Legends.Helmet.Standard.flat_top_with_mail],
			[1, ::Legends.Helmet.Standard.kettle_hat_with_mail],
			[1, ::Legends.Helmet.Standard.kettle_hat_with_closed_mail],
			[1, ::Legends.Helmet.Standard.closed_flat_top_with_neckguard],
			[1, ::Legends.Helmet.Standard.closed_flat_top_helmet],
			[1, ::Legends.Helmet.Standard.closed_flat_top_with_mail],
			[1, ::Legends.Helmet.Standard.witchhunter_hat],
			[1, ::Legends.Helmet.Named.golden_feathers_helmet],
			[1, ::Legends.Helmet.Named.heraldic_mail_helmet],
			[1, ::Legends.Helmet.Named.nasal_feather_helmet],
			[1, ::Legends.Helmet.Named.norse_helmet],
			[1, ::Legends.Helmet.Named.sallet_green_helmet],
			[1, ::Legends.Helmet.Named.wolf_helmet]
		]);

		if (item != null) {
			this.m.Items.equip(item);
		}

		local r = ::Math.rand(1, 17);

		if (r == 1) {
			this.m.Items.equip(this.new("scripts/items/weapons/noble_sword"));
			this.m.Items.equip(this.new("scripts/items/shields/heater_shield"));
		} else if (r == 2) {
			this.m.Items.equip(this.new("scripts/items/weapons/shortsword"));
		} else if (r == 3) {
			this.m.Items.equip(this.new("scripts/items/weapons/legend_zweihander"));
		} else if (r == 4) {
			this.m.Items.equip(this.new("scripts/items/weapons/bludgeon"));
		} else if (r == 5) {
			this.m.Items.equip(this.new("scripts/items/weapons/winged_mace"));
			this.m.Items.equip(this.new("scripts/items/shields/kite_shield"));
		} else if (r == 6) {
			this.m.Items.equip(this.new("scripts/items/weapons/winged_mace"));
		} else if (r == 7) {
			this.m.Items.equip(this.new("scripts/items/weapons/boar_spear"));
			this.m.Items.equip(this.new("scripts/items/shields/wooden_shield"));
		} else if (r == 8) {
			this.m.Items.equip(this.new("scripts/items/weapons/hand_axe"));
			this.m.Items.equip(this.new("scripts/items/shields/wooden_shield"));
		} else if (r == 9) {
			this.m.Items.equip(this.new("scripts/items/weapons/fighting_axe"));
		} else if (r == 10) {
			this.m.Items.equip(this.new("scripts/items/weapons/dagger"));
		} else if (r == 11) {
			this.m.Items.equip(this.new("scripts/items/weapons/billhook"));
		} else if (r == 12) {
			this.m.Items.equip(this.new("scripts/items/shields/heater_shield"));
			this.m.Items.equip(this.new("scripts/items/weapons/warhammer"));
		} else if (r == 13) {
			this.m.Items.equip(this.new("scripts/items/weapons/military_cleaver"));
		} else if (r == 14) {
			this.m.Items.equip(this.new("scripts/items/weapons/flail"));
		} else if (r == 15) {
			this.m.Items.equip(this.new("scripts/items/weapons/pike"));
		} else if (r == 16) {
			this.m.Items.equip(this.new("scripts/items/weapons/two_handed_hammer"));
		} else if (r == 17) {
			this.m.Items.equip(this.new("scripts/items/weapons/warbrand"));
		}
	};

	o.assignRandomRangedEquipment = function () {
		this.m.Items.equip(::Legends.Items.pickArmor([
			[1, ::Legends.Armor.Standard.padded_surcoat],
			[1, ::Legends.Armor.Standard.mail_shirt],
			[1, ::Legends.Armor.Standard.padded_leather],
			[1, ::Legends.Armor.Standard.gambeson],
			[1, ::Legends.Armor.Standard.leather_tunic],
			[1, ::Legends.Armor.Standard.sackcloth],
			[1, ::Legends.Armor.Standard.linen_tunic],
			[1, ::Legends.Armor.Standard.tattered_sackcloth],
			[1, ::Legends.Armor.Standard.ragged_surcoat],
			[1, ::Legends.Armor.Standard.thick_tunic],
		]));

		local item = ::Legends.Items.pickHelmet([
			[2, ::Legends.Helmet.None],
			[1, ::Legends.Helmet.Standard.hood],
			[1, ::Legends.Helmet.Standard.aketon_cap],
			[1, ::Legends.Helmet.Standard.full_aketon_cap],
			[1, ::Legends.Helmet.Standard.open_leather_cap],
			[1, ::Legends.Helmet.Standard.full_leather_cap]
		]);

		if (item != null) {
			this.m.Items.equip(item);
		}

		local r = ::Math.rand(1, 6);

		if (r == 1) {
			this.m.Items.equip(this.new("scripts/items/weapons/hunting_bow"));
			this.m.Items.equip(this.new("scripts/items/ammo/quiver_of_arrows"));
		} else if (r == 2) {
			this.m.Items.equip(this.new("scripts/items/weapons/short_bow"));
			this.m.Items.equip(this.new("scripts/items/ammo/quiver_of_arrows"));
		} else if (r == 3) {
			this.m.Items.equip(this.new("scripts/items/weapons/crossbow"));
			this.m.Items.equip(this.new("scripts/items/ammo/quiver_of_bolts"));
		} else if (r == 4) {
			this.m.Items.equip(this.new("scripts/items/weapons/light_crossbow"));
			this.m.Items.equip(this.new("scripts/items/ammo/quiver_of_bolts"));
		} else if (r == 5) {
			this.m.Items.equip(this.new("scripts/items/weapons/legend_sturdy_sling"));
		} else if (r == 6) {
			this.m.Items.equip(this.new("scripts/items/weapons/staff_sling"));
		}
	};

	o.assignRandomThrowingEquipment = function () {
		this.m.Items.equip(::Legends.Items.pickArmor([
			[1, ::Legends.Armor.Standard.padded_surcoat],
			[1, ::Legends.Armor.Standard.mail_shirt],
			[1, ::Legends.Armor.Standard.padded_leather],
			[1, ::Legends.Armor.Standard.gambeson],
			[1, ::Legends.Armor.Standard.leather_tunic],
			[1, ::Legends.Armor.Standard.sackcloth],
			[1, ::Legends.Armor.Standard.linen_tunic],
			[1, ::Legends.Armor.Standard.tattered_sackcloth],
		]));

		local item = ::Legends.Items.pickHelmet([
			[1, ::Legends.Helmet.None],
			[1, ::Legends.Helmet.Standard.hood],
			[1, ::Legends.Helmet.Standard.aketon_cap],
			[1, ::Legends.Helmet.Standard.full_aketon_cap]
		]);

		if (item != null) {
			this.m.Items.equip(item);
		}

		local r = ::Math.rand(1, 2);

		if (r == 1) {
			this.m.Items.equip(this.new("scripts/items/weapons/throwing_axe"));
		} else if (r == 2) {
			this.m.Items.equip(this.new("scripts/items/weapons/javelin"));
		}
	};

	o.setScenarioValues = function () {
		local b = this.m.BaseProperties;
		b.ActionPoints = 9;
		b.Hitpoints = 60;
		b.Bravery = ::Math.rand(45, 55);
		b.Stamina = 120;
		b.MeleeSkill = 65;
		b.RangedSkill = 65;
		b.MeleeDefense = 10;
		b.RangedDefense = 10;
		b.Initiative = 115;
		this.setName(::Const.Tactical.Common.getRandomPlayerName());
		local background = this.new("scripts/skills/backgrounds/" + ::Const.CharacterBackgrounds[::Math.rand(0, ::Const.CharacterBackgrounds.len() - 1)]);
		background.addBackgroundType(::Const.BackgroundType.Scenario);
		this.m.Skills.add(background);
		background.setGender(-1);
		background.buildDescription();
		background.setAppearance();
		local c = this.m.CurrentProperties;
		this.m.ActionPoints = c.ActionPoints;
		this.m.Hitpoints = c.Hitpoints;
		this.m.Talents.resize(::Const.Attributes.COUNT, 0);
		this.fillAttributeLevelUpValues(::Const.XP.MaxLevelWithPerkpoints - 1);
	};

	// Removes the trait by ID and rolls another one in its place, never one of _excluded
	// We use this for Beast Hunters and Peasant Militia (Fear of Beasts/Nobles)
	o.replaceTrait <- function (_def, _excluded = []) {
		if (!this.getSkills().hasTrait(_def)) {
			return;
		}

		::Legends.Traits.remove(this, _def);
		local excluded = [::Legends.Traits.getID(_def)];
		excluded.extend(_excluded.map(@(_d) ::Legends.Traits.getID(_d)));
		local replacement;
		do {
			local traits = [this.getBackground()];
			traits.extend(this.getSkills().m.Skills.filter(@(_, _s) !_s.isGarbage() && ::isKindOf(_s, "character_trait")));
			local count = traits.len();
			this.pickTraits(traits, 1);
			replacement = traits.len() > count ? traits.top() : null;
		} while (replacement != null && excluded.find(replacement.getID()) != null);

		if (replacement != null) {
			this.getSkills().add(replacement);
		}
	};

	o.pickTraits <- function (_backgrounds, _maxTraits) {
		if (_maxTraits <= 0) {
			return;
		}

		local available_traits = [];
		foreach (trait in ::Const.CharacterTraits) {
			local available = 1;
			foreach (bg in _backgrounds) {
				if (bg.getID() == trait[0] || bg.isExcluded(trait[0])) {
					available = 0;
					break;
				}
			}
			if (available == 1) {
				available_traits.push(trait);
			}
		}
		local picked_traits = [];
		while (_maxTraits > 0 && available_traits.len() > 0) {
			local pick = ::Math.rand(0, available_traits.len() - 1);
			local picked = available_traits[pick];
			available_traits.remove(pick);
			local accept = 1;
			if (picked_traits.len() > 0) {
				foreach (trait in picked_traits) {
					if (trait.getID() == picked[0] || trait.isExcluded(picked[0])) {
						accept = 0;
						break;
					}
				}
			}
			if (accept == 1) {
				picked_traits.push(this.new(picked[1]));
				_maxTraits -= 1;
			}
		}
		_backgrounds.extend(picked_traits);
	};

	o.setStartValuesEx = function (_backgrounds, _addTraits = true, _gender = -1, _addEquipment = true) {
		if (this.isSomethingToSee() && ::World.getTime().Days >= 7) {
			_backgrounds = ::Const.CharacterPiracyBackgrounds;
		}

		local r = _backgrounds[::Math.rand(0, _backgrounds.len() - 1)];
		local background = typeof r == "integer" ? ::Legends.Backgrounds.new(r) : this.new("scripts/skills/backgrounds/" + r);

		background.setGender(_gender);

		this.m.Skills.add(background);

		/*Skill onAdded sets these values
		this.m.Background = background;
		this.m.Ethnicity = this.m.Background.getEthnicity();
		background.buildAttributes();
		*/
		background.buildDescription();

		if (_gender != -1) {
			this.setGender(_gender);
		} else {
			this.setGender(background.isBackgroundType(::Const.BackgroundType.Female) ? 1 : 0);
		}

		local attributes = background.buildPerkTree();
		local maxTraits = 0;

		if (this.getFlags().has("PlayerZombie")) {
			this.m.StarWeights = background.buildAttributes(::Legends.Backgrounds.Tag.Zombie, attributes);
		} else if (::MSU.isKindOf(this, "legend_player_legion")) {
			this.m.StarWeights = background.buildAttributes(::Legends.Backgrounds.Tag.Skeleton, attributes);
		} else {
			this.m.StarWeights = background.buildAttributes(null, attributes);
		}

		background.buildProfessionTree();
		::Legends.Professions.Branches.setupBro(this);
		background.buildDescription();

		::Legends.Traits.grant(this, ::Legends.Trait.LegendIntensiveTraining);

		if (_addTraits) {
			local maxTraits = 2;
			local traits = [
				background
			];

			if (background.m.IsGuaranteed.len() > 0) {
				maxTraits = maxTraits - background.m.IsGuaranteed.len();
				foreach (trait in background.m.IsGuaranteed) {
					traits.push(trait);
				}
			}

			this.pickTraits(traits, maxTraits);

			for (local i = 1; i < traits.len(); i = ++i) {
				this.m.Skills.add(traits[i]);

				if (traits[i].getContainer() != null) {
					traits[i].addTitle();
				}
			}
		}

		if (_addEquipment) {
			background.addEquipment();
		}

		if (this.getFlags().has("PlayerZombie")) {
			background.setAppearance("zombie");
		} else if (::MSU.isKindOf(this, "legend_player_legion")) {
			background.setAppearance("skeleton");
		} else {
			background.setAppearance();
		}

		background.buildDescription(true);
		this.m.Skills.update();
		local p = this.m.CurrentProperties;
		this.m.Hitpoints = p.Hitpoints;

		if (_addTraits) {
			this.fillTalentValues(3);
			this.fillAttributeLevelUpValues(::Const.XP.MaxLevelWithPerkpoints - 1);
		}

		this.m.Hiring.Talents = (function () {
			local c = [];
			for (local i = 0; i < ::Const.Attributes.COUNT; i++) {
				c.push(i);
			};
			return c;
		})();
		for (local i = ::Const.Attributes.COUNT - 1; i > 0; i--) {
			local j = ::Math.rand(0, i);
			local temp = this.m.Hiring.Talents[i];
			this.m.Hiring.Talents[i] = this.m.Hiring.Talents[j];
			this.m.Hiring.Talents[j] = temp;
		}

		foreach (s in this.m.Skills.m.Skills) {
			if (s.getType() == ::Const.SkillType.Trait && !s.isHidden()) {
				this.m.Hiring.Traits[s.getID()] <- ::Math.rand(1, 100);
			}
		}

		foreach (key, _ in ::Legends.Backgrounds.BaseAttr.Default) {
			this.m.Hiring.AttributeBias[key] <- ::Math.rand(0, 100) / 100.0;
		}
	};

	o.getAlignment <- function () {
		return this.m.Alignment;
	};

	// o.getCompanyID <- function()
	// {
	//	 return this.m.CompanyID;
	// }

	// o.setCompanyID <- function( _num )
	// {
	// 	this.m.CompanyID = _num;
	// }

	o.fillTalentValues = function (_num, _force = false) {
		this.m.Talents.resize(::Const.Attributes.COUNT, 0);

		if (this.getBackground() != null && this.getBackground().isBackgroundType(::Const.BackgroundType.Untalented) && !_force) {
			return;
		}

		local attributes = [];
		local weights = [];
		local totalWeight = 0;

		for (local i = 0; i < this.m.StarWeights.len(); i = ++i) {
			if (this.m.Talents[i] != 0) {
				continue;
			}

			if (this.getBackground() != null && this.getBackground().getExcludedTalents().find(i) != null) {
				continue;
			}

			if (this.getFlags().has("PlayerZombie") && (i == ::Const.Attributes.Bravery || i == ::Const.Attributes.Fatigue || i == ::Const.Attributes.Initiative)) {
				continue;
			} else if (::MSU.isKindOf(this, "legend_player_legion") && (i == ::Const.Attributes.Bravery || i == ::Const.Attributes.Fatigue || i == ::Const.Attributes.Hitpoints)) {
				continue;
			}
			attributes.push(i);
			weights.push(this.m.StarWeights[i]);
			totalWeight += this.m.StarWeights[i];
		}

		for (local done = 0; done < _num; done = ++done) {
			local weight = ::Math.rand(1, totalWeight);
			local totalhere = 0;

			for (local i = 0; i < attributes.len(); i = ++i) {
				if (weight > totalhere && weight <= totalhere + weights[i]) {
					local r = ::Math.rand(1, 100);
					local j = attributes[i];

					if (r <= 60) {
						this.m.Talents[j] = 1;
					} else if (r <= 90) {
						this.m.Talents[j] = 2;
					} else {
						this.m.Talents[j] = 3;
					}

					attributes.remove(i);
					totalWeight = totalWeight - weights[i];
					weights.remove(i);
					break;
				} else {
					totalhere = totalhere + weights[i];
				}
			}
		}
	};

	o.getAttributeLevelUpValues = function () {
		local b = this.getBaseProperties();

		if (this.m.Attributes.len() == 0) {
			this.m.Attributes.resize(::Const.Attributes.COUNT);
			for (local i = 0; i != ::Const.Attributes.COUNT; i = ++i) {
				this.m.Attributes[i] = [];
			}
		}

		for (local i = 0; i != ::Const.Attributes.COUNT; i = ++i) {
			if (this.m.Attributes[i].len() == 0) {
				this.m.Attributes[i].push(1);
			}
		}

		local ret = {
			hitpoints = b.Hitpoints,
			hitpointsMax = 150,
			hitpointsIncrease = this.m.Attributes[::Const.Attributes.Hitpoints][0],
			bravery = b.Bravery,
			braveryMax = 150,
			braveryIncrease = this.m.Attributes[::Const.Attributes.Bravery][0],
			fatigue = b.Stamina,
			fatigueMax = 150,
			fatigueIncrease = this.m.Attributes[::Const.Attributes.Fatigue][0],
			initiative = b.Initiative,
			initiativeMax = 200,
			initiativeIncrease = this.m.Attributes[::Const.Attributes.Initiative][0],
			meleeSkill = b.MeleeSkill,
			meleeSkillMax = 120,
			meleeSkillIncrease = this.m.Attributes[::Const.Attributes.MeleeSkill][0],
			rangeSkill = b.RangedSkill,
			rangeSkillMax = 120,
			rangeSkillIncrease = this.m.Attributes[::Const.Attributes.RangedSkill][0],
			meleeDefense = b.MeleeDefense,
			meleeDefenseMax = 100,
			meleeDefenseIncrease = this.m.Attributes[::Const.Attributes.MeleeDefense][0],
			rangeDefense = b.RangedDefense,
			rangeDefenseMax = 100,
			rangeDefenseIncrease = this.m.Attributes[::Const.Attributes.RangedDefense][0]
		};
		return ret;
	};

	o.setAttributeLevelUpValues = function (_v) {
		local b = this.getBaseProperties();
		b.Hitpoints += _v.hitpointsIncrease;
		this.m.Hitpoints += _v.hitpointsIncrease;
		b.Stamina += _v.maxFatigueIncrease;
		b.Bravery += _v.braveryIncrease;
		b.MeleeSkill += _v.meleeSkillIncrease;
		b.RangedSkill += _v.rangeSkillIncrease;
		b.MeleeDefense += _v.meleeDefenseIncrease;
		b.RangedDefense += _v.rangeDefenseIncrease;
		b.Initiative += _v.initiativeIncrease;
		this.m.LevelUps = ::Math.max(0, this.m.LevelUps - 1);

		for (local i = 0; i != ::Const.Attributes.COUNT; i = ++i) {
			this.m.Attributes[i].remove(0);
		}

		this.getSkills().update();
		this.setDirty(true);

		if (b.MeleeSkill >= 90) {
			this.updateAchievement("Swordmaster", 1, 1);
		}

		if (b.RangedSkill >= 90) {
			this.updateAchievement("Deadeye", 1, 1);
		}
	};

	o.copyFormation <- function (_from, _to) {
		this.m.Formations.copy(_from, _to);
	};

	o.saveFormation <- function () {
		this.m.Formations.savePosition(this.m.PlaceInFormation);
		this.m.Formations.saveItems(this.getItems());
	};

	o.setFormation <- function (_i, _stash) {
		if (_i == this.m.Formations.getCurrentIndex()) {
			return [
				[],
				[]
			];
		}

		this.m.Formations.setFormation(_i);
		this.setPlaceInFormation(this.m.Formations.getPosition());
		local items = this.m.Formations.getItems();
		local eTransfer = [];
		local bTransfer = [];

		foreach (itemId in items) {
			local item = _stash.remove(itemId);

			if (item == null) {
				this.logInfo("setFormation::Items; could not find item for " + itemId);
				continue;
			}
			eTransfer.push(item);

			//this.m.Items.equip(item);
		}

		local bags = this.m.Formations.getBags();

		foreach (itemId in bags) {
			local item = _stash.remove(itemId);

			if (item == null) {
				this.logInfo("setFormation::Bags; could not find item for " + itemId);
				continue;
			}

			bTransfer.push(item);
		}
		return [eTransfer, bTransfer];
	};

	local onCombatStart = o.onCombatStart;
	o.onCombatStart = function () {
		onCombatStart();
		this.m.CombatStartHP = this.getHitpoints();
	};

	o.onCombatFinished <- function () {
		this.actor.resetRenderEffects();
		this.m.IsAlive = true;
		this.m.IsDying = false;
		this.m.IsAbleToDie = true;
		this.m.Hitpoints = ::Math.max(1, this.m.Hitpoints);
		this.m.MaxEnemiesThisTurn = 1;

		if (this.m.MoraleState != ::Const.MoraleState.Ignore) {
			this.setMoraleState(::Const.MoraleState.Steady);
		}

		this.resetBloodied(false);
		this.getSprite("dirt").Visible = false;
		this.getFlags().set("Devoured", false);
		this.getFlags().set("Charmed", false);
		this.getFlags().set("Sleeping", false);
		this.getFlags().set("Nightmare", false);
		this.m.Fatigue = 0;
		this.m.ActionPoints = 0;
		this.m.Items.onCombatFinished();
		this.m.Skills.onCombatFinished();

		if (this.m.IsAlive) {
			this.updateLevel();
			this.updateInjuryVisuals(false);
			this.onAppearanceChanged(this.m.Items.getAppearance(), true);
		}
	};

	o.getStashModifier <- function () {
		local broStash = this.getCurrentProperties().Modifiers.Stash;
		local item = this.getItems().getItemAtSlot(::Const.ItemSlot.Accessory);

		if (item != null) {
			broStash += item.getStashModifier();
		}

		local background = this.getBackground();
		if (background.getID() == ::Legends.Backgrounds.getID(::Legends.Background.LegendDonkey)) {
			broStash += background.getModifier();
		}

		return broStash;
	};

	o.getAmmoModifier <- function () {
		return this.getCurrentProperties().Modifiers.Ammo;
	};

	o.getArmorPartsModifier <- function () {
		return this.getCurrentProperties().Modifiers.ArmorParts;
	};

	// Means repair efficiency
	o.getToolEfficiencyModifier <- function () {
		return this.getCurrentProperties().Modifiers.ToolConsumption * 100;
	}

	o.getMedsModifier <- function () {
		return this.getCurrentProperties().Modifiers.Meds;
	};

	o.getHaggleModifier <- function () {
		local mod = this.getCurrentProperties().Modifiers.Haggle;

		local skill = ::Legends.Traits.get(this, ::Legends.Trait.LegendSeductive);
		if (skill != null) {
			mod += skill.getModifier();
		}
		return mod;
	};

	o.getCampHealing <- function () {
		return this.m.CampHealing;
	};

	o.setCampHealing <- function (_v) {
		this.m.CampHealing = _v;
	};

	o.getLastCampTime <- function () {
		return this.m.LastCampTime;
	};

	o.setLastCampTime <- function (_t) {
		this.m.LastCampTime = _t;
	};

	o.getDeadTraits <- @() this.getSkills().query(::Const.SkillType.Trait, false, true).filter(@(_, _skill) (!_skill.isType(::Const.SkillType.Special))).map(@(_skill) {
		id = ::IO.scriptFilenameByHash(_skill.ClassNameHash),
		icon = _skill.getIcon()
	});

	o.getDeadPerks <- @() this.getSkills().query(::Const.SkillType.Perk, true, true).map(@(_skill) {
		id = ::IO.scriptFilenameByHash(_skill.ClassNameHash),
		icon = _skill.getIcon()
	});

	o.getDeadProfessions <- @() this.getSkills().query(::Const.SkillType.Profession, true, true).map(@(_skill) {
		id = ::IO.scriptFilenameByHash(_skill.ClassNameHash),
		icon = _skill.getIcon()
	});

	o.getDeadPermanentInjury <- @() this.getSkills().query(::Const.SkillType.PermanentInjury, true, true).map(@(_skill) {
		id = ::IO.scriptFilenameByHash(_skill.ClassNameHash),
		icon = _skill.getIcon()
	});

	o.playSound <- function (_type, _volume, _pitch = 1.0) {
		if (this.m.Sound[_type].len() == 0) {
			return;
		}

		local volume = 1.0;

		if (this.getBackground() != null && this.getBackground().isBackgroundType(::Const.BackgroundType.Female)) {
			if (this.m.VoiceSet > ::Const.WomanSounds.len() - 1) {
				this.m.VoiceSet = ::Math.rand(0, ::Const.WomanSounds.len() - 1);
			}
			volume *= ::Const.WomanSounds[this.m.VoiceSet].Volume;
		} else {
			volume *= ::Const.HumanSounds[this.m.VoiceSet].Volume;
		}

		::Sound.play(this.m.Sound[_type][::Math.rand(0, this.m.Sound[_type].len() - 1)], volume, this.getPos(), _pitch);
	};

	o.getToggleAccessoryTooltip <- function (_slot, _layer) {
		return [
			{
				id = 1,
				type = "title",
				text = "Accessory Layer"
			},
			{
				id = 2,
				type = "description",
				text = "Click to toggle the visibility of the accessory layer."
			}
		];
	};

	o.getRemoveLayerTooltip <- function (_slot, _layer) {
		local armor = this.getItems().getItemAtSlot(_slot);
		local title = "";

		switch (_layer) {
			case 0:
				title = _slot == ::Const.ItemSlot.Body ? "Chain Mail Layer" : "Helmet Layer";
				break;

			case 1:
				title = _slot == ::Const.ItemSlot.Body ? "Plate Layer" : "Top Layer";
				break;

			case 2:
				title = _slot == ::Const.ItemSlot.Body ? "Tabard Layer" : "Vanity Layer";
				break;

			case 3:
				title = _slot == ::Const.ItemSlot.Body ? "Cloak Layer" : "Aesthetic Vanity Layer";
				break;

			case 4:
				title = _slot == ::Const.ItemSlot.Body ? "Upgrade Attachment Layer" : "Rune Layer";
				break;

			case 5:
				title = "Rune Layer";
				break;
		}

		local tt = [
			{
				id = 1,
				type = "title",
				text = title
			}
		];

		if (armor == null) {
			tt.push({
				id = 2,
				type = "description",
				text = _slot == ::Const.ItemSlot.Body ? "A base piece of armor, such as a tunic or surcoat, needs to be worn in order to attach a layer" : "A base piece of helmet, such as a hood or scarf, needs to be worn in order to attach a layer"
			});
			return tt;
		}

		if (armor.upgradeIsBlocked(_layer)) {
			tt.push({
				id = 2,
				type = "description",
				text = _slot == ::Const.ItemSlot.Body ? "The layer can not be attached to this piece of armor." : "The layer can not be attached to this helmet"
			});
			return tt;
		}

		local upgrade = armor.getUpgrade(_layer);

		if (upgrade == null) {
			tt.push({
				id = 2,
				type = "description",
				text = "This layer is vacant. Right-click or drag a layer piece from the stash to attach it to this armor"
			});
			return tt;
		}
		tt.extend(upgrade.getTooltip());
		if (!::Tactical.isActive()) {
			tt.push({
				id = 1,
				type = "hint",
				icon = "ui/icons/mouse_left_button_shift.png",
				text = (!upgrade.isVisible() ? "Show" : "Hide") + " layer"
			});
			tt.push({
				id = 2,
				type = "hint",
				icon = "ui/icons/mouse_left_button.png",
				text = "Unequip layer"
			});
		}

		foreach (t in tt) {
			if (t.id != 65) {
				continue;
			}

			t.text = "Click this button to remove the attached layer and return it to the stash.";
			break;
		}

		return tt;
	};

	local onSerialize = o.onSerialize;
	o.onSerialize = function (_out) {
		onSerialize(_out);
		_out.writeF32(this.m.HiringCost);
		this.m.LifetimeStats.Tags.onSerialize(_out);
		this.m.Formations.onSerialize(_out);
		_out.writeU8(this.m.VeteranPerks);
		_out.writeBool(this.m.IsCommander);
		_out.writeString(this.m.CampAssignment);
		_out.writeF32(this.m.LastCampTime);
		_out.writeBool(this.m.InReserves);
		_out.writeU8(this.m.CompanyID);
		_out.writeU8(this.m.ProfessionPoints);
		_out.writeU8(this.m.ProfessionPointsSpent);
		_out.writeU8(this.m.ProfessionLevel);
		_out.writeF32(this.m.ProfessionExp);

		_out.writeU16(this.getPerkPlan().len());
		foreach (perkID, state in this.getPerkPlan()) {
			_out.writeString(perkID);
			_out.writeU8(state);
		}

		_out.writeU16(this.getProfessionPlan().len());
		foreach (professionID, state in this.getProfessionPlan()) {
			_out.writeString(professionID);
			_out.writeU8(state);
		}

		_out.writeU8(this.m.Hiring.Traits.len());
		foreach (traitID, state in this.m.Hiring.Traits) {
			_out.writeString(traitID);
			_out.writeI32(state);
		}

		_out.writeU8(this.m.Hiring.Talents.len());
		foreach (order in this.m.Hiring.Talents) {
			_out.writeU8(order);
		}

		_out.writeU8(this.m.Hiring.AttributeLimits.len());
		foreach (attributeID, limit in this.m.Hiring.AttributeLimits) {
			_out.writeString(attributeID);
			_out.writeI16(limit[0]); // min
			_out.writeI16(limit[1]); // max
		}

		foreach (attributeID, _ in this.m.Hiring.AttributeLimits) {
			_out.writeString(attributeID);
			_out.writeF32(attributeID in this.m.Hiring.AttributeBias ? this.m.Hiring.AttributeBias[attributeID] : 0.5);
		}
	};

	// copied entirely because adjustHiringCostBasedOnEquipment is commented out
	local onDeserialize = o.onDeserialize;
	o.onDeserialize = function (_in) {
		onDeserialize(_in);
		if (this.m.Background != null && this.m.Background.isBackgroundType(::Const.BackgroundType.Female)) {
			this.m.Gender = 1;
			this.m.VoiceSet = ::Math.rand(0, ::Const.WomanSounds.len() - 1);
		}
		this.m.HiringCost = _in.readF32();
		this.m.LifetimeStats.Tags.onDeserialize(_in);
		this.m.Formations.onDeserialize(_in);
		this.m.VeteranPerks = ::Math.min(_in.readU8(), 4);
		this.m.IsCommander = _in.readBool();
		this.m.CampAssignment = _in.readString();
		this.m.LastCampTime = _in.readF32();
		this.m.InReserves = _in.readBool();
		this.m.CompanyID = _in.readU8();
		this.m.ProfessionPoints = _in.readU8();
		this.m.ProfessionPointsSpent = _in.readU8();
		this.m.ProfessionLevel = _in.readU8();
		this.m.ProfessionExp = _in.readF32();

		local planSize = _in.readU16();
		for (local i = 0; i < planSize; i++) {
			local perkID = _in.readString();
			this.getPerkPlan()[perkID] <- _in.readU8();
		}

		local profPlanSize = _in.readU16();
		for (local i = 0; i < profPlanSize; i++) {
			local profID = _in.readString();
			this.getProfessionPlan()[profID] <- _in.readU8();
		}

		local traitsLen = _in.readU8();
		for (local i = 0; i < traitsLen; i++) {
			this.m.Hiring.Traits[_in.readString()] <- _in.readI32();
		}

		local talentsLen = _in.readU8();
		for (local i = 0; i < talentsLen; i++) {
			this.m.Hiring.Talents.push(_in.readU8());
		}

		local attributesLen = _in.readU8();
		for (local i = 0; i < attributesLen; i++) {
			this.m.Hiring.AttributeLimits[_in.readString()] <- [_in.readI16(), _in.readI16()];
		}

		for (local i = 0; i < attributesLen; i++) {
			this.m.Hiring.AttributeBias[_in.readString()] <- _in.readF32();
		}
	};
});
