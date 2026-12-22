this.legend_strafing_run_skill <- this.inherit("scripts/skills/skill", {
	m = {
		PossibleSkills = [
			::Legends.Active.ShootBolt,
			::Legends.Active.ShootStake
		],
	},

	function create() {
		::Legends.Actives.onCreate(this, ::Legends.Active.LegendStrafingRun);
		this.m.Description = "Quickly reposition and fire if your crossbow is loaded.";
		this.m.SoundOnUse = [];
		this.m.ShotSounds <- ::Legends.S.setSounds("sounds/combat/bolt_shot", 3);
		this.m.Type = ::Const.SkillType.Active;
		this.m.Order = ::Const.SkillOrder.OffensiveTargeted + 1;
		this.m.IsSerialized = false;
		this.m.IsActive = true;
		this.m.IsTargeted = true;
		this.m.IsTargetingActor = false;
		this.m.IsVisibleTileNeeded = true;
		this.m.IsStacking = false;
		this.m.IsAttack = false;
		this.m.IsIgnoredAsAOO = true;
		this.m.IsUsingActorPitch = true;
		this.m.ActionPointCost = 6;
		this.m.FatigueCost = 35;
		this.m.MinRange = 2;
		this.m.MaxRange = 3;
		this.m.MaxLevelDifference = 1;
	}

	function getTooltip() {
		local tooltip = this.getDefaultTooltip();

		if (this.getItem().isLoaded()) {
			tooltip.push({
				id = 7,
				type = "text",
				icon = "ui/icons/vision.png",
				text = "After moving, fires at a target in range of [color=%positive%]4[/color] tiles"
			});
		} else {
			tooltip.push({
				id = 7,
				type = "text",
				icon = "ui/tooltips/warning.png",
				text = "[color=%negative%]Must be reloaded else an attack won\'t be executed[/color]"
			});
		}

		local ammo = this.getAmmo();

		if (ammo > 0) {
			tooltip.push({
				id = 8,
				type = "text",
				icon = "ui/icons/ammo.png",
				text = "Has [color=%positive%]%_ammo%[/color] bolts left",
				param = [
					["_ammo", ammo]
				]
			});
		} else {
			tooltip.push({
				id = 8,
				type = "text",
				icon = "ui/tooltips/warning.png",
				text = "[color=%negative%]Needs a non-empty quiver of bolts equipped[/color]"
			});
		}

		if (this.getContainer().hasPerk(::Legends.Perk.LegendBallistics)) {
			tooltip.push({
				id = 6,
				type = "text",
				icon = "ui/icons/direct_damage.png",
				text = "[color=%positive%]+5%[/color] of any damage ignores armor ([color=%positive%]+20%[/color] when attacking a target at distance of 3 tiles or less)"
			});
		}

		if (this.getContainer().getActor().isEngagedInMelee()) {
			tooltip.push({
				id = 9,
				type = "text",
				icon = "ui/tooltips/warning.png",
				text = "[color=%negative%]Can not be used because this character is engaged in melee[/color]"
			});
		}

		return tooltip;
	}

	function getAmmo() {
		local item = this.getContainer().getActor().getItems().getItemAtSlot(::Const.ItemSlot.Ammo);

		if (item == null) {
			return 0;
		}

		if (item.getAmmoType() == ::Const.Items.AmmoType.Bolts) {
			return item.getAmmo();
		}
	}

	function onAfterUpdate(_properties) {
		this.m.FatigueCostMult = 1.0;
		if (_properties.IsSpecializedInCrossbows) {
			this.m.FatigueCostMult = ::Const.Combat.WeaponSpecFatigueMult;
			this.m.ActionPointCost -= 1;
		}
	}

	function isUsable() {
		return this.skill.isUsable() && !this.getContainer().getActor().isEngagedInMelee();
	}

	function onVerifyTarget(_originTile, _targetTile) {
		if (!_targetTile.IsEmpty) {
			return false;
		}

		if (::Math.abs(_targetTile.Level - _originTile.Level) > this.m.MaxLevelDifference) {
			return false;
		}

		local myPos = _originTile.Pos;
		local targetPos = _targetTile.Pos;
		local distance = _originTile.getDistanceTo(_targetTile);
		local Dx = (targetPos.X - myPos.X) / distance;
		local Dy = (targetPos.Y - myPos.Y) / distance;

		for (local i = 0; i < distance; i = ++i) {
			local x = myPos.X + Dx * i;
			local y = myPos.Y + Dy * i;
			local tileCoords = ::Tactical.worldToTile(this.createVec(x, y));
			local tile = ::Tactical.getTile(tileCoords);

			if (!tile.IsOccupiedByActor && !tile.IsEmpty) {
				return false;
			}

			if (tile.hasZoneOfControlOtherThan(this.getContainer().getActor().getAlliedFactions())) {
				return false;
			}

			if (::Math.abs(tile.Level - _originTile.Level) > 1) {
				return false;
			}
		}

		return true;
	}

	function onUse(_user, _targetTile) {
		local tag = {
			Skill = this,
			User = _user,
			OldTile = _user.getTile(),
			TargetTile = _targetTile,
			OnRepelled = this.onRepelled
		};

		if (tag.OldTile.IsVisibleForPlayer || _targetTile.IsVisibleForPlayer) {
			local myPos = _user.getPos();
			local targetPos = _targetTile.Pos;
			local distance = tag.OldTile.getDistanceTo(_targetTile);
			local Dx = (targetPos.X - myPos.X) / distance;
			local Dy = (targetPos.Y - myPos.Y) / distance;

			for (local i = 0; i < distance; i = ++i) {
				local x = myPos.X + Dx * i;
				local y = myPos.Y + Dy * i;
				local tile = ::Tactical.worldToTile(this.createVec(x, y));

				if (::Tactical.isValidTile(tile.X, tile.Y) && ::Const.Tactical.DustParticles.len() != 0) {
					for (local i = 0; i < ::Const.Tactical.DustParticles.len(); i = ++i) {
						::Tactical.spawnParticleEffect(false, ::Const.Tactical.DustParticles[i].Brushes, ::Tactical.getTile(tile), ::Const.Tactical.DustParticles[i].Delay, ::Const.Tactical.DustParticles[i].Quantity * 0.5, ::Const.Tactical.DustParticles[i].LifeTimeQuantity * 0.5, ::Const.Tactical.DustParticles[i].SpawnRate, ::Const.Tactical.DustParticles[i].Stages);
					}
				}
			}
		}

		::Tactical.getNavigator().teleport(_user, _targetTile, this.onTeleportDone.bindenv(this), tag, false, 2.0);
		return true;
	}

	function onRepelled(_tag) {
		::Tactical.getNavigator().teleport(_tag.User, _tag.TargetTile, null, null, false);
	}

	function onTeleportDone(_entity, _tag) {
		local myTile = _entity.getTile();
		local potentialVictims = [];
		local betterThanNothing;
		local ZOC = [];
		local dirToTarget = _tag.OldTile.getDirectionTo(myTile);
		_entity.playSound(::Const.Sound.ActorEvent.Move, 2.0);

		for (local i = 0; i != 6; i = ++i) {
			if (!myTile.hasNextTile(i)) {
			} else {
				local tile = myTile.getNextTile(i);

				if (!tile.IsOccupiedByActor) {
				} else {
					local actor = tile.getEntity();

					if (actor.isAlliedWith(_entity) || actor.getCurrentProperties().IsStunned) {
					} else {
						ZOC.push(actor);

						if (i != dirToTarget && i + 1 != dirToTarget && i - 1 != dirToTarget) {
						} else {
							if (betterThanNothing == null) {
								betterThanNothing = actor;
							}

							if (actor.getCurrentProperties().IsImmuneToStun) {
							} else {
								potentialVictims.push(actor);
							}
						}
					}
				}
			}
		}

		local zoc_fail = false;

		foreach (actor in ZOC) {
			if (actor.onMovementInZoneOfControl(_entity, true)) {
				if (actor.onAttackOfOpportunity(_entity, true)) {
					zoc_fail = true;
					local dir = myTile.getDirectionTo(_tag.OldTile);

					if (myTile.hasNextTile(dir)) {
						local tile = myTile.getNextTile(dir);

						if (tile.IsEmpty && ::Math.abs(tile.Level - myTile.Level) <= 1 && tile.getDistanceTo(actor.getTile()) > 1) {
							if (_entity.isAlive() && !_entity.isDying()) {
								_tag.TargetTile = tile;
								::Time.scheduleEvent(::TimeUnit.Virtual, 50, _tag.OnRepelled, _tag);
							}

							if (_tag.OldTile.IsVisibleForPlayer || myTile.IsVisibleForPlayer) {
								::Tactical.EventLog.log(::Const.UI.getColorizedEntityName(_entity) + " sprints and is repelled");
							}

							return;
						}
					}

					for (local i = 0; i != 6; i = ++i) {
						if (!myTile.hasNextTile(i)) {
						} else {
							local tile = myTile.getNextTile(i);

							if (tile.IsEmpty && ::Math.abs(tile.Level - myTile.Level) <= 1) {
								if (_entity.isAlive() && !_entity.isDying()) {
									_tag.TargetTile = tile;
									::Time.scheduleEvent(::TimeUnit.Virtual, 50, _tag.OnRepelled, _tag);
								}

								if (_tag.OldTile.IsVisibleForPlayer || myTile.IsVisibleForPlayer) {
									::Tactical.EventLog.log(::Const.UI.getColorizedEntityName(_entity) + " sprints and is repelled");
								}

								return;
							}
						}
					}
				}
			}
		}

		if (potentialVictims.len() == 0 && betterThanNothing != null) {
			potentialVictims.push(betterThanNothing);
		}

		if (_tag.OldTile.IsVisibleForPlayer || myTile.IsVisibleForPlayer) {
			::Tactical.EventLog.log(::Const.UI.getColorizedEntityName(_entity) + " sprints");
		}

		if (!this.getItem().isLoaded()) {
			return;
		}

		myTile = _entity.getTile();
		local actors = ::Tactical.Entities.getAllInstancesAsArray(); //Take all actors instead of ones belonging to the user's faction
		local skill = null;
		foreach (possibleSkill in this.m.PossibleSkills) {
			skill = ::Legends.Actives.get(this, possibleSkill);
			if (skill != null) {
				break;
			}
		}
		if (skill == null) {
			return;
		}

		potentialVictims = [];
		foreach (a in actors) {
			if (a.getFaction() == _entity.getFaction()) {
				continue;
			}

			if (a.getFaction() == ::Const.Faction.PlayerAnimals && a.getFaction() == ::Const.Faction.Player) {
				continue;
			}

			if (a.isAlliedWithPlayer()) {
				continue;
			}

			if (myTile.getDistanceTo(a.getTile()) > 4) {
				continue;
			}

			potentialVictims.push(a);
		}

		if (potentialVictims.len() == 0) {
			return;
		}

		local closest = null;
		foreach (victim in potentialVictims) {
			if (closest == null) {
				closest = victim;
			} else if (myTile.getDistanceTo(victim.getTile()) < myTile.getDistanceTo(closest.getTile())) {
				closest = victim;
			}
		}
		if (closest != null) {
			local info = {
				User = _entity,
				Skill = skill,
				TargetTile = closest.getTile()
			};
			local sound = this.m.ShotSounds[::Math.rand(0, this.m.Sound.len() - 1)];
			::Sound.play(sound, ::Const.Sound.Volume.Skill, this.getContainer().getActor().getPos());
			local delay = ::Math.max(::Const.Combat.RiposteDelay, skill.m.Delay);
			::Time.scheduleEvent(::TimeUnit.Virtual, delay, this.onAfterTeleport.bindenv(this), info);
		}
	}

	function onAfterTeleport(_info) {
		local ret = _info.Skill.onUse(_info.User, _info.TargetTile);
		if (_info.User != null && _info.User.isAlive() && !_info.User.isDying()) {
			_info.User.getSkills().update();
			_info.User.setDirty(true);
		}
		return ret;
	}
});
