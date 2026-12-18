::mods_hookBaseClass("skills/skill", function (o) {
	while (!("m" in o && "ID" in o.m)) o = o[o.SuperName];

	o.m.Sound <- [];
	o.m.AdditionalTooltip <- [];
	o.m.MinRangeForPerTile <- 2; // to fix HitChanceAdditionalWithEachTile in cases where the min range is higher than 2
	o.m.IsExecutingOffhand <- false;
	o.m.BlockBypass <- 0.0; // you add it forward - ie 25% is means block on target is 75%
	o.m.IsShowingBlockedTiles <- true;

	// For onAnySkillUsed of an attack skill: adds _bonus to the HitChanceBonus of this skill and returns its own hit chance bonus,
	// which is the one it was created with plus _bonus, to add to MeleeSkill or RangedSkill of the properties.
	// Never add HitChanceBonus as a whole to them, as perks and effects add their bonuses to it too after applying them on their own
	o.addHitChanceBonus <- function (_bonus = 0) {
		this.m.HitChanceBonus += _bonus;
		return (this.m.IsBaseValuesSaved ? this.getBaseValue("HitChanceBonus") : 0) + _bonus;
	}

	o.getTooltip = function () {
		local tooltip = [
			{
				id = 1,
				type = "title",
				text = this.getName()
			},
			{
				id = 2,
				type = "description",
				text = this.getDescription()
			}
		];
		if ("TurnsLeft" in this.m) {
			tooltip.extend([
				{
					id = 3,
					type = "text",
					icon = "ui/icons/turns_left.png",
					text = "Duration: %_turnsLeft% turns",
					param = [["_turnsLeft", this.m.TurnsLeft]]
				}
			]);
		}
		return tooltip;
	}

	o.getDescription = function () {
		return this.resolveDescription(this.m.Description);
	}

	o.resolveDescription <- function (_description) {
		local vars = [];
		local container = this.getContainer();
		if (container != null && (typeof container == "instance" && !container.isNull()) && container.getActor() != null) {
			local actor = container.getActor();
			vars.extend([
				[
					"name",
					actor.getNameOnly()
				],
				[
					"fullname",
					actor.getName()
				],
				[
					"title",
					actor.getTitle()
				]
			]);
			::Const.LegendMod.extendVarsWithPronouns(vars, actor);
		}
		return this.buildTextFromTemplate(_description, vars);
	}

	local getActionPointCost = o.getActionPointCost;
	o.getActionPointCost = function () {
		if (this.m.ActionPointCost == 0) {
			return 0;
		}
		return ::Math.floor(getActionPointCost());
	}

	local getDefaultUtilityTooltip = o.getDefaultUtilityTooltip;
	o.getDefaultUtilityTooltip = function () {
		local ret = getDefaultUtilityTooltip();
		if (!this.m.IsAttack && this.m.IsTargetingActor) {
			ret.push({
				id = 4,
				type = "text",
				icon = "ui/icons/special.png",
				text = "Is not considered an attack"
			});
		}
		if (this.m.MaxRange > 1) {
			ret.push({
				id = 7,
				type = "text",
				icon = "ui/icons/vision.png",
				text = "Has a range of [color=%positive%]%_range%[/color] tiles",
				param = [["_range", this.m.MaxRange]]
			});
		}
		if (this.m.MaxLevelDifference > 0) {
			ret.push({
				id = 4,
				type = "text",
				icon = "ui/icons/vision.png",
				text = "Has [color=%positive%]%_levelDifference%[/color] max terrain level difference",
				param = [["_levelDifference", this.m.MaxLevelDifference]]
			});
		}
		return ret;
	}

	o.getDefaultTooltip = function () {
		local p = this.factoringOffhand(this.m.Container.buildPropertiesForUse(this, null));
		local ret = [
			{
				id = 1,
				type = "title",
				text = this.getName()
			},
			{
				id = 2,
				type = "description",
				text = this.getDescription()
			},
			{
				id = 3,
				type = "text",
				text = this.getCostString()
			}
		];
		local damage_regular_min = ::Math.floor(p.DamageRegularMin * p.DamageRegularMult * p.DamageTotalMult * (this.m.IsRanged ? p.RangedDamageMult : p.MeleeDamageMult) * p.DamageTooltipMinMult);
		local damage_regular_max = ::Math.floor(p.DamageRegularMax * p.DamageRegularMult * p.DamageTotalMult * (this.m.IsRanged ? p.RangedDamageMult : p.MeleeDamageMult) * p.DamageTooltipMaxMult);
		local damage_direct_min = ::Math.floor(damage_regular_min * ::Math.minf(1.0, p.DamageDirectMult * (this.m.DirectDamageMult + p.DamageDirectAdd + (this.m.IsRanged ? p.DamageDirectRangedAdd : p.DamageDirectMeleeAdd))));
		local damage_direct_max = ::Math.floor(damage_regular_max * ::Math.minf(1.0, p.DamageDirectMult * (this.m.DirectDamageMult + p.DamageDirectAdd + (this.m.IsRanged ? p.DamageDirectRangedAdd : p.DamageDirectMeleeAdd))));
		local damage_armor_min = ::Math.floor(p.DamageRegularMin * p.DamageArmorMult * p.DamageTotalMult * (this.m.IsRanged ? p.RangedDamageMult : p.MeleeDamageMult) * p.DamageTooltipMinMult);
		local damage_armor_max = ::Math.floor(p.DamageRegularMax * p.DamageArmorMult * p.DamageTotalMult * (this.m.IsRanged ? p.RangedDamageMult : p.MeleeDamageMult) * p.DamageTooltipMaxMult);

		local damageParams = [
			["regular_min", damage_regular_min],
			["regular_max", damage_regular_max],
			["direct_min", damage_direct_min],
			["direct_max", damage_direct_max],
			["armor_min", damage_armor_min],
			["armor_max", damage_armor_max],
		];

		if (this.m.DirectDamageMult == 1.0) {
			ret.push({
				id = 4,
				type = "text",
				icon = "ui/icons/regular_damage.png",
				text = "Inflicts [color=%damage%]%direct_min%[/color] - [color=%damage%]%direct_max%[/color] damage that ignores armor",
				param = damageParams
			});
		} else if (this.m.DirectDamageMult > 0.0) {
			ret.push({
				id = 4,
				type = "text",
				icon = "ui/icons/regular_damage.png",
				text = "Inflicts [color=%damage%]%regular_min%[/color] - [color=%damage%]%regular_max%[/color] damage to hitpoints, of which [color=%damage%]0[/color] - [color=%damage%]%direct_max%[/color] can ignore armor",
				param = damageParams
			});
		} else {
			ret.push({
				id = 4,
				type = "text",
				icon = "ui/icons/regular_damage.png",
				text = "Inflicts [color=%damage%]%regular_min%[/color] - [color=%damage%]%regular_max%[/color] damage to hitpoints",
				param = damageParams
			});
		}

		if (damage_armor_max > 0) {
			ret.push({
				id = 5,
				type = "text",
				icon = "ui/icons/armor_damage.png",
				text = "Inflicts [color=%damage%]%armor_min%[/color] - [color=%damage%]%armor_max%[/color] damage to armor",
				param = damageParams
			});
		}

		if (this.m.MaxRange > 1 && this.m.IsRanged) {
			local rangeBonus = ", more";
			if (this.m.MaxRangeBonus == 0) {
				rangeBonus = " or";
			} else if (this.m.MaxRangeBonus < 0) {
				rangeBonus = ", less";
			}
			ret.push({
				id = 6,
				type = "text",
				icon = "ui/icons/vision.png",
				text = "Has a range of [color=%positive%]%_maxRange%[/color] tiles on even ground%_rangeBonus% if shooting downhill",
				param = [
					["_maxRange", this.getMaxRange()],
					["_rangeBonus", rangeBonus]
				]
			});
		} else if (this.m.MaxRange > 1) {
			ret.push({
				id = 7,
				type = "text",
				icon = "ui/icons/vision.png",
				text = "Has a range of [color=%positive%]%_maxRange%[/color] tiles",
				param = [
					["_maxRange", this.getMaxRange()]
				]
			});
		}

		local adjustedHitChanceBonus = ::Math.floor(this.m.HitChanceBonus * (this.m.IsRanged ? p.RangedSkillMult : p.MeleeSkillMult));
		local hitChanceBonus = [
			["_hitChanceBonus", adjustedHitChanceBonus],
			["_additionalHitchance", p.HitChanceAdditionalWithEachTile]
		];
		if (adjustedHitChanceBonus != 0 && this.m.IsRanged) {
			local hitChanceText = adjustedHitChanceBonus > 0 ? "Has [color=%positive%]+%_hitChanceBonus%%[/color] chance to hit" : "Has [color=%negative%]%_hitChanceBonus%%[/color] chance to hit";
			if (p.HitChanceAdditionalWithEachTile != 0) {
				hitChanceText += ", and " + (p.HitChanceAdditionalWithEachTile > 0 ? "[color=%positive%]+" : "[color=%negative%]") + "%_additionalHitchance%[/color] per tile of distance";
			}
			ret.push({
				id = 7,
				type = "text",
				icon = "ui/icons/hitchance.png",
				text = hitChanceText,
				param = hitChanceBonus
			});
		} else if (adjustedHitChanceBonus != 0) {
			ret.push({
				id = 7,
				type = "text",
				icon = "ui/icons/hitchance.png",
				text = adjustedHitChanceBonus > 0 ? "Has [color=%positive%]+%_hitChanceBonus%%[/color] chance to hit": "Has [color=%negative%]%_hitChanceBonus%%[/color] chance to hit",
				param = hitChanceBonus
			});
		}

		if ("AdditionalTooltip" in o.m) {
			ret.extend(this.m.AdditionalTooltip);
		}

		if (p.ThresholdToInflictInjuryMult != 1.0) {
			ret.push({
				id = 10,
				type = "text",
				icon = "ui/icons/injury.png",
				text = "Has a [color=%negative%]%injury_threshold%%[/color] lower threshold to inflict injuries",
				param = [
					["injury_threshold", ::Math.floor((1.0 - p.ThresholdToInflictInjuryMult) * 100)]
				]
			});
		}

		if (!this.m.IsShieldRelevant) {
			ret.push({
				id = 8,
				type = "text",
				icon = "ui/icons/special.png",
				text = "Ignores the bonus to Melee Defense granted by shields"
			});
		}

		if (this.m.BlockBypass > 0) {
			ret.push({
				id = 8,
				type = "text",
				icon = "ui/icons/special.png",
				text = "Reduce the damage mitigated from block by [color=%negative%]%block_bypass%%[/color]",
				param = [
					["block_bypass", this.m.BlockBypass * 100]
				]
			});
		}

		if (this.m.DirectDamageMult == 1.0 && this.m.BlockBypass < 1.0) {
			ret.push({
				id = 8,
				type = "text",
				icon = "ui/icons/special.png",
				text = "Has a chance to ignore all Block of the target, equal to [color=%positive%]100%[/color] minus that Block"
			});
		}

		if (p.DamageMinimum > 0) {
			ret.push({
				id = 7,
				type = "text",
				icon = "ui/icons/special.png",
				text = "Always inflicts at least [color=%damage%]%damage_min%[/color] damage to hitpoints, regardless of armor",
				param = [
					["damage_min", p.DamageMinimum]
				]
			});
		}

		local headHit = p.getHitchance(::Const.BodyPart.Head);
		if (headHit > 0) {
			ret.push({
				id = 7,
				type = "text",
				icon = "ui/icons/chance_to_hit_head.png",
				text = "Has a combined total [color=%positive%]%hitchance_head%%[/color] chance to hit the head",
				param = [
					["hitchance_head", ::Math.min(100, headHit)]
				]
			});
		}

		if (this.m.Container.getActor().getSkills().hasTrait(::Legends.Trait.OathOfHonor) && (this.m.IsWeaponSkill && this.m.IsRanged || this.m.IsOffensiveToolSkill)) {
			ret.push({
				id = 9,
				type = "hint",
				icon = "ui/tooltips/warning.png",
				text = "[color=%negative%]Can not be used because this character has taken an oath precluding the use of ranged weapons or tools[/color]"
			});
		}

		if (::Legends.Mod.ModSettings.getSetting("ShowFatalityChance").getValue()) {
			local decapitateParams = [
				["chance_smash", ::Math.min(100, this.getChanceSmash() * p.FatalityChanceMult)],
				["chance_decapitate", ::Math.min(100, this.getChanceDecapitate() * p.FatalityChanceMult)],
				["chance_disembowel", ::Math.min(100, this.getChanceDisembowel() * p.FatalityChanceMult)]
			];
			if (this.m.ChanceSmash > 0) {
				ret.push({
					id = 10,
					type = "text",
					icon = "ui/icons/special.png",
					text = "[color=%positive%]%chance_smash%%[/color] chance to smash the target on hits to the head that are killing blows",
					param = decapitateParams
				});
			}
			if (this.m.ChanceDecapitate > 0) {
				ret.push({
					id = 10,
					type = "text",
					icon = "ui/icons/special.png",
					text = "[color=%positive%]%chance_decapitate%%[/color] chance to decapitate the target on hits to the head that are killing blows",
					param = decapitateParams
				});
			}
			if (this.m.ChanceDisembowel > 0) {
				ret.push({
					id = 10,
					type = "text",
					icon = "ui/icons/special.png",
					text = "[color=%positive%]%chance_disembowel%%[/color] chance to disembowel the target on hits to the body that are killing blows",
					param = decapitateParams
				});
			}
		}

		return ret;
	}

	o.getActorHoverTooltip <- function (_activeEntity, _stacks = 1) {
		return null;
	}

	o.getExpectedDamage = function (_target) {
		local actor = this.m.Container.getActor();
		local p = this.factoringOffhand(this.m.Container.buildPropertiesForUse(this, _target));
		local d = _target.getSkills().buildPropertiesForDefense(actor, this);
		local critical = 1.0 + p.getHitchance(::Const.BodyPart.Head) / 100.0 * (p.DamageAgainstMult[::Const.BodyPart.Head] - 1.0);
		local armor = _target.getArmor(::Const.BodyPart.Head) * (p.getHitchance(::Const.BodyPart.Head) / 100.0) + _target.getArmor(::Const.BodyPart.Body) * (::Math.max(0, p.getHitchance(::Const.BodyPart.Body)) / 100.0);
		local armorDamage = ::Math.min(armor, p.getArmorDamageAverage());
		local directDamage = ::Math.max(0, p.getRegularDamageAverage() * (p.DamageDirectMult * (this.m.DirectDamageMult + p.DamageDirectAdd + (this.m.IsRanged ? p.DamageDirectRangedAdd : p.DamageDirectMeleeAdd))) * critical - (p.DamageDirectMult * (this.m.DirectDamageMult + p.DamageDirectAdd + (this.m.IsRanged ? p.DamageDirectRangedAdd : p.DamageDirectMeleeAdd)) < 1.0
			? (armor - armorDamage) * ::Const.Combat.ArmorDirectDamageMitigationMult
			: 0));
		local hitpointDamage = ::Math.max(0, p.getRegularDamageAverage() * critical - directDamage - armorDamage);
		armorDamage = armorDamage * (d.DamageReceivedArmorMult * d.DamageReceivedTotalMult);
		directDamage = directDamage * (d.DamageReceivedDirectMult * d.DamageReceivedTotalMult);
		hitpointDamage = hitpointDamage * (d.DamageReceivedRegularMult * d.DamageReceivedTotalMult);

		if (this.m.IsRanged) {
			armorDamage = armorDamage * (p.RangedDamageMult * d.DamageReceivedRangedMult);
			directDamage = directDamage * (p.RangedDamageMult * d.DamageReceivedRangedMult);
			hitpointDamage = hitpointDamage * (p.RangedDamageMult * d.DamageReceivedRangedMult);
		} else {
			armorDamage = armorDamage * (p.MeleeDamageMult * d.DamageReceivedMeleeMult);
			directDamage = directDamage * (p.MeleeDamageMult * d.DamageReceivedMeleeMult);
			hitpointDamage = hitpointDamage * (p.MeleeDamageMult * d.DamageReceivedMeleeMult);
		}

		local ret = {
			ArmorDamage = armorDamage,
			DirectDamage = directDamage,
			HitpointDamage = hitpointDamage,
			TotalDamage = hitpointDamage + armorDamage + directDamage
		};
		return ret;
	}

	o.getForcedMovementDestinationTile <- function (_userTile, _targetTile, _push = true, _distance = 1) {
		local dir = _targetTile.getDirectionTo(_userTile);
		local result = null;
		local maxDist = _distance;
		if (_push) {
			dir = _userTile.getDirectionTo(_targetTile);
			maxDist = 10;
		}
		if (_targetTile.hasNextTile(dir)) {
			local tile = _targetTile.getNextTile(dir);
			if (tile.getDistanceTo(_userTile) <= maxDist && tile.IsEmpty && tile.Level - _targetTile.Level <= 1) {
				result = tile;
			}
		}

		local altdir = dir - 1 >= 0 ? dir - 1 : 5;
		if (_targetTile.hasNextTile(altdir) && result == null) {
			local tile = _targetTile.getNextTile(altdir);
			if (tile.getDistanceTo(_userTile) <= maxDist && tile.IsEmpty && tile.Level - _targetTile.Level <= 1) {
				result = tile;
			}
		}

		altdir = dir + 1 <= 5 ? dir + 1 : 0;
		if (_targetTile.hasNextTile(altdir) && result == null) {
			local tile = _targetTile.getNextTile(altdir);
			if (tile.getDistanceTo(_userTile) <= maxDist && tile.IsEmpty && tile.Level - _targetTile.Level <= 1) {
				result = tile;
			}
		}

		return result;
	}

	o.onUnlocked <- function () {}

	o.factoringOffhand <- function (_properties) {
		if (this.m.Item == null || this.m.Item.isNull()) {
			return _properties;
		}

		if (this.m.Item.getCurrentSlotType() != ::Const.ItemSlot.Offhand) {
			return _properties;
		}

		if (!this.m.Item.isItemType(::Const.Items.ItemType.Weapon)) {
			return _properties;
		}

		this.removeMainhandBonuses(_properties);
		this.addOffhandBonuses(this.m.Item, _properties);
		return _properties;
	}

	o.removeMainhandBonuses <- function (_properties) {
		local mainhand = this.getContainer().getActor().getItems().getItemAtSlot(::Const.ItemSlot.Mainhand);

		if (mainhand == null) {
			return;
		}

		_properties.DamageRegularMin -= mainhand.m.RegularDamage;
		_properties.DamageRegularMax -= mainhand.m.RegularDamageMax;
		_properties.DamageArmorMult /= mainhand.m.ArmorDamageMult;
		_properties.DamageDirectAdd -= mainhand.m.DirectDamageAdd;
		_properties.HitChance[::Const.BodyPart.Head] -= mainhand.m.ChanceToHitHead;
	}

	o.addOffhandBonuses <- function (_offhand, _properties) {
		_properties.DamageRegularMin += _offhand.m.RegularDamage;
		_properties.DamageRegularMax += _offhand.m.RegularDamageMax;
		_properties.DamageArmorMult *= _offhand.m.ArmorDamageMult;
		_properties.DamageDirectAdd += _offhand.m.DirectDamageAdd;
		_properties.HitChance[::Const.BodyPart.Head] += _offhand.m.ChanceToHitHead;
	}

	local use = o.use;
	o.use = function (_targetTile, _forFree = false) {
		if (this.isAttack() && this.getContainer().getActor().getMoraleState() == ::Const.MoraleState.Fleeing) {
			return false;
		}

		return use(_targetTile, _forFree);
	}

	o.onVerifyTarget = function (_originTile, _targetTile) {
		if (this.m.IsTargetingActor && (_targetTile.IsEmpty || !_targetTile.getEntity().isAttackable() || !_targetTile.getEntity().isAlive() || _targetTile.getEntity().isDying())) {
			return false;
		}

		// if (_targetTile.getEntity().isSupplies() && _originTile.getEntity().isPlayerControlled())
		// {
		// 	if (!this.m.IsRanged)
		// 		return true;
		// 	else
		// 		return false;
		// }

		if (this.m.IsAttack && this.m.IsTargetingActor && this.m.Container.getActor().isAlliedWith(_targetTile.getEntity())) {
			return false;
		}

		if (::Math.abs(_targetTile.Level - _originTile.Level) > this.m.MaxLevelDifference) {
			return false;
		}

		if (!this.m.IsRanged && this.m.IsVisibleTileNeeded && this.m.MaxRange > 1 && _originTile.getDistanceTo(_targetTile) > 1) {
			local myPos = _originTile.Pos;
			local targetPos = _targetTile.Pos;
			local Dx = (targetPos.X - myPos.X) / 2;
			local Dy = (targetPos.Y - myPos.Y) / 2;
			local x = myPos.X + Dx;
			local y = myPos.Y + Dy;
			local tileCoords = ::Tactical.worldToTile(this.createVec(x, y));
			local tile = ::Tactical.getTile(tileCoords);

			if (tile.Level > _originTile.Level && (_originTile.Level - tile.Level < -1 || _targetTile.Level - tile.Level < -1)) {
				return false;
			}
		}

		return true;
	}

	o.getHitFactors = function (_targetTile) {
		local ret = [];
		local user = this.m.Container.getActor();
		local myTile = user.getTile();
		local targetEntity = _targetTile.IsOccupiedByActor ? _targetTile.getEntity() : null;

		if (this.m.HitChanceBonus > 0) {
			ret.push({
				icon = "ui/tooltips/positive.png",
				text = this.getName()
			});
		}

		if (!this.m.IsRanged && targetEntity != null && targetEntity.getSurroundedCount() != 0) {
			ret.push({
				icon = "ui/tooltips/positive.png",
				text = "Surrounded"
			});
		}

		if ((!("HeightReversed" in this.m) && _targetTile.Level < this.m.Container.getActor().getTile().Level) || ("HeightReversed" in this.m && _targetTile.Level > this.m.Container.getActor().getTile().Level)) {
			ret.push({
				icon = "ui/tooltips/positive.png",
				text = "Height advantage"
			});
		}

		if (_targetTile.IsBadTerrain) {
			ret.push({
				icon = "ui/tooltips/positive.png",
				text = "Target on bad terrain"
			});
		}

		if (this.m.IsAttack) {
			local oath = ::Legends.Traits.get(this, ::Legends.Trait.OathOfWrath);

			local factoringPerks = [ // if we don't want these to show up on getHitFactors, delete this part
				::Legends.Perk.FastAdaption,
				::Legends.Perk.LegendUnderdog
			];
			foreach (perkDef in factoringPerks) {
				local perk = ::Legends.Perks.get(user, perkDef);
				if (perk != null && !perk.isHidden()) {
					ret.push({
						icon = "ui/tooltips/positive.png",
						text = (perk.m.Stacks * 10) + "% " + perk.m.Name
					});
				}
			}

			if (oath != null) {
				local items = user.getItems();
				local main = items.getItemAtSlot(::Const.ItemSlot.Mainhand);

				if (main != null && main.isItemType(::Const.Items.ItemType.MeleeWeapon) && (main.isItemType(::Const.Items.ItemType.TwoHanded) || items.getItemAtSlot(::Const.ItemSlot.Offhand) == null && !items.hasBlockedSlot(::Const.ItemSlot.Offhand))) {
					ret.push({
						icon = "ui/tooltips/positive.png",
						text = "Oath of Wrath"
					});
				}
			}
		}

		if (this.m.IsTooCloseShown && this.m.HitChanceBonus < 0) {
			ret.push({
				icon = "ui/tooltips/negative.png",
				text = "Too close"
			});
		} else if (this.m.HitChanceBonus < 0) {
			ret.push({
				icon = "ui/tooltips/negative.png",
				text = this.getName()
			});
		}

		if ((!("HeightReversed" in this.m) && _targetTile.Level > myTile.Level) || ("HeightReversed" in this.m && _targetTile.Level < myTile.Level)) {
			ret.push({
				icon = "ui/tooltips/negative.png",
				text = "Height disadvantage"
			});
		}

		if (myTile.IsBadTerrain) {
			ret.push({
				icon = "ui/tooltips/negative.png",
				text = "On bad terrain"
			});
		}

		if (this.m.IsShieldRelevant) {
			if (_targetTile.IsOccupiedByActor && targetEntity.isArmedWithShield()) {
				ret.push({
					icon = "ui/tooltips/negative.png",
					text = "Armed with shield"
				});
			}
		}

		if (_targetTile.IsOccupiedByActor && myTile.getDistanceTo(_targetTile) <= 1 && targetEntity.getSkills().hasEffect(::Legends.Effect.Riposte)) {
			ret.push({
				icon = "ui/tooltips/negative.png",
				text = "Riposte"
			});
		}

		// if (this.m.IsRanged && myTile.getDistanceTo(_targetTile) > 1)
		if (this.m.IsRanged && myTile.getDistanceTo(_targetTile) > ::Math.min(this.m.MinRange, this.m.MinRangeForPerTile)) {
			if (_targetTile.IsOccupiedByActor && ("AdditionalHitChance" in this.m)) {
				ret.push({
					icon = this.m.AdditionalHitChance > 0 ? "ui/tooltips/positive.png": "ui/tooltips/negative.png",
					text = "Distance of " + _targetTile.getDistanceTo(user.getTile())
				});
			}

			if (this.m.IsUsingHitchance) {
				local blockedTiles = ::Const.Tactical.Common.getBlockedTiles(myTile, _targetTile, user.getFaction(), true);
				local blockChance = ::Const.Combat.RangedAttackBlockedChance * this.getContainer().buildPropertiesForUse(this, targetEntity).RangedAttackBlockedChanceMult;
				if (blockedTiles.len() != 0 && blockChance != 0.0) {
					ret.push({
						icon = "ui/tooltips/negative.png",
						text = "Line of fire blocked"
					});
				}
			}
		}

		if (this.m.IsAttack && _targetTile.IsOccupiedByActor && targetEntity.getFlags().has("skeleton")) {
			if (this.m.IsRanged) {
				ret.push({
					icon = "ui/tooltips/negative.png",
					text = "Resistance against ranged weapons"
				});
			} else if (::Legends.S.oneOf(this.getID(), ::Legends.Actives.getID(::Legends.Active.Puncture), ::Legends.Actives.getID(::Legends.Active.Thrust), ::Legends.Actives.getID(::Legends.Active.Stab), ::Legends.Actives.getID(::Legends.Active.Deathblow), ::Legends.Actives.getID(::Legends.Active.Impale), ::Legends.Actives.getID(::Legends.Active.Rupture), ::Legends.Actives.getID(::Legends.Active.Prong), ::Legends.Actives.getID(::Legends.Active.Lunge), ::Legends.Actives.getID(::Legends.Active.EstocStab), ::Legends.Actives.getID(::Legends.Active.Perforate), ::Legends.Actives.getID(::Legends.Active.Skewer))) {
				ret.push({
					icon = "ui/tooltips/negative.png",
					text = "Resistance against piercing attacks"
				});
			}
		}

		if (_targetTile.IsOccupiedByActor && targetEntity.getCurrentProperties().IsImmuneToStun && (this.getID() == ::Legends.Actives.getID(::Legends.Active.KnockOut) || this.getID() == ::Legends.Actives.getID(::Legends.Active.KnockOver) || this.getID() == ::Legends.Actives.getID(::Legends.Active.StrikeDown))) {
			ret.push({
				icon = "ui/tooltips/negative.png",
				text = "Immune to stun"
			});
		}

		if (_targetTile.IsOccupiedByActor && targetEntity.getCurrentProperties().IsImmuneToRoot && (this.getID() == ::Legends.Actives.getID(::Legends.Active.ThrowNet) || this.getID() == ::Legends.Actives.getID(::Legends.Active.Root) || this.getID() == ::Legends.Actives.getID(::Legends.Active.LegendRoot))) {
			ret.push({
				icon = "ui/tooltips/negative.png",
				text = "Immune to being rooted"
			});
		}

		if (_targetTile.IsOccupiedByActor && (targetEntity.getCurrentProperties().IsImmuneToDisarm || targetEntity.getItems().getItemAtSlot(::Const.ItemSlot.Mainhand) == null) && this.getID() == ::Legends.Actives.getID(::Legends.Active.Disarm)) {
			ret.push({
				icon = "ui/tooltips/negative.png",
				text = "Immune to being disarmed"
			});
		}

		if (_targetTile.IsOccupiedByActor && targetEntity.getCurrentProperties().IsImmuneToKnockBackAndGrab && (this.getID() == ::Legends.Actives.getID(::Legends.Active.KnockBack) || this.getID() == ::Legends.Actives.getID(::Legends.Active.Hook) || this.getID() == ::Legends.Actives.getID(::Legends.Active.Repel))) {
			ret.push({
				icon = "ui/tooltips/negative.png",
				text = "Immune to being knocked back or hooked"
			});
		}

		if (this.m.IsRanged && user.getCurrentProperties().IsAffectedByNight && user.getSkills().hasEffect(::Legends.Effect.Night)) {
			ret.push({
				icon = "ui/tooltips/negative.png",
				text = "Nighttime"
			});
		}

		return this.modGetHitFactors(ret, _targetTile);
	}

	o.modGetHitFactors <- function (ret, _targetTile) {
		if (!ret) {
			return ret;
		}

		local retCount = ret.len();
		local green = function (text) {
			if (!text) {
				return "";
			}

			return "[color=%positive%]" + text + "[/color]";
		};
		local red = function (text) {
			if (!text) {
				return "";
			}

			return "[color=%negative%]" + text + "[/color]";
		};
		local isIn = function (pattern, text) {
			if (!pattern || !text) {
				return false;
			}

			return this.regexp(pattern).search(text);
		};
		local user = this.m.Container.getActor();
		local myTile = user.getTile();
		local targetEntity = _targetTile.IsOccupiedByActor ? _targetTile.getEntity() : null;
		local getBadTerrainFactor = function (attributeIcon) {

			if (!attributeIcon) {
				return false;
			}

			local badTerrains = [
				"terrain.swamp"
			];

			for (local i = 0; i < badTerrains.len(); i++) {
				local terrainEffect = targetEntity.getSkills().getSkillByID(badTerrains[i]);

				if (!(terrainEffect && "getTooltip" in terrainEffect)) {
				} else {
					local tooltip = terrainEffect.getTooltip();

					foreach (_, r in tooltip) {
						if (("type" in r) && r.type == "text" && ("icon" in r) && "text" in r) {
							if (isIn(attributeIcon, r.icon)) {
								return r.text;
							}
						}
					}
				}
			}

			return null;
		};
		local attackingEntity = user;
		local thisSkill = this;
		local modifier = {};
		local skillName = this.getName();
		local p = attackingEntity.getCurrentProperties();
		local skillHitChanceBonus = ::Math.floor(this.m.HitChanceBonus * (this.m.IsRanged ? p.RangedSkillMult : p.MeleeSkillMult));
		;
		modifier[skillName] <- function (row, description) {
			if (!("icon" in row)) {
				return;
			}

			local icon = row.icon;

			if (icon == "ui/tooltips/positive.png") {
				row.text = green("" + skillHitChanceBonus + "%") + " " + description;
			} else if (icon == "ui/tooltips/negative.png") {
				row.text = red(-skillHitChanceBonus + "%") + " " + description;
			}
		};
		modifier.Surrounded <- function (row, description) {
			if (targetEntity.m.CurrentProperties.IsImmuneToSurrounding) {
				return;
			}

			local malus = ::Math.max(0, p.SurroundedBonus * p.SurroundedBonusMult - targetEntity.getCurrentProperties().SurroundedDefense) * targetEntity.getSurroundedCount();

			if (malus) {
				row.text = green(malus + "%") + " " + description;
			}
		};
		modifier["Height advantage"] <- function (row, description) {
			local levelDifference = ::Math.abs(myTile.Level - _targetTile.Level);
			local bonus = ::Const.Combat.LevelDifferenceToHitBonus * levelDifference;
			row.text = green(bonus + "%") + " " + description;
		};
		modifier["Height disadvantage"] <- function (row, description) {
			local levelDifference = ::Math.abs(myTile.Level - _targetTile.Level);
			local malus = ::Const.Combat.LevelDifferenceToHitMalus * levelDifference;
			row.text = red(malus + "%") + " " + description;
		};

		modifier["Target on bad terrain"] <- function (row, description) {
			local defenseIcon = thisSkill.m.IsRanged ? "ranged_defense" : "melee_defense";
			local terrainFactor = getBadTerrainFactor(defenseIcon);

			if (terrainFactor) {
				// row.text = green(terrainFactor + "%") + " " + description;
				row.text = description + " (" + terrainFactor + ")";
			}
		};
		modifier["On bad terrain"] <- function (row, description) {
			local attackIcon = thisSkill.m.IsRanged ? "ranged_skill" : "melee_skill";
			local terrainFactor = getBadTerrainFactor(attackIcon);

			if (terrainFactor) {
				// row.text = red(terrainFactor + "%") + " " + description;
				row.text = description + " (" + terrainFactor + ")";
			}
		};
		local getShieldBonus = function () {
			local shield = targetEntity.getItems().getItemAtSlot(::Const.ItemSlot.Offhand);
			local shieldBonus = (thisSkill.m.IsRanged ? shield.getRangedDefense() : shield.getMeleeDefense()) * (targetEntity.getCurrentProperties().IsSpecializedInShields ? 1.25 : 1.0);
			return ::Math.floor(shieldBonus);
		};
		modifier["Armed with shield"] <- function (row, description) {
			row.text = red(getShieldBonus() + "%") + " " + description;
		};
		modifier.Shieldwall <- function (row, description) {
			local shieldwallEffect = ::Legends.Effects.get(targetEntity, ::Legends.Effect.Shieldwall);
			local adjacencyBonus = shieldwallEffect.getBonus();
			row.text = red(getShieldBonus() + adjacencyBonus + "%") + " " + description;
		};
		local isRangedRelevant = function () {
			// return thisSkill.m.IsRanged && myTile.getDistanceTo(_targetTile) > 1 && _targetTile.IsOccupiedByActor;
			return thisSkill.m.IsRanged && myTile.getDistanceTo(_targetTile) > ::Math.min(this.m.MinRange, this.m.MinRangeForPerTile) && _targetTile.IsOccupiedByActor;
		};

		if (isRangedRelevant()) {
			local distanceToTarget = _targetTile.getDistanceTo(user.getTile());
			local propertiesWithSkill = this.factoringOffhand(thisSkill.m.Container.buildPropertiesForUse(thisSkill, targetEntity));
			modifier["Distance of " + distanceToTarget] <- function (row, description) {
				local hitDistancePenalty = (distanceToTarget - ::Math.min(thisSkill.m.MinRange, thisSkill.m.MinRangeForPerTile)) * propertiesWithSkill.HitChanceAdditionalWithEachTile * propertiesWithSkill.HitChanceWithEachTileMult;
				row.text = (hitDistancePenalty > 0 ? green(hitDistancePenalty + "%") : red(-hitDistancePenalty + "%")) + " " + description;
			};
			modifier["Line of fire blocked"] <- function (row, description) {
				local blockChance = ::Const.Combat.RangedAttackBlockedChance * propertiesWithSkill.RangedAttackBlockedChanceMult;
				blockChance = ::Math.ceil(blockChance * 100);
				row.text = description + "\n(" + red("-" + blockChance + "%") + " Total hit chance)";
			};
			// [080]  OP_CLOSE          0     17    0    0
		}

		modifier.Nighttime <- function (row, description) {
			local night = ::Legends.Effects.get(user, ::Legends.Effect.Night);
			local attributeIcon = "ranged_skill";

			if (!(night && "getTooltip" in night)) {
				return;
			}

			local tooltip = night.getTooltip();

			foreach (_, r in tooltip) {
				if (("type" in r) && r.type == "text" && ("icon" in r) && "text" in r) {
					if (isIn(attributeIcon, r.icon)) {
						row.text = description + "\n(" + r.text + ")";
						return;
					}
				}
			}
		};
		local getDamageResistance = function () {
			if (!targetEntity) {
				return null;
			}

			local racialSkills = targetEntity.getSkills().getAllSkillsOfType(::Const.SkillType.Racial);
			if (racialSkills.len() == 0) {
				return null;
			}

			local propertiesBefore = targetEntity.getCurrentProperties();

			if (!("DamageReceivedRegularMult" in propertiesBefore)) {
				return null;
			}

			local hitInfo = clone ::Const.Tactical.HitInfo;
			local propertiesAfter = propertiesBefore.getClone();
			racialSkills[0].onBeforeDamageReceived(attackingEntity, thisSkill, hitInfo, propertiesAfter);
			local diff = propertiesBefore.DamageReceivedRegularMult - propertiesAfter.DamageReceivedRegularMult;
			return ::Math.ceil(diff * 100);
		};
		local flagResistanceExists = false;
		modifier["Resistance against ranged weapons"] <- function (row, description) {
			flagResistanceExists = true;
			local damageResistance = getDamageResistance();

			if (damageResistance == null) {
				return;
			}

			row.text = description + "\n(" + red("-" + damageResistance + "%") + " Total HP damage using " + thisSkill.getName() + ")";
		};
		modifier["Resistance against piercing attacks"] <- function (row, description) {
			flagResistanceExists = true;
			local damageResistance = getDamageResistance();

			if (damageResistance == null) {
				return;
			}

			row.text = description + "\n(" + red("-" + damageResistance + "%") + " Total HP damage using " + thisSkill.getName() + ")";
		};

		for (local i = 0; i < retCount; i++) {
			local row = ret[i];

			if ("text" in row) {
				local description = row.text;

				if (description in modifier) {
					modifier[description](row, description);
				}
			}
		}

		local getDifferenceInProperty = function (_property, _targetEntity) {
			local props = user.getCurrentProperties();

			if (!(_property in props)) {
				return null;
			}

			local propsWithSkill = props.getClone();
			thisSkill.onAnySkillUsed(thisSkill, _targetEntity, propsWithSkill);
			return propsWithSkill[_property] - props[_property];
		};

		if (!thisSkill.m.HitChanceBonus && isRangedRelevant()) {
			local diff = getDifferenceInProperty("RangedSkill", targetEntity);

			if (diff != null) {
				if (diff > 0) {
					ret.insert(0, {
						icon = "ui/tooltips/positive.png",
						text = green(diff + "%") + " " + thisSkill.getName()
					});
				} else if (diff < 0) {
					ret.insert(0, {
						icon = "ui/tooltips/negative.png",
						text = red(diff + "%") + " " + thisSkill.getName()
					});
				}
			}
		}

		local addDamageResistanceRow = function () {
			if (!flagResistanceExists && thisSkill.m.IsAttack && _targetTile.IsOccupiedByActor) {
				local damageResistance = getDamageResistance();

				if (!damageResistance) {
					return;
				}

				local icon = damageResistance > 0 ? "ui/tooltips/negative.png" : "ui/tooltips/positive.png";
				local desc = damageResistance > 0 ? "Resistance against" : "Susceptible to";
				local sign = damageResistance > 0 ? "-" : "+";
				local colorize = damageResistance > 0 ? red : green;

				if (damageResistance < 0) {
					damageResistance = damageResistance * -1;
				}

				ret.push({
					icon = icon,
					text = desc + " " + thisSkill.getName() + "\n(" + colorize(sign + damageResistance + "%") + " Total HP damage)"
				});
			}
		};
		local addLungeDamageRow = function () {
			if (!thisSkill.m.IsAttack || thisSkill.getID() != ::Legends.Actives.getID(::Legends.Active.Lunge) || !_targetTile.IsOccupiedByActor) {
				return;
			}

			local diff = getDifferenceInProperty("DamageTotalMult", null);

			if (!diff) {
				return;
			}

			local icon = diff > 0 ? "ui/tooltips/positive.png" : "ui/tooltips/negative.png";
			local desc = diff > 0 ? "High initiative" : "Low initiative";
			local sign = diff > 0 ? "+" : "-";
			local colorize = diff > 0 ? green : red;

			if (diff < 0) {
				diff = diff * -1;
			}

			diff = ::Math.floor(diff * 100);
			ret.push({
				icon = icon,
				text = desc + " " + "\n(" + colorize(sign + diff + "%") + " Lunge damage)"
			});
		};
		local addShieldDamageRow = function () {
			if (thisSkill.getID() != ::Legends.Actives.getID(::Legends.Active.SplitShield) && thisSkill.getID() != ::Legends.Actives.getID(::Legends.Active.ThrowSpear)) {
				return;
			}

			if (!_targetTile.IsOccupiedByActor) {
				return;
			}

			if (!targetEntity.isArmedWithShield()) {
				return;
			}

			local damage = thisSkill.calculateDamage(targetEntity);
			if (targetEntity.getCurrentProperties().IsSpecializedInShields) {
				damage *= 0.50;
			}
			ret.push({
				icon = "ui/icons/shield_damage.png",
				text = red(damage) + " Shield Damage"
			});
		};
		addDamageResistanceRow();
		addLungeDamageRow();
		addShieldDamageRow();
		return ret;
	}

	o.getHitchance = function (_targetEntity) {
		if (!_targetEntity.isAttackable() && !_targetEntity.isRock() && !_targetEntity.isTree() && !_targetEntity.isBush() && !_targetEntity.isSupplies()) {
			return 0;
		}

		local user = this.m.Container.getActor();
		local properties = this.factoringOffhand(this.m.Container.buildPropertiesForUse(this, _targetEntity));

		if (!this.isUsingHitchance()) {
			return 100;
		}

		local allowDiversion = this.m.IsRanged && this.m.MaxRangeBonus > 1;
		local defenderProperties = _targetEntity.getSkills().buildPropertiesForDefense(user, this);
		local skill = this.m.IsRanged ? properties.RangedSkill * properties.RangedSkillMult : properties.MeleeSkill * properties.MeleeSkillMult;
		local defense = _targetEntity.getDefense(user, this, defenderProperties);
		local levelDifference = _targetEntity.getTile().Level - user.getTile().Level;
		local distanceToTarget = user.getTile().getDistanceTo(_targetEntity.getTile());
		local toHit = skill - defense;

		local minimumHitChance = ::Legends.Mod.ModSettings.getSetting("MinimumChanceToHit").getValue();
		local maximumHitChance = ::Legends.Mod.ModSettings.getSetting("MaximumChanceToHit").getValue();

		if (this.m.IsRanged) {
			toHit = toHit + (distanceToTarget - ::Math.min(this.m.MinRange, this.m.MinRangeForPerTile)) * properties.HitChanceAdditionalWithEachTile * properties.HitChanceWithEachTileMult;
		}

		if (levelDifference < 0) {
			toHit = toHit + ::Const.Combat.LevelDifferenceToHitBonus;
		} else {
			toHit = toHit + ::Const.Combat.LevelDifferenceToHitMalus * levelDifference;
		}

		if (!this.m.IsShieldRelevant) {
			local shield = _targetEntity.getItems().getItemAtSlot(::Const.ItemSlot.Offhand);

			if (shield != null && shield.isItemType(::Const.Items.ItemType.Shield)) {
				local shieldBonus = (this.m.IsRanged ? shield.getRangedDefense() : shield.getMeleeDefense()) * (_targetEntity.getCurrentProperties().IsSpecializedInShields ? 1.25 : 1.0);
				toHit = toHit + shieldBonus;
			}
		}

		toHit = toHit * properties.TotalAttackToHitMult;
		toHit = toHit + ::Math.max(0, 100 - toHit) * (1.0 - defenderProperties.TotalDefenseToHitMult);
		local userTile = user.getTile();

		if (allowDiversion && this.m.IsRanged && userTile.getDistanceTo(_targetEntity.getTile()) > 1) {
			local blockedTiles = ::Const.Tactical.Common.getBlockedTiles(userTile, _targetEntity.getTile(), user.getFaction(), true);

			if (blockedTiles.len() != 0) {
				local blockChance = ::Const.Combat.RangedAttackBlockedChance * properties.RangedAttackBlockedChanceMult;
				toHit = ::Math.floor(toHit * (1.0 - blockChance));
			}
		}

		return ::Math.max(minimumHitChance, ::Math.min(maximumHitChance, toHit));
	}

	o.attackEntity = function (_user, _targetEntity, _allowDiversion = true) {
		// the target can be gone by the time a delayed attack lands, such as during the lunge animation
		if (_targetEntity == null) {
			return false;
		}

		// if (_targetEntity.isRock())
		// {
		// 	if (_user.getSkills().hasSkill("perk.legend_specialist_pickaxe_damage"))
		// 	{
		// 		local r = ::Math.rand(0, 99);
		// 		if (r == 99)
		// 		{
		// 			local loot = this.new("scripts/items/trade/uncut_gems_item");
		// 			loot.drop(_targetEntity().getTile());
		// 		}

		// 		else if (r <= 5 )
		// 		{
		// 			local loot = this.new("scripts/items/trade/salt_item");
		// 			loot.drop(_targetEntity().getTile());
		// 		}

		// 		else if (r <= 15 && r > 5 )
		// 		{
		// 			local loot = this.new("scripts/items/trade/peat_bricks_item");
		// 			loot.drop(_targetEntity().getTile());
		// 		}

		// 	}
		// 	// _targetEntity.getTile().removeObject()
		// 	if (this.m.SoundOnHit.len() != 0)
		// 	{
		// 		::Time.scheduleEvent(::TimeUnit.Virtual, this.m.SoundOnHitDelay, this.onPlayHitSound.bindenv(this), {
		// 			Sound = this.m.SoundOnHit[::Math.rand(0, this.m.SoundOnHit.len() - 1)],
		// 			Pos = _targetEntity.getPos()
		// 		});
		// 	}
		// 	local tile = _targetEntity.getTile();
		// 	local x = tile.X;
		// 	local y = tile.Y;
		// 	::Tactical.getTile(x,y).removeObject();
		// 	return true;
		// }

		// if (_targetEntity.isSticks())
		// {
		// 	local r = ::Math.rand(0, 4);
		// 	if (r == 1 && _user.getSkills().hasSkill("perk.legend_specialist_woodaxe_damage"))
		// 	{
		// 		local loot = this.new("scripts/items/trade/legend_raw_wood_item");
		// 		loot.drop(_targetEntity.getTile());
		// 	}
		// 	if (this.m.SoundOnHit.len() != 0)
		// 	{
		// 		::Time.scheduleEvent(::TimeUnit.Virtual, this.m.SoundOnHitDelay, this.onPlayHitSound.bindenv(this), {
		// 			Sound = this.m.SoundOnHit[::Math.rand(0, this.m.SoundOnHit.len() - 1)],
		// 			Pos = _targetEntity.getPos()
		// 		});
		// 	}
		// 	local tile = _targetEntity.getTile();
		// 	local x = tile.X;
		// 	local y = tile.Y;
		// 	::Tactical.getTile(x,y).removeObject();
		// 	return true;
		// }

		if (_targetEntity.isSupplies()) {
			local r = ::Math.rand(1, 100);
			if (r == 1) {
				local loot = this.new("scripts/items/supplies/legend_ammo_small_item");
				loot.drop(_targetEntity.getTile());
			}
			if (r == 2) {
				local loot = this.new("scripts/items/supplies/legend_armor_parts_small_item");
				loot.drop(_targetEntity.getTile());
			}
			if (r == 3) {
				local loot = this.new("scripts/items/supplies/legend_medicine_small_item");
				loot.drop(_targetEntity.getTile());
			}
			if (r >= 4 && r < 6) {
				local loot = this.new("scripts/items/supplies/ground_grains_item");
				loot.drop(_targetEntity.getTile());
			}
			if (r >= 7 && r < 9) {
				if (::Math.rand(1, 8) == 8) {
					local loot = this.new("scripts/items/trade/legend_cooking_spices_trade_item");
					loot.drop(_targetEntity.getTile());
				}
			}
			if (r == 10) {
				local loot = this.new("scripts/items/supplies/legend_fresh_fruit_item");
				loot.drop(_targetEntity.getTile());
			}
			if (r == 11) {
				local loot = this.new("scripts/items/supplies/strange_meat_item");
				loot.drop(_targetEntity.getTile());
			}
			if (r == 12) {
				local loot = this.new("scripts/items/supplies/legend_human_parts");
				loot.drop(_targetEntity.getTile());
			}
			if (r == 13) {
				local loot = this.new("scripts/items/supplies/legend_fresh_meat_item");
				loot.drop(_targetEntity.getTile());
			}
			if (r == 14) {
				local loot = this.new("scripts/items/supplies/beer_item");
				loot.drop(_targetEntity.getTile());
			}
			if (r == 15) {
				local loot = this.new("scripts/items/accessory/bandage_item");
				loot.drop(_targetEntity.getTile());
			}
			if (this.m.SoundOnHit.len() != 0) {
				::Time.scheduleEvent(::TimeUnit.Virtual, this.m.SoundOnHitDelay, this.onPlayHitSound.bindenv(this), {
					Sound = this.m.SoundOnHit[::Math.rand(0, this.m.SoundOnHit.len() - 1)],
					Pos = _targetEntity.getPos()
				});
			}
			local tile = _targetEntity.getTile();
			local x = tile.X;
			local y = tile.Y;
			::Tactical.getTile(x, y).removeObject();
			return false; //if we don't return false it counts as a success for skills like cleave which try to apply bleed etc afterwards ->
		}

		// if (_targetEntity.isTree())
		// {
		// 	if (this.m.SoundOnHit.len() != 0)
		// 	{
		// 		::Time.scheduleEvent(::TimeUnit.Virtual, this.m.SoundOnHitDelay, this.onPlayHitSound.bindenv(this), {
		// 			Sound = this.m.SoundOnHit[::Math.rand(0, this.m.SoundOnHit.len() - 1)],
		// 			Pos = _targetEntity.getPos()
		// 		});
		// 	}
		// 	local tile = _targetEntity.getTile();
		// 	local x = tile.X;
		// 	local y = tile.Y;
		// 	::Tactical.getTile(x,y).removeObject();
		// 	::Tactical.getTile(x,y).spawnObject("entity/tactical/objects/tree_sticks");
		// 	return true;
		// }

		// if (_targetEntity.isBush() )
		// {
		// 	local r = ::Math.rand(0, 99);
		// 	if (r <= 25 && _user.getSkills().hasSkill("perk.legend_specialist_sickle_damage"))
		// 	{
		// 		local loot = this.new("scripts/items/supplies/roots_and_berries_item");
		// 		loot.drop(_targetEntity.getTile());
		// 	}
		// 	if (r == 99 && _user.getSkills().hasSkill("perk.legend_specialist_sickle_damage"))
		// 	{
		// 		local loot = this.new("scripts/items/misc/mysterious_herbs_item");
		// 		loot.drop(_targetEntity.getTile());
		// 	}
		// 	// _targetEntity.getTile().removeObject()

		// 	if (this.m.SoundOnHit.len() != 0)
		// 	{
		// 		::Time.scheduleEvent(::TimeUnit.Virtual, this.m.SoundOnHitDelay, this.onPlayHitSound.bindenv(this), {
		// 			Sound = this.m.SoundOnHit[::Math.rand(0, this.m.SoundOnHit.len() - 1)],
		// 			Pos = _targetEntity.getPos()
		// 		});
		// 	}
		// 	local tile = _targetEntity.getTile();
		// 	local x = tile.X;
		// 	local y = tile.Y;
		// 	::Tactical.getTile(x,y).removeObject();
		// 	return false;
		// }

		//lets get on with the rest of the attack

		if (_targetEntity != null && !_targetEntity.isAlive()) {
			return false;
		}

		local properties = this.factoringOffhand(this.m.Container.buildPropertiesForUse(this, _targetEntity));
		local userTile = _user.getTile();
		local astray = false;

		if (_allowDiversion && this.m.IsRanged && userTile.getDistanceTo(_targetEntity.getTile()) > 1) {
			local blockedTiles = ::Const.Tactical.Common.getBlockedTiles(userTile, _targetEntity.getTile(), _user.getFaction());

			if (blockedTiles.len() != 0 && ::Math.rand(1, 100) <= ::Math.ceil(::Const.Combat.RangedAttackBlockedChance * properties.RangedAttackBlockedChanceMult * 100)) {
				_allowDiversion = false;
				astray = true;
				_targetEntity = blockedTiles[::Math.rand(0, blockedTiles.len() - 1)].getEntity();
			}
		}

		if (!_targetEntity.isAttackable()) {
			if (this.m.IsShowingProjectile && this.m.ProjectileType != 0) {
				local flip = !this.m.IsProjectileRotated && _targetEntity.getPos().X > _user.getPos().X;

				if (_user.getTile().getDistanceTo(_targetEntity.getTile()) >= ::Const.Combat.SpawnProjectileMinDist) {
					::Tactical.spawnProjectileEffect(::Const.ProjectileSprite[this.m.ProjectileType], _user.getTile(), _targetEntity.getTile(), 1.0, this.m.ProjectileTimeScale, this.m.IsProjectileRotated, flip);
				}
			}
			this.m.Container.onTargetMissed(this, _targetEntity);

			return false;
		}

		local defenderProperties = _targetEntity.getSkills().buildPropertiesForDefense(_user, this);
		local defense = _targetEntity.getDefense(_user, this, defenderProperties);
		local levelDifference = _targetEntity.getTile().Level - _user.getTile().Level;
		local distanceToTarget = _user.getTile().getDistanceTo(_targetEntity.getTile());
		local toHit = 0;
		local skill = this.m.IsRanged ? properties.RangedSkill * properties.RangedSkillMult : properties.MeleeSkill * properties.MeleeSkillMult;
		local minimumHitChance = ::Legends.Mod.ModSettings.getSetting("MinimumChanceToHit").getValue();
		local maximumHitChance = ::Legends.Mod.ModSettings.getSetting("MaximumChanceToHit").getValue();

		toHit = toHit + skill;
		toHit = toHit - defense;

		if (this.m.IsRanged) {
			toHit = toHit + (distanceToTarget - ::Math.min(this.m.MinRange, this.m.MinRangeForPerTile)) * properties.HitChanceAdditionalWithEachTile * properties.HitChanceWithEachTileMult;
		}

		if (levelDifference < 0) {
			toHit = toHit + ::Const.Combat.LevelDifferenceToHitBonus;
		} else {
			toHit = toHit + ::Const.Combat.LevelDifferenceToHitMalus * levelDifference;
		}

		/*if (!this.m.IsShieldRelevant) {
			local shield = _targetEntity.getItems().getItemAtSlot(::Const.ItemSlot.Offhand);
			if (shield != null && shield.isItemType(::Const.Items.ItemType.Shield)) {
				local shieldBonus = (this.m.IsRanged ? shield.getRangedDefense() : shield.getMeleeDefense()) * (_targetEntity.getCurrentProperties().IsSpecializedInShields ? 1.25 : 1.0);
				toHit = toHit + shieldBonus;
			}
		}*/

		local shieldBonus = 0;
		local shield = _targetEntity.getItems().getItemAtSlot(::Const.ItemSlot.Offhand);
		if (shield != null && !shield.isItemType(::Const.Items.ItemType.Shield)) {
			shield = null;
		}

		if (shield != null && shield.isItemType(::Const.Items.ItemType.Shield)) {
			shieldBonus = (this.m.IsRanged ? shield.getRangedDefense() : shield.getMeleeDefense()) * (_targetEntity.getCurrentProperties().IsSpecializedInShields ? 1.25 : 1.0);
			if (_targetEntity.getSkills().hasEffect(::Legends.Effect.Shieldwall)) {
				shieldBonus = shieldBonus * 2;
			}
		}

		toHit = toHit * properties.TotalAttackToHitMult;
		toHit = toHit + ::Math.max(0, 100 - toHit) * (1.0 - defenderProperties.TotalDefenseToHitMult);

		if (this.m.IsRanged && !_allowDiversion && this.m.IsShowingProjectile) {
			toHit = toHit + properties.HitChanceOnDiversion;
			properties.DamageTotalMult *= properties.DamageTotalOnDiversionMult;
		}

		if (defense > -100 && skill > -100) {
			toHit = ::Math.max(minimumHitChance, ::Math.min(maximumHitChance, toHit));
		}

		_targetEntity.onAttacked(_user);

		if (this.m.IsDoingAttackMove && !_user.isHiddenToPlayer() && !_targetEntity.isHiddenToPlayer()) {
			::Tactical.getShaker().cancel(_user);

			if (this.m.IsDoingForwardMove) {
				::Tactical.getShaker().shake(_user, _targetEntity.getTile(), 5);
			} else {
				local otherDir = _targetEntity.getTile().getDirectionTo(_user.getTile());

				if (_user.getTile().hasNextTile(otherDir)) {
					::Tactical.getShaker().shake(_user, _user.getTile().getNextTile(otherDir), 6);
				}
			}
		}

		if (!_targetEntity.isAbleToDie() && _targetEntity.getHitpoints() == 1) {
			toHit = 0;
		}

		if (!this.isUsingHitchance()) {
			toHit = 100;
		}

		local r = ::Math.rand(1, 100);

		if (("Assets" in ::World) && ::World.Assets != null) {
			if (_user.isPlayerControlled()) {
				r = ::Math.max(1, r - ::Legends.Difficulty.RollBonus[::World.Assets.getCombatDifficulty()]);
			} else if (_targetEntity.isPlayerControlled()) {
				r = ::Math.min(100, r + ::Legends.Difficulty.RollBonus[::World.Assets.getCombatDifficulty()]);
			}
		}

		local isHit = r <= toHit;
		if (defenderProperties.IsEvadingAllAttacks) {
			isHit = false;
		}

		if (!defenderProperties.IsEvadingAllAttacks && !isHit && properties.RerollAttackChance > 0) {
			if (::Math.rand(1, 100) <= properties.RerollAttackChance) {
				::Tactical.EventLog.logEx(::Const.UI.getColorizedEntityName(_user) + " got lucky and rerolled " + this.getName() + ".");
				r = ::Math.rand(1, 100);
				isHit = r <= toHit;
			} else {
				::Tactical.EventLog.logEx(::Const.UI.getColorizedEntityName(_user) + "\' luck didn\'t pan out.");
			}
		}

		if (!_user.isHiddenToPlayer() && !_targetEntity.isHiddenToPlayer()) {
			if (defenderProperties.IsEvadingAllAttacks) {
				::Tactical.EventLog.log(::Const.UI.getColorizedEntityName(_user) + " uses " + this.getName() + " and " + ::Const.UI.getColorizedEntityName(_targetEntity) + " evades the attack");
			} else {
				local rolled = r;
				::Tactical.EventLog.log_newline();

				if (astray) {
					if (this.isUsingHitchance()) {
						if (isHit) {
							::Tactical.EventLog.logEx(::Const.UI.getColorizedEntityName(_user) + " uses " + this.getName() + " and the shot goes astray and hits " + ::Const.UI.getColorizedEntityName(_targetEntity) + " (Chance: " + ::Math.min(maximumHitChance, ::Math.max(minimumHitChance, toHit)) + ", Rolled: " + rolled + ")");
						} else {
							::Tactical.EventLog.logEx(::Const.UI.getColorizedEntityName(_user) + " uses " + this.getName() + " and the shot goes astray and misses " + ::Const.UI.getColorizedEntityName(_targetEntity) + " (Chance: " + ::Math.min(maximumHitChance, ::Math.max(minimumHitChance, toHit)) + ", Rolled: " + rolled + ")");
						}
					} else {
						::Tactical.EventLog.logEx(::Const.UI.getColorizedEntityName(_user) + " uses " + this.getName() + " and the shot goes astray and hits " + ::Const.UI.getColorizedEntityName(_targetEntity));
					}
				} else if (this.isUsingHitchance()) {
					local tumble = ::Legends.Perks.get(_targetEntity, ::Legends.Perk.LegendTumble);
					if (isHit && ::Legends.Perks.has(_targetEntity, ::Legends.Perk.LegendTumble) && tumble.m.CanTeleport) {
						if (::Const.SkillCounter == tumble.m.HitSkillCounter) {
							tumble.m.SequenceHit = true;
						}
						local tumbleDefense = _targetEntity.getTumbleDefense(_user, this, defenderProperties);
						local tumbleToHit = ::Math.max(minimumHitChance, ::Math.min(maximumHitChance, toHit + defense - tumbleDefense));

						r = ::Math.rand(1, 100);
						isHit = r <= tumbleToHit;

						if (!isHit) {
							tumble.validateTeleport();
							::Tactical.EventLog.logEx(::Const.UI.getColorizedEntityName(_user) + " uses " + this.getName() + " and is about to hit (Chance: " + ::Math.min(maximumHitChance, ::Math.max(minimumHitChance, toHit)) + ", Rolled: " + rolled + "), but " + ::Const.UI.getColorizedEntityName(_targetEntity) + " tumbles away! (Chance: " + tumbleToHit + ", Rolled: " + r + ")");
						} else {
							::Tactical.EventLog.logEx(::Const.UI.getColorizedEntityName(_user) + " uses " + this.getName() + " and hits (Chance: " + ::Math.min(maximumHitChance, ::Math.max(minimumHitChance, toHit)) + ", Rolled: " + rolled + ") as " + ::Const.UI.getColorizedEntityName(_targetEntity) + " fumbles the tumble! (Chance: " + tumbleToHit + ", Rolled: " + r + ")");
						}
					} else if (isHit) {
						::Tactical.EventLog.logEx(::Const.UI.getColorizedEntityName(_user) + " uses " + this.getName() + " and hits " + ::Const.UI.getColorizedEntityName(_targetEntity) + " (Chance: " + ::Math.min(maximumHitChance, ::Math.max(minimumHitChance, toHit)) + ", Rolled: " + rolled + ")");
					} else {
						::Tactical.EventLog.logEx(::Const.UI.getColorizedEntityName(_user) + " uses " + this.getName() + " and misses " + ::Const.UI.getColorizedEntityName(_targetEntity) + " (Chance: " + ::Math.min(maximumHitChance, ::Math.max(minimumHitChance, toHit)) + ", Rolled: " + rolled + ")");
					}
				} else {
					::Tactical.EventLog.logEx(::Const.UI.getColorizedEntityName(_user) + " uses " + this.getName() + " and hits " + ::Const.UI.getColorizedEntityName(_targetEntity));
				}
			}
		}

		if (isHit && ::Math.rand(1, 100) <= defenderProperties.RerollDefenseChance) {
			r = ::Math.rand(1, 100);
			isHit = r <= toHit;
			if (!isHit) {
				::Tactical.EventLog.logEx(::Const.UI.getColorizedEntityName(_targetEntity) + " got lucky.");
			} else {
				::Tactical.EventLog.logEx(::Const.UI.getColorizedEntityName(_targetEntity) + " wasn\'t lucky enough.");
			}
		}

		if (isHit) {
			this.getContainer().setBusy(true);
			local info = {
				Skill = this,
				Container = this.getContainer(),
				User = _user,
				TargetEntity = _targetEntity,
				Properties = properties,
				DistanceToTarget = distanceToTarget
			};

			if (this.m.IsShowingProjectile && this.m.ProjectileType != 0 && _user.getTile().getDistanceTo(_targetEntity.getTile()) >= ::Const.Combat.SpawnProjectileMinDist && (!_user.isHiddenToPlayer() || !_targetEntity.isHiddenToPlayer())) {
				local flip = !this.m.IsProjectileRotated && _targetEntity.getPos().X > _user.getPos().X;
				local time = ::Tactical.spawnProjectileEffect(::Const.ProjectileSprite[this.m.ProjectileType], _user.getTile(), _targetEntity.getTile(), 1.0, this.m.ProjectileTimeScale, this.m.IsProjectileRotated, flip);
				::Time.scheduleEvent(::TimeUnit.Virtual, time, this.onScheduledTargetHit, info);

				if (this.m.SoundOnHit.len() != 0) {
					::Time.scheduleEvent(::TimeUnit.Virtual, time + this.m.SoundOnHitDelay, this.onPlayHitSound.bindenv(this), {
						Sound = this.m.SoundOnHit[::Math.rand(0, this.m.SoundOnHit.len() - 1)],
						Pos = _targetEntity.getPos()
					});
				}
			} else {
				if (this.m.SoundOnHit.len() != 0) {
					::Sound.play(this.m.SoundOnHit[::Math.rand(0, this.m.SoundOnHit.len() - 1)], ::Const.Sound.Volume.Skill * this.m.SoundVolume, _targetEntity.getPos());
				}

				if (::Tactical.State.getStrategicProperties() != null && ::Tactical.State.getStrategicProperties().IsArenaMode && toHit <= 15) {
					::Sound.play(::Const.Sound.ArenaShock[::Math.rand(0, ::Const.Sound.ArenaShock.len() - 1)], ::Const.Sound.Volume.Tactical * ::Const.Sound.Volume.Arena);
				}

				this.onScheduledTargetHit(info);
			}

			return true;
		} else {
			local distanceToTarget = _user.getTile().getDistanceTo(_targetEntity.getTile());
			_targetEntity.onMissed(_user, this, this.m.IsShieldRelevant && shield != null && r <= toHit + shieldBonus * 2);
			this.m.Container.onTargetMissed(this, _targetEntity);
			this.m.IsExecutingOffhand = false;
			local prohibitDiversion = false;

			if (_allowDiversion && this.m.IsRanged && !_user.isPlayerControlled() && ::Math.rand(1, 100) <= 25 && distanceToTarget > 2) {
				local targetTile = _targetEntity.getTile();

				for (local i = 0; i < ::Const.Direction.COUNT; i = ++i) {
					if (!targetTile.hasNextTile(i)) {
					} else {
						local tile = targetTile.getNextTile(i);

						if (tile.IsEmpty) {
						} else if (tile.IsOccupiedByActor && tile.getEntity().isAlliedWith(_user)) {
							prohibitDiversion = true;
							break;
						}
					}
				}
			}

			if (_allowDiversion && this.m.IsRanged && !(this.m.IsShieldRelevant && shield != null && r <= toHit + shieldBonus * 2) && !prohibitDiversion && distanceToTarget > 2) {
				this.divertAttack(_user, _targetEntity);
			} else if (this.m.IsShieldRelevant && shield != null && r <= toHit + shieldBonus * 2) {
				local info = {
					Skill = this,
					Container = this.getContainer(),
					User = _user,
					TargetEntity = _targetEntity,
					Properties = properties,
					DistanceToTarget = distanceToTarget,
					Shield = shield
				};

				this.onScheduledTargetHit(info);
			} else {
				if (this.m.SoundOnMiss.len() != 0) {
					::Sound.play(this.m.SoundOnMiss[::Math.rand(0, this.m.SoundOnMiss.len() - 1)], ::Const.Sound.Volume.Skill * this.m.SoundVolume, _targetEntity.getPos());
				}

				if (this.m.IsShowingProjectile && this.m.ProjectileType != 0) {
					local divertTile = _targetEntity.getTile();
					local flip = !this.m.IsProjectileRotated && _targetEntity.getPos().X > _user.getPos().X;

					if (_user.getTile().getDistanceTo(divertTile) >= ::Const.Combat.SpawnProjectileMinDist) {
						::Tactical.spawnProjectileEffect(::Const.ProjectileSprite[this.m.ProjectileType], _user.getTile(), divertTile, 1.0, this.m.ProjectileTimeScale, this.m.IsProjectileRotated, flip);
					}
				}

				if (::Tactical.State.getStrategicProperties() != null && ::Tactical.State.getStrategicProperties().IsArenaMode) {
					if (toHit >= 90 || _targetEntity.getHitpointsPct() <= 0.1) {
						::Sound.play(::Const.Sound.ArenaMiss[::Math.rand(0, ::Const.Sound.ArenaBigMiss.len() - 1)], ::Const.Sound.Volume.Tactical * ::Const.Sound.Volume.Arena);
					} else if (::Math.rand(1, 100) <= 20) {
						::Sound.play(::Const.Sound.ArenaMiss[::Math.rand(0, ::Const.Sound.ArenaMiss.len() - 1)], ::Const.Sound.Volume.Tactical * ::Const.Sound.Volume.Arena);
					}
				}
			}

			return false;
		}
	}

	o.onShieldHitSkills <- function (_skill, _attacker, _shield) {}

	o.onShieldHit = function (_info) {
		local shield = _info.Shield;
		local user = _info.User;
		local targetEntity = _info.TargetEntity;
		local damage = "DamageArmor" in _info ? _info.DamageArmor : this.Const.Combat.BasicShieldDamage;

		if (_info.Skill.m.SoundOnHitShield.len() != 0) {
			this.Sound.play(_info.Skill.m.SoundOnHitShield[this.Math.rand(0, _info.Skill.m.SoundOnHitShield.len() - 1)], this.Const.Sound.Volume.Skill * this.m.SoundVolume, user.getPos());
		}
		local conditionBefore = shield.getCondition();
		shield.applyShieldDamage(this.Math.max(1, damage * 0.1), _info.Skill.m.SoundOnHitShield.len() == 0);

		if (shield.getCondition() == 0) {
			if (!user.isHiddenToPlayer()) {
				this.Tactical.EventLog.logEx(this.Const.UI.getColorizedEntityName(user) + " has destroyed " + this.Const.UI.getColorizedEntityName(targetEntity) + "\'s shield");
			}
		} else {
			if (!user.isHiddenToPlayer()) {
				this.Tactical.EventLog.logEx(this.Const.UI.getColorizedEntityName(user) + " has hit " + this.Const.UI.getColorizedEntityName(targetEntity) + "\'s shield for " + (conditionBefore - shield.getCondition()) + " damage");
			}

			if (!this.Tactical.getNavigator().isTravelling(targetEntity)) {
				this.Tactical.getShaker().shake(targetEntity, user.getTile(), 2, this.Const.Combat.ShakeEffectSplitShieldColor, this.Const.Combat.ShakeEffectSplitShieldHighlight, this.Const.Combat.ShakeEffectSplitShieldFactor, 1.0, [
					"shield_icon"
				], 1.0);
			}
		}

		_info.TargetEntity.getItems().onShieldHit(_info.User, this);
		_info.TargetEntity.m.Skills.onShieldHitSkills(this, _info.User, _info.Shield);
	}

	o.onScheduledTargetHit = function (_info) {
		_info.Container.setBusy(false);

		if (::Legends.S.isEntityNullOrDead(_info.TargetEntity)) {
			return;
		}

		local partHit = ::Math.rand(1, 100);
		local bodyPart = ::Const.BodyPart.Body;
		local bodyPartDamageMult = 1.0;

		if (partHit <= _info.Properties.getHitchance(::Const.BodyPart.Head)) {
			bodyPart = ::Const.BodyPart.Head;
		} else {
			bodyPart = ::Const.BodyPart.Body;
		}

		bodyPartDamageMult = bodyPartDamageMult * _info.Properties.DamageAgainstMult[bodyPart];
		local damageMult = this.m.IsRanged ? _info.Properties.RangedDamageMult : _info.Properties.MeleeDamageMult;
		damageMult = damageMult * _info.Properties.DamageTotalMult;
		local damageRegular = (::Math.rand(_info.Properties.DamageRegularMin, _info.Properties.DamageRegularMax) + _info.DistanceToTarget * _info.Properties.DamageAdditionalWithEachTile) * _info.Properties.DamageRegularMult;
		local damageArmor = (::Math.rand(_info.Properties.DamageRegularMin, _info.Properties.DamageRegularMax) + _info.DistanceToTarget * _info.Properties.DamageAdditionalWithEachTile) * _info.Properties.DamageArmorMult;
		damageArmor = ::Math.max(0, damageArmor + _info.DistanceToTarget * _info.Properties.DamageAdditionalWithEachTile);
		local damageDirect = ::Math.minf(1.0, _info.Properties.DamageDirectMult * (this.m.DirectDamageMult + _info.Properties.DamageDirectAdd + (this.m.IsRanged ? _info.Properties.DamageDirectRangedAdd : _info.Properties.DamageDirectMeleeAdd)));
		local injuries;

		if (this.m.InjuriesOnBody != null && bodyPart == ::Const.BodyPart.Body) {
			if (_info.TargetEntity.getFlags().has("skeleton")) {
				injuries = ::Const.Injury.SkeletonBody;
			} else {
				injuries = this.m.InjuriesOnBody;
			}
		} else if (this.m.InjuriesOnHead != null && bodyPart == ::Const.BodyPart.Head) {
			if (_info.TargetEntity.getFlags().has("skeleton")) {
				injuries = ::Const.Injury.SkeletonHead;
			} else {
				injuries = this.m.InjuriesOnHead;
			}
		}

		local hitInfo = clone ::Const.Tactical.HitInfo;
		damageRegular = damageRegular * damageMult;
		damageArmor = damageArmor * damageMult;
		hitInfo.DamageDirect = damageDirect;
		hitInfo.DamageFatigue = ::Const.Combat.FatigueReceivedPerHit * _info.Properties.FatigueDealtPerHitMult + _info.Properties.FatigueDealtAsPercentOfMaxFatigue * _info.TargetEntity.getFatigueMax();
		hitInfo.DamageMinimum = _info.Properties.DamageMinimum;
		hitInfo.BodyPart = bodyPart;
		hitInfo.BodyDamageMult = bodyPartDamageMult;
		hitInfo.FatalityChanceMult = _info.Properties.FatalityChanceMult;
		hitInfo.Injuries = injuries;
		hitInfo.InjuryThresholdMult = _info.Properties.ThresholdToInflictInjuryMult;
		hitInfo.Tile = _info.TargetEntity.getTile();
		hitInfo.DamageRegular = damageRegular;
		hitInfo.DamageArmor = damageArmor;
		_info.Container.onBeforeTargetHit(_info.Skill, _info.TargetEntity, hitInfo);
		local defenderProperties = _info.TargetEntity.getSkills().buildPropertiesForDefense(_info.User, this); // allows to easily affect this in skills using #onBeingAttacked
		local blockValue = ::Math.floor(defenderProperties.getBlock() * (1.0 - this.m.BlockBypass));

		// an attack whose damage all ignores armor can pierce through Block as well, the more Block the target has the less likely
		if (blockValue > 0 && hitInfo.DamageDirect >= 1.0 && !("Shield" in _info)) {
			local chance = ::Math.max(0, 100 - _info.TargetEntity.getBlock());
			local roll = ::Math.rand(1, 100);
			if (roll <= chance) {
				blockValue = 0;
				if (!::Legends.S.isEntityNullOrDead(_info.User) && !_info.TargetEntity.isHiddenToPlayer()) {
					::Tactical.EventLog.logEx(format("%s\'s %s pierces through the Block of %s (Chance: %u, Rolled: %u)", ::Const.UI.getColorizedEntityName(_info.User), this.getName(), ::Const.UI.getColorizedEntityName(_info.TargetEntity), chance, roll));
				}
			}
		}
		hitInfo.DamageRegular = ::Math.max(::Math.round(hitInfo.DamageRegular) - blockValue, 0);
		hitInfo.DamageArmor = ::Math.max(::Math.round(hitInfo.DamageArmor) - blockValue, 0);

		if (blockValue > 0 && !_info.User.isHiddenToPlayer() && !_info.TargetEntity.isHiddenToPlayer() && !("Shield" in _info)) {
			local message = format("%s blocked %u", ::Const.UI.getColorizedEntityName(_info.TargetEntity), blockValue);
			if (hitInfo.DamageRegular == 0.0 && hitInfo.DamageArmor == 0.0) {
				::Tactical.EventLog.logEx(format("%s fully blocked the attack! (%s)", ::Const.UI.getColorizedEntityName(_info.TargetEntity), message));
			} else {
				::Tactical.EventLog.logEx(message);
			}
		}

		// I'm kind of sure there will be errors so here's an explanation: block works after calculating damage on attacker side and before damage on defender, any further damage is substracted
		// if the entire damage is substracted it'll count as a shield hit but i'm also envisioning that you can gain block without a shield so there's a check below
		// the third param in #onMissed is _dontShake which only happens when the shield is hit
		// you've got a new #onShieldHitSkills which calls the container if you want to add any fancy logic

		if (hitInfo.DamageRegular == 0 && hitInfo.DamageArmor == 0 || "Shield" in _info) {
			local shield = "Shield" in _info ? _info.Shield : _info.TargetEntity.getItems().getItemAtSlot(::Const.ItemSlot.Offhand);
			if (shield != null && !shield.isItemType(::Const.Items.ItemType.Shield)) {
				shield = null;
			}

			if (shield != null && shield.isItemType(::Const.Items.ItemType.Shield)) {
				local info = {
					Skill = this,
					User = _info.User,
					TargetEntity = _info.TargetEntity,
					Shield = shield,
					DamageArmor = damageArmor
				};

				if (this.m.IsShowingProjectile && this.m.ProjectileType != 0) {
					local divertTile = _info.TargetEntity.getTile();
					local flip = !this.m.IsProjectileRotated && _info.TargetEntity.getPos().X > _info.User.getPos().X;
					local time = 0;

					if (_info.User.getTile().getDistanceTo(divertTile) >= ::Const.Combat.SpawnProjectileMinDist) {
						time = ::Tactical.spawnProjectileEffect(::Const.ProjectileSprite[this.m.ProjectileType], _info.User.getTile(), divertTile, 1.0, this.m.ProjectileTimeScale, this.m.IsProjectileRotated, flip);
					}

					::Time.scheduleEvent(::TimeUnit.Virtual, time, this.onShieldHit, info);
				} else {
					this.onShieldHit(info);
				}
				if ("Shield" in _info) {
					return;
				}

				_info.TargetEntity.onMissed(_info.User, this, true);
			} else {
				_info.TargetEntity.onMissed(_info.User, this, false);
			}
			this.m.Container.onTargetMissed(this, _info.TargetEntity);
			this.m.IsExecutingOffhand = false;
			return;
		}

		local pos = _info.TargetEntity.getPos();
		local hasArmorHitSound = _info.TargetEntity.getItems().getAppearance().ImpactSound[bodyPart].len() != 0;
		_info.TargetEntity.onDamageReceived(_info.User, _info.Skill, hitInfo);

		if (hitInfo.DamageInflictedHitpoints >= ::Const.Combat.PlayHitSoundMinDamage) {
			if (this.m.SoundOnHitHitpoints.len() != 0) {
				::Sound.play(this.m.SoundOnHitHitpoints[::Math.rand(0, this.m.SoundOnHitHitpoints.len() - 1)], ::Const.Sound.Volume.Skill * this.m.SoundVolume, pos);
			}
		}

		if (hitInfo.DamageInflictedHitpoints == 0 && hitInfo.DamageInflictedArmor >= ::Const.Combat.PlayHitSoundMinDamage) {
			if (this.m.SoundOnHitArmor.len() != 0) {
				::Sound.play(this.m.SoundOnHitArmor[::Math.rand(0, this.m.SoundOnHitArmor.len() - 1)], ::Const.Sound.Volume.Skill * this.m.SoundVolume, pos);
			}
		}

		if (typeof _info.User == "instance" && _info.User.isNull() || !_info.User.isAlive() || _info.User.isDying()) {
			return;
		}

		_info.Container.onTargetHit(_info.Skill, _info.TargetEntity, hitInfo.BodyPart, hitInfo.DamageInflictedHitpoints, hitInfo.DamageInflictedArmor);
		_info.User.getItems().onDamageDealt(_info.TargetEntity, this, hitInfo);

		if (hitInfo.DamageInflictedHitpoints >= ::Const.Combat.SpawnBloodMinDamage && !_info.Skill.isRanged() && (_info.TargetEntity.getBloodType() == ::Const.BloodType.Red || _info.TargetEntity.getBloodType() == ::Const.BloodType.Dark)) {
			_info.User.addBloodied();
			local item = _info.User.getItems().getItemAtSlot(::Const.ItemSlot.Mainhand);

			if (item != null && item.isItemType(::Const.Items.ItemType.MeleeWeapon)) {
				item.setBloodied(true);
			}
		}
	}

	o.playSound <- function () {
		local sound = this.m.Sound[::Math.rand(0, this.m.Sound.len() - 1)];
		::Sound.play(sound, ::Const.Sound.Volume.Skill, this.getContainer().getActor().getPos());
	}

	local setItem = o.setItem;
	o.setItem = function (_i) {
		setItem(_i);

		if (this.m.Item != null) {
			this.m.IsSerialized = false;
		}
	}

	o.getEffectOwner <- function () {
		return ((!::Legends.S.isEntityNullOrDead(this.m.Actor) && this.m.Actor.isPlacedOnMap()) ? this.m.Actor : this.getContainer().getActor());
	}

	o.onTargetSelected = function (_targetTile) {
		local userTile = this.m.Container.getActor().getTile();
		if (this.m.IsRanged && this.m.IsShowingBlockedTiles && userTile.getDistanceTo(_targetTile) > 1) {
			local blockedTiles = ::Const.Tactical.Common.getBlockedTiles(userTile, _targetTile, this.m.Container.getActor().getFaction(), true);

			foreach (tile in blockedTiles) {
				::Tactical.getHighlighter().addOverlayIcon(::Const.Tactical.Settings.RangedSkillBlockedIcon, tile, tile.Pos.X, tile.Pos.Y);
			}
		}
	}

	o.noDescriptionDefaultTooltip <- function (startID) {
		local ret = [], p = this.factoringOffhand(this.m.Container.buildPropertiesForUse(this, null));
		local damage_regular_min = ::Math.floor(p.DamageRegularMin * p.DamageRegularMult * p.DamageTotalMult * (this.m.IsRanged ? p.RangedDamageMult : p.MeleeDamageMult) * p.DamageTooltipMinMult);
		local damage_regular_max = ::Math.floor(p.DamageRegularMax * p.DamageRegularMult * p.DamageTotalMult * (this.m.IsRanged ? p.RangedDamageMult : p.MeleeDamageMult) * p.DamageTooltipMaxMult);
		local damage_direct_min = ::Math.floor(damage_regular_min * ::Math.minf(1.0, p.DamageDirectMult * (this.m.DirectDamageMult + p.DamageDirectAdd + (this.m.IsRanged ? p.DamageDirectRangedAdd : p.DamageDirectMeleeAdd))));
		local damage_direct_max = ::Math.floor(damage_regular_max * ::Math.minf(1.0, p.DamageDirectMult * (this.m.DirectDamageMult + p.DamageDirectAdd + (this.m.IsRanged ? p.DamageDirectRangedAdd : p.DamageDirectMeleeAdd))));
		local damage_armor_min = ::Math.floor(p.DamageRegularMin * p.DamageArmorMult * p.DamageTotalMult * (this.m.IsRanged ? p.RangedDamageMult : p.MeleeDamageMult) * p.DamageTooltipMinMult);
		local damage_armor_max = ::Math.floor(p.DamageRegularMax * p.DamageArmorMult * p.DamageTotalMult * (this.m.IsRanged ? p.RangedDamageMult : p.MeleeDamageMult) * p.DamageTooltipMaxMult);

		if (this.m.Container.getActor().getSkills().hasTrait(::Legends.Trait.OathOfHonor) && (this.m.IsWeaponSkill && this.m.IsRanged || this.m.IsOffensiveToolSkill)) {
			ret.push({
				id = startID + 4,
				type = "hint",
				icon = "ui/tooltips/warning.png",
				text = "[color=%negative%]Can not be used because this character has taken an oath precluding the use of ranged weapons or tools[/color]"
			});
			return ret;
		}

		local damageParams = [
			["regular_min", damage_regular_min],
			["regular_max", damage_regular_max],
			["direct_min", damage_direct_min],
			["direct_max", damage_direct_max],
			["armor_min", damage_armor_min],
			["armor_max", damage_armor_max],
		];

		if (this.isAttack()) {
			if (this.m.DirectDamageMult == 1.0) {
				ret.push({
					id = startID,
					type = "text",
					icon = "ui/icons/regular_damage.png",
					text = "Inflicts [color=%damage%]%direct_min%[/color] - [color=%damage%]%direct_max%[/color] damage that ignores armor",
					param = damageParams
				});
			} else if (this.m.DirectDamageMult > 0.0) {
				ret.push({
					id = startID + 1,
					type = "text",
					icon = "ui/icons/regular_damage.png",
					text = "Inflicts [color=%damage%]%damage_regular_min%[/color] - [color=%damage%]%regular_max%[/color] damage to hitpoints, of which [color=%damage%]0[/color] - [color=%damage%]%direct_max%[/color] can ignore armor",
					param = damageParams
				});
			} else {
				if (damage_regular_max > 0) {
					ret.push({
						id = startID + 2,
						type = "text",
						icon = "ui/icons/regular_damage.png",
						text = "Inflicts [color=%damage%]%regular_min%[/color] - [color=%damage%]%regular_max%[/color] damage to hitpoints",
						param = damageParams
					});
				}
			}

			if (damage_armor_max > 0) {
				ret.push({
					id = startID + 3,
					type = "text",
					icon = "ui/icons/armor_damage.png",
					text = "Inflicts [color=%damage%]%armor_min%[/color] - [color=%damage%]%armor_max%[/color] damage to armor",
					param = damageParams
				});
			}
		}

		return ret;
	}

	o.onDeserialize = function (_in) {
		this.m.IsNew = _in.readBool();
	}
});
