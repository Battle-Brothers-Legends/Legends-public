::mods_hookExactClass("entity/tactical/actor", function (o) {
	//	while(!("BloodSaturation" in o.m)) o = o[o.SuperName];
	o.m.KillerPercentOnKillOtherActorModifier <- 1.0;
	o.m.KillerFlatOnKillOtherActorModifier <- 0;
	o.m.BloodSaturation = 1.5;
	o.m.DeathBloodAmount = 1.5;
	o.m.BloodPoolScale = 1.25;
	o.m.HealRemainder <- 0.0;
	o.m.RiderID <- "";
	// Follows the [% chance, script|function] convention
	o.m.OnDeathLootTable <- [];
	o.m.HitInfo <- null;
	o.m.IsOffhandFlipped <- false;
	o.m.FatalitySuffered <- null;

	local getTooltip = o.getTooltip;
	o.getTooltip = function (_targetedWithSkill = null) {
		return ::Legends.JimmysTooltips.modTacticalTooltip(getTooltip(_targetedWithSkill), _targetedWithSkill, this);
	};

	o.getBlock <- function () {
		return this.getCurrentProperties().getBlock();
	};

	o.getGender <- function () {
		return -1;
	};

	o.getInitiative = function () {
		return ::Math.round(this.m.CurrentProperties.Initiative * (this.m.CurrentProperties.InitiativeMult >= 0 ? this.m.CurrentProperties.InitiativeMult : 1.0 / this.m.CurrentProperties.InitiativeMult) - this.m.Fatigue * this.m.CurrentProperties.FatigueToInitiativeRate - ::Math.max(0, this.m.BaseProperties.Stamina - this.m.CurrentProperties.Stamina + this.m.CurrentProperties.InitiativeFatigueOffset));
	};

	local setCurrentMovementType = o.setCurrentMovementType;
	o.setCurrentMovementType = function (_t) // to trigger the removal of stances skill upon being moved out of will
	{
		if (_t == ::Const.Tactical.MovementType.Involuntary && !::Tactical.TurnSequenceBar.isActiveEntity(this)) {
			::Const.Tactical.Common.removeStances(this);
		}

		setCurrentMovementType(_t);
	};

	o.querySwitchableItems <- function () {
		local items = [];
		local inv = this.getItems();

		if (inv.isActionAffordable([])) {
			for (local i = 0; i < inv.getUnlockedBagSlots(); i++) {
				local item = inv.getItemAtBagSlot(i);

				if (item == null) {
					continue;
				}

				local slot = item.getSlotType();

				if (slot == ::Const.ItemSlot.None || slot == ::Const.ItemSlot.Bag) {
					continue;
				}

				local currentItem = inv.getItemAtSlot(slot);
				if (item == null) {
					continue;
				}
				if (!item.isChangeableInBattle()) {
					continue;
				}

				if ((item.isItemType(::Const.Items.ItemType.Weapon) || item.isItemType(::Const.Items.ItemType.Tool) || item.isItemType(::Const.Items.ItemType.Shield) || item.isItemType(::Const.Items.ItemType.Accessory) || item.isItemType(::Const.Items.ItemType.Ammo) && item.m.Ammo != 0) && inv.isActionAffordable(currentItem != null ? [currentItem, item] : [item])) {
					items.append(item);
				}
			}
		}

		return items;
	};

	local onActorKilled = o.onActorKilled;
	o.onActorKilled = function (_actor, _tile, _skill) {
		onActorKilled(_actor, _tile, _skill);
		if (this.getFaction() == ::Const.Faction.Player || this.getFaction() == ::Const.Faction.PlayerAnimals) {
			local brothers = ::Tactical.Entities.getInstancesOfFaction(::Const.Faction.Player);
			local xp = _actor.getXPValue();
			local groupXPPerBro = 1;
			if (this.getFaction() == ::Const.Faction.Player) {
				groupXPPerBro = xp * (1.0 - ::Const.XP.XPForKillerPct) / brothers.len();
				local killerXP = ::Math.floor(xp * ::Const.XP.XPForKillerPct);
				::Legends.FavoriteEnemy.recordKill(this, _actor, ::Legends.Player.calculateExperienceOnKill(this, killerXP));
			} else {
				groupXPPerBro = xp / brothers.len();
			}
			foreach (bro in brothers.filter(@(_, _bro) (!_bro.getCurrentProperties().IsAllyXPBlocked))) {
				::Legends.FavoriteEnemy.recordXP(bro, _actor, ::Math.max(1, ::Math.floor(::Legends.Player.calculateExperienceOnKill(bro, groupXPPerBro))));
			}
		}
	};

	local onOtherActorDeath = o.onOtherActorDeath;
	o.onOtherActorDeath = function (_killer, _victim, _skill) {
		if (::Legends.S.isEntityNullOrDead(this)) {
			return;
		}

		if (_killer != null && this.getAlliedFactions().find(_victim.getFaction()) != null) {
			this.m.KillerPercentOnKillOtherActorModifier = _killer.getPercentOnKillOtherActorModifier();
			this.m.KillerFlatOnKillOtherActorModifier = _killer.getFlatOnKillOtherActorModifier();
		}

		// Bloodthirsty
		if (this == _killer && ::Legends.Traits.has(this, ::Legends.Trait.Bloodthirsty) && _victim.m.FatalitySuffered != ::Const.FatalityType.None) {
			this.setHitpoints(::Math.min(this.getHitpointsMax(), this.getHitpoints() + 2));
		}

		// Vengeance
		local vengeance = ::Legends.Perks.get(this, ::Legends.Perk.LegendVengeance);
		if (vengeance != null) {
			vengeance.swearVengeance(this, _victim.getFaction() == this.getFaction());
			vengeance.swearVengeance(this, _victim.getFaction() == ::Const.Faction.PlayerAnimals && this.getFaction() == ::Const.Faction.Player);
		}

		onOtherActorDeath(_killer, _victim, _skill);
		this.m.KillerPercentOnKillOtherActorModifier = 1.0;
		this.m.KillerFlatOnKillOtherActorModifier = 0;
	};

	local checkMorale = o.checkMorale;
	o.checkMorale = function (_change, _difficulty, _type = ::Const.MoraleCheckType.Default, _showIconBeforeMoraleIcon = "", _noNewLine = false) {
		if (this.m.KillerPercentOnKillOtherActorModifier != 1.0) {
			_difficulty = ::Math.floor(_difficulty * this.m.KillerPercentOnKillOtherActorModifier);
		}

		return checkMorale(_change, _difficulty + this.m.KillerFlatOnKillOtherActorModifier, _type, _showIconBeforeMoraleIcon, _noNewLine);
	};

	o.getPercentOnKillOtherActorModifier <- function () {
		return this.getCurrentProperties().PercentOnKillOtherActorModifier;
	};

	o.getFlatOnKillOtherActorModifier <- function () {
		return this.getCurrentProperties().FlatOnKillOtherActorModifier;
	};

	local setMoraleState = o.setMoraleState;
	o.setMoraleState = function (_m) {
		if (this.m.MoraleState == _m) {
			return;
		}

		if (_m == this.Const.MoraleState.Fleeing) {
			::Const.Tactical.Common.removeStances(this);
		}
		setMoraleState(_m);
	};

	o.isStabled <- function () {
		return false;
	};

	local isTurnDone = o.isTurnDone;
	o.isTurnDone = function () {
		if (!::Tactical.getNavigator().isTravelling(this) && this.isPlayerControlled() && !this.m.CurrentProperties.IsStunned && !this.Settings.getGameplaySettings().DontAutoEndTurns) {
			local usableSkill = false;
			foreach (skill in this.m.Skills.queryActives()) {
				if (skill != null && skill.isUsable() && skill.isAffordable()) {
					usableSkill = true;
					break;
				}
			}
			return this.m.IsTurnDone || this.m.IsSkippingTurn || this.m.ActionPoints < ::Const.Movement.AutoEndTurnBelowAP && !this.m.Skills.isBusy() && !usableSkill;
		}
		return isTurnDone();
	};

	o.onMovementFinish = function (_tile) {
		this.m.IsMoving = true;
		this.updateVisibility(_tile, this.m.CurrentProperties.getVision(), this.getFaction());

		if (::Tactical.TurnSequenceBar.getActiveEntity() != null && ::Tactical.TurnSequenceBar.getActiveEntity().getID() != this.getID()) {
			::Tactical.TurnSequenceBar.getActiveEntity().updateVisibilityForFaction();
		}

		this.setZoneOfControl(_tile, this.hasZoneOfControl());

		if (!this.m.IsExertingZoneOfOccupation) {
			_tile.addZoneOfOccupation(this.getFaction());
			this.m.IsExertingZoneOfOccupation = true;
		}

		if (::Const.Tactical.TerrainEffect[_tile.Type].len() > 0 && !this.m.Skills.hasSkill(::Const.Tactical.TerrainEffectID[_tile.Type])) {
			this.m.Skills.add(this.new(::Const.Tactical.TerrainEffect[_tile.Type]));
		}

		if (_tile.IsHidingEntity) {
			this.m.Skills.add(this.new(::Const.Movement.HiddenStatusEffect));
		}

		local numOfEnemiesAdjacentToMe = _tile.getZoneOfControlCountOtherThan(this.getAlliedFactions());

		if (this.m.CurrentMovementType == ::Const.Tactical.MovementType.Default) {
			if (this.m.MoraleState != ::Const.MoraleState.Fleeing) {
				for (local i = 0; i != 6; i = ++i) {
					if (_tile.hasNextTile(i)) {
						local otherTile = _tile.getNextTile(i);
						if (otherTile.IsOccupiedByActor) {
							local otherActor = otherTile.getEntity();
							local numEnemies = otherTile.getZoneOfControlCountOtherThan(otherActor.getAlliedFactions());

							if (otherActor.m.MaxEnemiesThisTurn < numEnemies && !otherActor.isAlliedWith(this) && otherActor.m.CurrentProperties.IsAffectedByMovementMorale) {
								local difficulty = ::Math.maxf(10.0, 50.0 - this.getXPValue() * 0.1);
								otherActor.checkMorale(-1, difficulty);
								otherActor.m.MaxEnemiesThisTurn = numEnemies;
							}
						}
					}
				}
			}
		} else if (this.m.CurrentMovementType == ::Const.Tactical.MovementType.Involuntary) {
			if (this.m.MaxEnemiesThisTurn < numOfEnemiesAdjacentToMe && this.m.CurrentProperties.IsAffectedByMovementMorale) {
				local difficulty = 40.0;
				this.checkMorale(-1, difficulty);
			}
		}

		this.m.CurrentMovementType = ::Const.Tactical.MovementType.Default;
		this.m.MaxEnemiesThisTurn = ::Math.max(1, numOfEnemiesAdjacentToMe);

		if (this.isPlayerControlled() && this.getMoraleState() > ::Const.MoraleState.Breaking && this.getMoraleState() != ::Const.MoraleState.Ignore && (_tile.SquareCoords.X == 0 || _tile.SquareCoords.Y == 0 || _tile.SquareCoords.X == 31 || _tile.SquareCoords.Y == 31)) {
			local change = this.getMoraleState() - ::Const.MoraleState.Breaking;
			this.checkMorale(-change, -1000);
		}

		if (this.m.IsEmittingMovementSounds && ::Const.Tactical.TerrainMovementSound[_tile.Subtype].len() != 0) {
			local sound = ::Const.Tactical.TerrainMovementSound[_tile.Subtype][::Math.rand(0, ::Const.Tactical.TerrainMovementSound[_tile.Subtype].len() - 1)];
			::Sound.play("sounds/" + sound.File, sound.Volume * ::Const.Sound.Volume.TacticalMovement * ::Math.rand(90, 100) * 0.01, this.getPos(), sound.Pitch * ::Math.rand(95, 105) * 0.01);
		}

		this.spawnTerrainDropdownEffect(_tile);

		if (_tile.Properties.Effect != null && _tile.Properties.Effect.IsAppliedOnEnter) {
			_tile.Properties.Effect.Callback(_tile, this);
		}

		this.m.Skills.onMovementFinished();
		this.m.Items.onMovementFinished();
		this.setDirty(true);
		this.m.IsMoving = false;
	};

	local hasRangedWeapon = o.hasRangedWeapon;
	o.hasRangedWeapon = @(_trueRangedOnly = false) this.isAMagician() ? true : hasRangedWeapon(_trueRangedOnly);

	//tbd make this and auras (in effects helper) hookable, perhaps add more spells and could make a special case for behavior's isRangedUnit if using stuff like firefield which requires no ranged skills
	o.isAMagician <- @() this.isArmedWithMagicStaff() && ::Legends.Perks.hasAny(this, ::Legends.Perk.LegendChainLightning, ::Legends.Perk.LegendFirefield, ::Legends.Perk.LegendMagicMissile);

	o.isArmedWithMagicStaff <- function () {
		local item = this.getItems().getItemAtSlot(::Const.ItemSlot.Mainhand);
		return item != null && item.isWeaponType(::Const.Items.WeaponType.MagicStaff);
	};

	o.isArmedWithPoleWeapon <- function () {
		local item = this.m.Items.getItemAtSlot(::Const.ItemSlot.Mainhand);
		return item != null && item.isItemType(::Const.Items.ItemType.MeleeWeapon) && item.m.RangeMax > 1;
	};

	o.equipItem <- function (_item) {
		return this.getItems().equip(_item);
	};

	o.bagItem <- function (_item) {
		return this.getItems().addToBag(_item);
	};

	o.setArmor <- function (_bodyPart, _value) {
		this.m.BaseProperties.Armor[_bodyPart] = _value;
	};

	local onMissed = o.onMissed;
	o.onMissed = function (_attacker, _skill, _dontShake = false) {
		this.onBeforeRiposte(_attacker, _skill);
		onMissed(_attacker, _skill, _dontShake);
	};

	// Check riposte conditions; skill counter condition will stop the vanilla riposte in onMissed automatically
	o.onBeforeRiposte <- function (_attacker, _skill) {
		if (this.m.CurrentProperties.IsRiposting && _attacker != null && !_attacker.isAlliedWith(this) && _attacker.getTile().getDistanceTo(this.getTile()) == 1 && ::Tactical.TurnSequenceBar.getActiveEntity() != null && ::Tactical.TurnSequenceBar.getActiveEntity().getID() == _attacker.getID() && _skill != null && !_skill.isIgnoringRiposte()) {
			local items = this.getItems();
			local mh = items.getItemAtSlot(::Const.ItemSlot.Mainhand);
			local oh = items.getItemAtSlot(::Const.ItemSlot.Offhand);
			local riposte = this.m.Skills.getSkillByID(::Legends.Actives.getID(::Legends.Active.Riposte));
			local riposteItem = riposte != null && !::Legends.S.isNull(riposte.getItem()) ? riposte.getItem().get() : mh;
			local riposteSkill = null;
			local ohRiposteSkill = null;
			if (mh == riposteItem) {
				riposteSkill = ::Legends.Weapons.findPrimaryAttackSkill(this, mh);
				ohRiposteSkill = oh != null && oh.isItemType(::Const.Items.ItemType.Weapon) ? ::Legends.Weapons.findPrimaryAttackSkill(this, oh) : null;
			} else {
				riposteSkill = ::Legends.Weapons.findPrimaryAttackSkill(this, oh);
				ohRiposteSkill = mh != null && mh.isItemType(::Const.Items.ItemType.Weapon) ? ::Legends.Weapons.findPrimaryAttackSkill(this, mh) : null;
			}

			if (riposteSkill == null) {
				return;
			}

			local info = {
				User = this,
				Skill = riposteSkill,
				TargetTile = _attacker.getTile()
			};
			::Time.scheduleEvent(::TimeUnit.Virtual, ::Const.Combat.RiposteDelay, this.onRiposte.bindenv(this), info);

			if (ohRiposteSkill != null && ::Legends.Weapons.isDualWielding(this) && ::Legends.Perks.has(this, ::Legends.Perk.SpecSword)) {
				local ohInfo = {
					User = this,
					Skill = ohRiposteSkill,
					TargetTile = _attacker.getTile()
				};
				::Time.scheduleEvent(::TimeUnit.Virtual, ::Const.Combat.RiposteDelay, this.onOffhandRiposte.bindenv(this), ohInfo);
			}
		}
	};

	o.onOffhandRiposte <- function (_info) {
		if (!::Legends.S.isEntityNullOrDead(_info.User)) {
			_info.Skill.useForFree(_info.TargetTile);
		}
	};

	o.resetPerks <- function () {
		local perks = 0;

		// Get all items that are adding skills to this character and unequip them to remove those skills
		// Necessary, as some items may add perks
		local items = this.getItems().getAllItemsAtSlots([::Const.ItemSlot.Body, ::Const.ItemSlot.Head, ::Const.ItemSlot.Mainhand, ::Const.ItemSlot.Offhand, ::Const.ItemSlot.Accessory]);
		foreach (item in items) {
			this.getItems().unequip(item);
		}

		local skills = this.getSkills();

		foreach (skill in skills.m.Skills) {
			if (!skill.isGarbage() && skill.m.IsSerialized && skill.isType(::Const.SkillType.Perk) && !skill.isType(::Const.SkillType.Racial)) {
				perks += 1;
			}
		}

		perks += this.m.PerkPoints;
		this.logDebug("perks before: " + perks);
		local hasStudent = false;
		local hasGifted = false;

		if (this.getLevel() >= 12 && this.getSkills().hasPerk(::Legends.Perk.Student)) {
			perks = perks - 1;
			hasStudent = true;
		}
		if (this.getSkills().hasPerk(::Legends.Perk.Gifted)) {
			perks = perks - 1;
			hasGifted = true;
		}

		local nonRefundable = [];
		foreach (row in this.getBackground().m.PerkTree) {
			foreach (perk in row) {
				if (!perk.IsRefundable) {
					this.logInfo(perk.ID + " is non refundable");
					nonRefundable.push(perk.ID);
				}
			}
		}

		this.m.PerkPoints = 0;
		this.m.PerkPointsSpent = 0;

		local skillsToRemove = this.getSkills().query(::Const.SkillType.Perk, true).filter(@(_, _skill) (_skill.m.IsSerialized && nonRefundable.find(_skill.getID()) == null));
		foreach (s in skillsToRemove) {
			this.getSkills().removeByID(s.getID());
		}

		perks -= nonRefundable.len();

		this.m.PerkPoints = perks;

		if (hasStudent) {
			this.m.PerkPointsSpent += 1;
			::Legends.Perks.grant(this, ::Legends.Perk.Student);
		}

		if (hasGifted) {
			this.m.PerkPointsSpent += 1;
			::Legends.Perks.grant(this, ::Legends.Perk.Gifted, function (_perk) {
				_perk.m.IsApplied = true;
			}.bindenv(this));
		}

		foreach (item in items) {
			this.getItems().equip(item);
		}
	};

	local setDirty = o.setDirty;
	o.setDirty = function (_value) {
		if (::Legends.S.isEntityNullOrDead(this)) {
			return;
		}

		if (!this.isPlacedOnMap() || ("TurnSequenceBar" in ::Tactical) && ::Tactical.TurnSequenceBar != null) {
			setDirty(_value);
			return;
		}

		this.updateOverlay();
		this.m.ContentID = ::Math.rand() + ::Math.rand();
		this.m.IsDirty = true;
	};

	local onAppearanceChanged = o.onAppearanceChanged;
	o.onAppearanceChanged = function (_appearance, _setDirty = true) {
		if (::Legends.S.isEntityNullOrDead(this)) {
			return;
		}

		foreach (key, id in ::Const.LegendOnAppearanceChangedSprites.Helmet) // for layered helmet
		{
			if (!this.hasSprite(id)) {
				continue;
			}

			if (_appearance[key].len() != 0 && !this.m.IsHidingHelmet) {
				local helmet = this.getSprite(id);
				helmet.setBrush(_appearance[key]);
				helmet.Color = _appearance.HelmetColor;
				helmet.Visible = true;
			} else {
				this.getSprite(id).Visible = false;
			}
		}

		foreach (key, id in ::Const.LegendOnAppearanceChangedSprites.Armor) // for layered armor
		{
			if (!this.hasSprite(id)) {
				continue;
			}

			if (_appearance[key].len() != 0) {
				local helmet = this.getSprite(id);
				helmet.setBrush(_appearance[key]);
				helmet.Visible = true;
			} else {
				this.getSprite(id).Visible = false;
			}
		}

		if (this.hasSprite("permanent_injury_scarred")) {
			this.getSprite("permanent_injury_scarred").Visible = !_appearance.HideHead;
		}

		if (this.hasSprite("permanent_injury_burned")) {
			this.getSprite("permanent_injury_burned").Visible = !_appearance.HideHead;
		}

		onAppearanceChanged(_appearance, _setDirty);

		if (this.hasSprite("armor_upgrade_back_top")) {
			local pauldronBackTop = this.getSprite("armor_upgrade_back_top");
			if (_appearance.ArmorUpgradeFront.len() != 0) {
				// if has front-back upgrade - draw back upgrade over cloak and hide the regular upgrade
				pauldronBackTop.setBrush(_appearance.ArmorUpgradeBack);
				pauldronBackTop.Visible = true;
				this.getSprite("armor_upgrade_back").Visible = false;
			} else {
				pauldronBackTop.Visible = false;
			}
		}

		// Flip the offhand weapon sprite when dual wielding
		if (this.hasSprite("shield_icon")) {
			if (_appearance.Shield.len() != 0 && ::Legends.Weapons.isDualWielding(this)) {
				this.flipOffhandSprite();
				this.m.IsOffhandFlipped = true;
			} else if (this.m.IsOffhandFlipped) {
				//We only want to reset sprite position when it's actually needed
				this.m.IsOffhandFlipped = false;
				local ohSprite = this.getSprite("shield_icon");
				ohSprite.setHorizontalFlipping(!this.isAlliedWithPlayer());
				ohSprite.Scale = 1.0;
				this.setAlwaysApplySpriteOffset(false);
				this.setSpriteOffset("shield_icon", this.createVec(0, 0));
			}
		}
	};

	local addDefaultStatusSprites = o.addDefaultStatusSprites;
	o.addDefaultStatusSprites = function () {
		addDefaultStatusSprites();
		foreach (sprite in ::Legends.SkillVisuals.Sprites) {
			this.addSprite(sprite).Visible = false;
		}
	};

	local onFactionChanged = o.onFactionChanged;
	o.onFactionChanged = function () {
		onFactionChanged();
		foreach (sprite in ::Legends.SkillVisuals.Sprites) {
			if (this.hasSprite(sprite)) {
				this.getSprite(sprite).setHorizontalFlipping(!this.isAlliedWithPlayer());
			}
		}
		if (this.hasSprite("shield_icon") && ::Legends.Weapons.isDualWielding(this)) {
			this.flipOffhandSprite();
		}
	};

	o.flipOffhandSprite <- function () {
		this.setAlwaysApplySpriteOffset(true);
		local flip = !this.isAlliedWithPlayer();
		local ohSprite = this.getSprite("shield_icon");
		ohSprite.setHorizontalFlipping(!flip);
		/*local oh = this.getItems().getItemAtSlot(::Const.ItemSlot.Offhand);
		if (oh != null && oh.isItemType(::Const.Items.ItemType.TwoHanded)) {
			// WIP, not sure if dual-wielding two handed weapons will stay
			ohSprite.Scale = 0.80;
			this.setSpriteOffset("shield_icon", this.createVec(flip ? -10 : 10, 0));
		} else {*/
		ohSprite.Scale = 1.0;
		this.setSpriteOffset("shield_icon", this.createVec(flip ? -40 : 40, 0));
		//}
	};

	local setHitpoints = o.setHitpoints;
	o.setHitpoints = function (_h) {
		local healGoal = _h + this.m.HealRemainder;
		local healTick = ::Math.floor(healGoal);
		this.m.HealRemainder = healGoal - healTick;
		setHitpoints(healTick);
	};

	o.removeArmorUpgrade <- function (_slot, _item) {
		local armor = this.getItems().getItemAtSlot(_slot);
		if (armor == null) {
			return null;
		}

		return armor.removeUpgrade(_item);
	};

	o.setTarget <- function (_entity) {
		if (this.m.AIAgent == null) {
			return;
		}

		this.m.AIAgent.setPriorityTarget(_entity);
	};

	local makeMiniboss = o.makeMiniboss;
	o.makeMiniboss = function () {
		local ret = makeMiniboss();
		if (ret) {
			::Legends.Perks.grant(this, ::Legends.Perk.LegendClarity); // champions can't be taunted anymore :3
			this.m.OnDeathLootTable.extend([
				[5, "scripts/items/misc/legend_masterwork_fabric"],
				[5, "scripts/items/misc/legend_masterwork_metal"],
				[5, "scripts/items/misc/legend_masterwork_tools"]
			]);
			::Legends.Champions.onMadeChampion(this);
		}
		return ret;
	};

	local isReallyKilled = o.isReallyKilled;
	o.isReallyKilled = function (_fatalityType) {
		local ret = isReallyKilled(_fatalityType);
		//if (!ret) TherianthropeInfection(_killer);
		return ret;
	};

	local getSurroundedCount = o.getSurroundedCount;
	o.getSurroundedCount = function () {
		return !this.isPlacedOnMap() ? 0 : getSurroundedCount();
	};

	o.setBrushAlpha <- function (level) {}

	local onDamageReceived = o.onDamageReceived;
	o.onDamageReceived = function (_attacker, _skill, _hitInfo) {
		this.m.HitInfo <- _hitInfo; // live reference hitinfo so the correct value is retrieved when vanilla onDamageReceived calls kill
		_hitInfo.BodyDamageMultBeforeSteelBrow = _hitInfo.BodyDamageMult;
		local ret = onDamageReceived(_attacker, _skill, _hitInfo);
		return ret;
	};

	local getLootForTile = o.getLootForTile;
	o.getLootForTile = function (_killer, _loot) {
		if (!(_killer == null || _killer.getFaction() == ::Const.Faction.Player || _killer.getFaction() == ::Const.Faction.PlayerAnimals)) {
			return getLootForTile(_killer, _loot);
		}

		if (this.m.IsMiniboss) {
			local essence = ::Legends.Essence.createFor(this);
			if (essence != null) {
				_loot.push(essence);
			}
		}

		foreach (entry in this.m.OnDeathLootTable) {
			if (entry == null) {
				continue;
			}
			if (entry[0] == 0) {
				// no division by zero!
				::logError("division by zero, skipping " + entry[1]);
				continue;
			}
			local chance = entry[0];
			if (chance < 0.005) {
				chance = 0.005; // limited by 16 bit rand
			}
			if (chance > 100) {
				chance = 100;
			}
			if (chance < 10 ? ::Math.rand(1, ::Math.round(100 / chance)) == 1 : Math.rand(1, 100) <= ::Math.round(chance)) {
				if (typeof(entry[1]) == "function") {
					_loot.push(entry[1]());
				} else {
					local item = ::new(entry[1]);
					if (item.isItemType(::Const.Items.ItemType.Food)) {
						item.randomizeAmount();
						item.randomizeBestBefore();
					}
					_loot.push(item);
				}
			}
		}

		return getLootForTile(_killer, _loot);
	};

	local onMovementStart = o.onMovementStart;
	o.onMovementStart = function (_tile, _numTiles) {
		local oldID = ::Const.Movement.HiddenStatusEffectID;
		::Const.Movement.HiddenStatusEffectID = "effects.lol_nothing"; //necro encouraged this
		onMovementStart(_tile, _numTiles);
		::Const.Movement.HiddenStatusEffectID = oldID;
	};

	local kill = o.kill;
	o.kill = function (_killer = null, _skill = null, _fatalityType = ::Const.FatalityType.None, _silent = false) {
		if (!this.isHiddenToPlayer() && this.m.HitInfo) {
			::Tactical.EventLog.logEx(::Const.UI.getColorizedEntityName(this) + "\'s " + ::Const.Strings.BodyPartName[this.m.HitInfo.BodyPart] + " is hit for [b]" + ::Math.floor(this.m.HitInfo.DamageInflictedHitpoints) + "[/b] damage");
		}

		this.m.HitInfo = null; // yeet hit info that was saved earlier
		if (this.getFlags().has("tail")) {
			// ignore killer when is tail
			kill(null, _skill, _fatalityType, _silent);
		} else {
			if (this.isAlive() && this.m.IsMiniboss && !::Tactical.State.isScenarioMode() && !::Legends.S.isEntityNullOrDead(_killer) && _killer.isPlayerControlled()) {
				if ((::Tactical.State.getStrategicProperties() == null || !::Tactical.State.getStrategicProperties().IsArenaMode) && ::World.Assets.m.ProfessionEffect.LegendBlackBook > 0) {
					::World.Assets.addMoney(::Math.floor(this.getXPValue() * ::World.Assets.m.ProfessionEffect.LegendBlackBook));
				}
			}
			kill(_killer, _skill, _fatalityType, _silent);
		}
	};

	local onDeath = o.onDeath;
	o.onDeath = function (_killer, _skill, _tile, _fatalityType) {
		this.m.FatalitySuffered = _fatalityType;
		if (this.getFlags().has("tail")) {
			// ignore killer when is tail
			onDeath(null, _skill, _tile, _fatalityType);
		} else {
			onDeath(_killer, _skill, _tile, _fatalityType);
		}
	};

	o.getTumbleDefense <- function (_attackingEntity, _skill, _properties) {
		local malus = 0;
		local d = 0;
		local shieldRangedDefense = 0;
		local shieldMeleeDefense = 0;

		if (!this.m.CurrentProperties.IsImmuneToSurrounding) {
			malus = _attackingEntity != null ? ::Math.max(0, _attackingEntity.getCurrentProperties().SurroundedBonus * _attackingEntity.getCurrentProperties().SurroundedBonusMult - this.getCurrentProperties().SurroundedDefense) * this.getSurroundedCount() : ::Math.max(0, 5 - this.getCurrentProperties().SurroundedDefense) * this.getSurroundedCount();
		}

		local shield = this.getItems().getItemAtSlot(::Const.ItemSlot.Offhand);

		if (shield != null && shield.isItemType(::Const.Items.ItemType.Shield)) {
			shieldMeleeDefense = shield.getMeleeDefense() * (this.m.CurrentProperties.IsSpecializedInShields ? 1.25 : 1.0);
			shieldRangedDefense = shield.getRangedDefense() * (this.m.CurrentProperties.IsSpecializedInShields ? 1.25 : 1.0);
		}

		if (!_skill.isRanged()) {
			d = _properties.getRangedDefense();
			if (!_skill.isShieldRelevant()) {
				d -= shieldRangedDefense;
			}
		} else {
			d = _properties.getMeleeDefense();
			if (!_skill.isShieldRelevant()) {
				d -= shieldMeleeDefense;
			}
		}

		if (d > ::Const.Tactical.Settings.AttributeDefenseSoftCap) {
			local e = d - ::Const.Tactical.Settings.AttributeDefenseSoftCap;
			d = ::Const.Tactical.Settings.AttributeDefenseSoftCap + e * 0.5;
		}

		if (_skill.isRanged()) {
			d -= malus;
		}

		return d;
	};

	o.isEngagedInMelee <- @() ::Tactical.isActive() && this.isPlacedOnMap() && this.getTile().hasZoneOfControlOtherThan(this.getAlliedFactions());

	o.getOpponentsInRange <- function (_maxRange, _minRange = 1) {
		if (!::Tactical.isActive() || !this.isPlacedOnMap()) {
			return 0;
		}
		local result = {
			Opponents = 0
		}
		::Tactical.queryActorsInRange(this.getTile(), _minRange, _maxRange, @(_actor, _tag) (!_actor.isAlliedWithPlayer()) ? _tag.Opponents++ : "", result);
		return result.Opponents;
	};

	o.isMainhandFree <- @() this.getItems().getItemAtSlot(::Const.ItemSlot.Mainhand) == null || ::Legends.Effects.has(this, ::Legends.Effect.Disarmed);

	o.isOffhandFree <- function () {
		local hasBothHands = this.getSkills().getSkillByID("injury.missing_hand") == null || ::Legends.Traits.get(this, ::Legends.Trait.LegendProstheticHand) != null;
		local offhand = this.getItems().getItemAtSlot(::Const.ItemSlot.Offhand);
		return hasBothHands && !this.getItems().hasBlockedSlot(::Const.ItemSlot.Offhand) && (offhand == null || ("AllowsOffhandActions" in offhand.m && offhand.allowsOffhandActions()));
	};

	o.canDoubleGrip <- @() this.isOffhandFree() && !this.isMainhandFree() && this.getItems().getItemAtSlot(::Const.ItemSlot.Mainhand).isDoubleGrippable();

	// Fixed vanilla onRender bug with rising/sinking entities
	local onRender = o.onRender;
	o.onRender = function () {
		onRender();

		if (this.m.IsRaising || this.m.IsSinking) {
			this.setRenderCallbackEnabled(true);
		}
	};

	local onPlacedOnMap = o.onPlacedOnMap;
	o.onPlacedOnMap = function () {
		onPlacedOnMap();
		local properties = this.getBaseProperties();

		if (properties.IsAffectedByNight && !::World.getTime().IsDaytime && !::Legends.Effects.has(this, ::Legends.Effect.Night)) {
			::Legends.Effects.grant(this, ::Legends.Effect.Night);
		}

		if (properties.IsAffectedByRain && ::Tactical.Entities.m.IsLegendRaining && !::Legends.Effects.has(this, ::Legends.Effect.LegendRain)) {
			::Legends.Effects.grant(this, ::Legends.Effect.LegendRain);
		}
	};

	o.setRiderID <- function (_id) {
		if (_id == null) {
			_id = "";
		}
		this.m.RiderID = _id;
	};

	o.getRiderID <- function () {
		return this.m.RiderID;
	};

	o.getRider <- function () {
		return null;
	};

	// o.getCompanyID <- function()
	// {
	// 	return -1;
	// }

	o.TherianthropeInfection <- function (_killer) {};

	local onSerialize = o.onSerialize;
	o.onSerialize = function (_out) {
		onSerialize(_out);
		_out.writeString(this.m.RiderID);
	};

	local onDeserialize = o.onDeserialize;
	o.onDeserialize = function (_in) {
		onDeserialize(_in);
		this.m.RiderID = _in.readString();
	};
});
