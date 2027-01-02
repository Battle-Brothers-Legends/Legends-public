::mods_hookNewObject("entity/tactical/tactical_entity_manager", function (o) {
	o.m.IsLegendRaining <- false;

	o.spawn = function (_properties) {
		if (::World.State.getCombatSeed() != 0) {
			::Math.seedRandom(::World.State.getCombatSeed());
		}

		::Time.setRound(0);
		::World.Assets.updateFormation();
		local all_players = _properties.IsUsingSetPlayers ? _properties.Players : ::World.getPlayerRoster().getAll();

		foreach (e in _properties.TemporaryEnemies) {
			if (e > 2) {
				::World.FactionManager.getFaction(e).setIsTemporaryEnemy(true);
			}
		}

		local frontline = [];
		local reserves = [];

		foreach (p in all_players) {
			if (p.getPlaceInFormation() > 26) {
				continue;
			}

			if (!p.isInReserves()) {
				frontline.push(p);
			} else {
				reserves.push(p);
			}
		}

		foreach (r in reserves) {
			if (::World.State.getBrothersInFrontline() != 0 || ::World.Assets.getBrothersMaxInCombat() <= frontline.len()) //Removed: _properties.IsPlayerInitiated && from this line, which should fix the issue where bro tagged as 'reserve' always get pulled into defensive battles
			{
				break;
			}

			frontline.push(r);
		}

		foreach (f in frontline) {
			local items = f.getItems().getAllItemsAtSlot(::Const.ItemSlot.Bag);

			foreach (item in items) {
				if ("setLoaded" in item && !f.getSkills().hasPerk(::Legends.Perk.LegendPrepared)) {
					item.setLoaded(false);
				}
			}
		}

		if (::World.State.isUsingGuests() && ::World.getGuestRoster().getSize() != 0) {
			frontline.extend(::World.getGuestRoster().getAll());
		}

		if (_properties.BeforeDeploymentCallback != null) {
			_properties.BeforeDeploymentCallback();
		}

		local isPlayerInitiated = _properties.IsPlayerInitiated;

		if (_properties.PlayerDeploymentType == ::Const.Tactical.DeploymentType.Auto) {
			if (::World.State.getEscortedEntity() != null && !::World.State.getEscortedEntity().isNull()) {
				_properties.PlayerDeploymentType = ::Const.Tactical.DeploymentType.Line;
			} else if (_properties.LocationTemplate != null && _properties.LocationTemplate.Fortification != ::Const.Tactical.FortificationType.None && !_properties.LocationTemplate.ForceLineBattle) {
				_properties.PlayerDeploymentType = ::Const.Tactical.DeploymentType.LineBack;
			} else if ((::Const.World.TerrainTypeLineBattle[_properties.Tile.Type] || _properties.IsAttackingLocation || isPlayerInitiated) && !_properties.InCombatAlready) {
				_properties.PlayerDeploymentType = ::Const.Tactical.DeploymentType.Line;
			} else if (!_properties.InCombatAlready) {
				_properties.PlayerDeploymentType = ::Const.Tactical.DeploymentType.Center;
			} else {
				_properties.PlayerDeploymentType = ::Const.Tactical.DeploymentType.LineBack;
			}
		}

		_properties.Entities.sort(this.onFactionCompare);
		local ai_entities = [];

		foreach (e in _properties.Entities) {
			if (ai_entities.len() == 0 || ai_entities[ai_entities.len() - 1].Faction != e.Faction) {
				local f = {
					Faction = e.Faction,
					IsAlliedWithPlayer = ::World.FactionManager.isAlliedWithPlayer(e.Faction),
					IsOwningLocation = false,
					DeploymentType = _properties.EnemyDeploymentType,
					Entities = []
				};
				ai_entities.push(f);

				if (_properties.LocationTemplate != null && ::World.FactionManager.isAllied(f.Faction, _properties.LocationTemplate.OwnedByFaction)) {
					f.IsOwningLocation = true;
				}

				if (f.DeploymentType == ::Const.Tactical.DeploymentType.Auto) {
					if (::World.State.getEscortedEntity() != null && !::World.State.getEscortedEntity().isNull()) {
						f.DeploymentType = ::Const.Tactical.DeploymentType.Line;
					} else if (f.IsAlliedWithPlayer && !_properties.InCombatAlready) {
						f.DeploymentType = _properties.PlayerDeploymentType;
					} else if (_properties.LocationTemplate != null && _properties.LocationTemplate.Fortification != ::Const.Tactical.FortificationType.None && !::World.FactionManager.isAllied(f.Faction, _properties.LocationTemplate.OwnedByFaction) && !_properties.LocationTemplate.ForceLineBattle) {
						f.DeploymentType = ::Const.Tactical.DeploymentType.LineBack;
					} else if (_properties.LocationTemplate != null && _properties.LocationTemplate.Fortification != ::Const.Tactical.FortificationType.None && ::World.FactionManager.isAllied(f.Faction, _properties.LocationTemplate.OwnedByFaction) && !_properties.LocationTemplate.ForceLineBattle) {
						f.DeploymentType = ::Const.Tactical.DeploymentType.Camp;
					} else if (_properties.LocationTemplate != null && (_properties.LocationTemplate.Fortification == ::Const.Tactical.FortificationType.None || _properties.LocationTemplate.ForceLineBattle)) {
						f.DeploymentType = ::Const.Tactical.DeploymentType.Line;
					} else if (::Const.World.TerrainTypeLineBattle[_properties.Tile.Type] || _properties.IsAttackingLocation || isPlayerInitiated || _properties.InCombatAlready) {
						f.DeploymentType = ::Const.Tactical.DeploymentType.Line;
					} else {
						f.DeploymentType = ::Const.Tactical.DeploymentType.Circle;
					}
				}
			}

			ai_entities[ai_entities.len() - 1].Entities.push(e);
		}

		ai_entities.sort(function (_a, _b) {
			if (_a.IsOwningLocation && !_b.IsOwningLocation) {
				return -1;
			} else if (!_a.IsOwningLocation && _b.IsOwningLocation) {
				return 1;
			}

			return 0;
		});
		local hasCampDeployment = false;

		foreach (ai in ai_entities) {
			if (ai.DeploymentType == ::Const.Tactical.DeploymentType.Camp) {
				hasCampDeployment = true;
				break;
			}
		}

		local shiftX = _properties.LocationTemplate != null ? _properties.LocationTemplate.ShiftX : 0;
		local shiftY = _properties.LocationTemplate != null ? _properties.LocationTemplate.ShiftY : 0;

		switch (_properties.PlayerDeploymentType) {
			case ::Const.Tactical.DeploymentType.Line:
				this.placePlayersInFormation(frontline);
				break;

			case ::Const.Tactical.DeploymentType.LineBack:
				if (_properties.InCombatAlready) {
					this.placePlayersInFormation(frontline, -10);
				} else {
					this.placePlayersInFormation(frontline, -10 + shiftX);
				}

				break;

			case ::Const.Tactical.DeploymentType.LineCenter:
				this.placePlayersInFormation(frontline, 3 + shiftX);
				break;

			case ::Const.Tactical.DeploymentType.LineForward:
				this.placePlayersInFormation(frontline, 8 + shiftX);
				break;

			case ::Const.Tactical.DeploymentType.Arena:
				this.placePlayersInFormation(frontline, -4, -3);
				break;

			case ::Const.Tactical.DeploymentType.Center:
				this.placePlayersAtCenter(frontline);
				break;

			case ::Const.Tactical.DeploymentType.Edge:
				this.placePlayersAtBorder(frontline);
				break;

			case ::Const.Tactical.DeploymentType.Random:
			case ::Const.Tactical.DeploymentType.Circle:
				this.placePlayersInCircle(frontline);
				break;

			case ::Const.Tactical.DeploymentType.Custom:
				if (_properties.PlayerDeploymentWithFrontlineCallback != null) {
					_properties.PlayerDeploymentWithFrontlineCallback(frontline);
				} else if (_properties.PlayerDeploymentCallback != null) {
					_properties.PlayerDeploymentCallback();
				}

				break;
		}

		local factionsNotAlliedWithPlayer = hasCampDeployment || _properties.InCombatAlready && ai_entities.len() <= 2 ? 1 : 0;
		local lastFaction = 99;

		foreach (_, f in ai_entities) {
			if ((!f.IsAlliedWithPlayer || _properties.InCombatAlready) && f.DeploymentType != ::Const.Tactical.DeploymentType.Camp && (lastFaction == 99 || !::World.FactionManager.isAllied(lastFaction, f.Faction))) {
				factionsNotAlliedWithPlayer = ++factionsNotAlliedWithPlayer;
			}

			if (factionsNotAlliedWithPlayer > 3) {
				continue;
			}

			local n = f.IsAlliedWithPlayer && !_properties.InCombatAlready ? 0 : factionsNotAlliedWithPlayer;
			lastFaction = f.Faction;

			switch (f.DeploymentType) {
				case ::Const.Tactical.DeploymentType.Line:
					if (_properties.InCombatAlready) {
						if (n == 1) {
							this.spawnEntitiesInFormation(f.Entities, n, -5, 0);
						} else {
							this.spawnEntitiesInFormation(f.Entities, n, 0, 7);
						}
					} else {
						this.spawnEntitiesInFormation(f.Entities, n);
					}

					break;

				case ::Const.Tactical.DeploymentType.Camp:
					this.spawnEntitiesAtCamp(f.Entities, shiftX, shiftY);
					break;

				case ::Const.Tactical.DeploymentType.LineBack:
					if (f.IsAlliedWithPlayer && _properties.PlayerDeploymentType == ::Const.Tactical.DeploymentType.LineForward) {
						this.spawnEntitiesInFormation(f.Entities, n, 8 + shiftX);
					} else if (f.IsAlliedWithPlayer && _properties.PlayerDeploymentType == ::Const.Tactical.DeploymentType.LineCenter) {
						this.spawnEntitiesInFormation(f.Entities, n, 3 + shiftX);
					} else if (!f.IsAlliedWithPlayer && _properties.PlayerDeploymentType == ::Const.Tactical.DeploymentType.LineForward) {
						this.spawnEntitiesInFormation(f.Entities, n, -10 - shiftX);
					} else {
						this.spawnEntitiesInFormation(f.Entities, n, -10 + shiftX);
					}

					break;

				case ::Const.Tactical.DeploymentType.LineCenter:
					if (f.IsAlliedWithPlayer && _properties.PlayerDeploymentType == ::Const.Tactical.DeploymentType.LineForward) {
						this.spawnEntitiesInFormation(f.Entities, n, 8 + shiftX);
					} else if (!f.IsAlliedWithPlayer && _properties.PlayerDeploymentType == ::Const.Tactical.DeploymentType.LineForward) {
						this.spawnEntitiesInFormation(f.Entities, n, 3 - shiftX);
					} else {
						this.spawnEntitiesInFormation(f.Entities, n, 3 + shiftX);
					}
					break;

				case ::Const.Tactical.DeploymentType.Arena:
					this.spawnEntitiesInFormation(f.Entities, n, 3, -3);
					break;

				case ::Const.Tactical.DeploymentType.Center:
					this.spawnEntitiesAtCenter(f.Entities);
					break;

				case ::Const.Tactical.DeploymentType.Random:
					this.spawnEntitiesRandomly(f.Entities);
					break;

				case ::Const.Tactical.DeploymentType.Circle:
					this.spawnEntitiesInCircle(f.Entities);
					break;

				case ::Const.Tactical.DeploymentType.CircleDistant:
					this.spawnEntitiesInCircleDistant(f.Entities);
					break;
			}
		}

		if (_properties.EnemyDeploymentCallback != null) {
			_properties.EnemyDeploymentCallback();
		}

		this.m.IsLineVSLine = _properties.PlayerDeploymentType == ::Const.Tactical.DeploymentType.Line && _properties.EnemyDeploymentType == ::Const.Tactical.DeploymentType.Line;

		if (!::Tactical.State.isScenarioMode() && !_properties.IsPlayerInitiated && !_properties.InCombatAlready) {
			foreach (i, s in this.m.Strategies) {
				if (!::World.FactionManager.isAllied(::Const.Faction.Player, i)) {
					s.setIsAttackingOnWorldmap(true);
				}
			}
		}

		if (this.m.IsLineVSLine && !::Tactical.State.isScenarioMode()) {
			local friendlyRanged = false, enemyRanged = false;
			for (local i = ::Const.Faction.Player; i != this.m.Instances.len(); i = ++i) {
				if (this.m.Instances[i].len() == 0) {
					continue; // most factions are empty
				}
				local friendly = i == ::Const.Faction.Player || ::World.FactionManager.isAlliedWithPlayer(i);
				if (!(friendly ? friendlyRanged : enemyRanged)) {
					foreach (e in this.m.Instances[i]) {
						if (e.isArmedWithRangedWeapon()) {
							if (friendly) {
								friendlyRanged = true;
							} else {
								enemyRanged = true;
							}
							break;
						}
					}
				}
			}

			if (friendlyRanged || enemyRanged) {
				for (local i = ::Const.Faction.Player; i != this.m.Instances.len(); i = ++i) {
					if (this.m.Instances[i].len() == 0) {
						continue; // most factions are empty
					}
					local faction = ::World.FactionManager.getFaction(i);
					local factionType = faction != null ? faction.getType() : ::Const.FactionType.Player;
					if (factionType == ::Const.FactionType.Zombies || factionType == ::Const.FactionType.Orcs) {
						continue; // zombies are too dumb. orcs are too confident
					} else if (factionType == ::Const.FactionType.Bandits) {
						local hasLeader = false; // bandits are too undisciplined unless there's a leader
						foreach (e in this.m.Instances[i]) if (e.getType() == ::Const.EntityType.BanditLeader) {
							hasLeader = true;
							break;
						}
						if (!hasLeader) {
							continue;
						}
					}
				}
			}
		}

		if (_properties.AfterDeploymentCallback != null) {
			_properties.AfterDeploymentCallback();
		}

		if (_properties.IsAutoAssigningBases) {
			this.assignBases();
		}

		this.makeEnemiesKnownToAI(_properties.InCombatAlready);

		if (::World.Assets.getOrigin().getID() == "scenario.manhunters") {
			local roster = ::World.getPlayerRoster().getAll();
			local slaves = 0;
			local nonSlaves = 0;

			foreach (bro in roster) {
				if (!bro.isPlacedOnMap()) {
					continue;
				}

				if (::Legends.Backgrounds.has(bro, ::Legends.Background.Slave)) {
					slaves++;
				} else {
					nonSlaves++;
				}
			}

			if (slaves <= nonSlaves) {
				foreach (bro in roster) {
					if (!bro.isPlacedOnMap()) {
						continue;
					}

					if (!::Legends.Backgrounds.has(bro, ::Legends.Background.Slave)) {
						bro.worsenMood(::Const.MoodChange.TooFewSlavesInBattle, "Too few indebted in battle");
					}
				}
			}
		}

		foreach (player in this.m.Instances[::Const.Faction.Player]) {
			player.onCombatStart();
		}

		foreach (actor in this.getAllInstancesAsArray()) {
			::Legends.Effects.applyAuras(actor);
		}

		::Math.seedRandom(::Time.getRealTime());
	};

	o.placePlayersAtCenter = function (_players) {
		foreach (e in _players) {
			local tile = null;

			for (local radius = 2; tile == null && radius <= 10; radius = ++radius) {
				local candidates = [];

				for (local x = 16 - radius; x <= 16 + radius; x = ++x) {
					for (local y = 16 - radius; y <= 16 + radius; y = ++y) {
						local t = ::Tactical.getTileSquare(x, y);

						if (t.IsEmpty && !this.isTileIsolated(t)) {
							candidates.push(t);
						}
					}
				}

				if (candidates.len() != 0) {
					tile = ::Legends.Array.rand(candidates);
				}
			}

			if (tile == null) {
				::logError("placePlayersAtCenter: no free tile for " + e.getName());
				continue;
			}

			::Tactical.addEntityToMap(e, tile.Coords.X, tile.Coords.Y);

			if (!::World.getTime().IsDaytime && e.getBaseProperties().IsAffectedByNight) {
				::Legends.Effects.grant(e, ::Legends.Effect.Night);
			}

			if (::Tactical.getWeather().IsRaining && e.getBaseProperties().IsAffectedByRain) {
				::Legends.Effects.grant(e, ::Legends.Effect.LegendRain);
			}
		}
	}

	o.placePlayersAtBorder = function (_players) {
		for (local x = 9; x <= 23; x = ++x) {
			for (local y = 2; y <= 4; y = ++y) {
				::Tactical.getTile(x, y - x / 2).removeObject();
			}
		}

		foreach (e in _players) {
			local p = e.getPlaceInFormation();
			local y = 4 - p / 9;
			local x = 11 + p % 9;
			local tile = ::Tactical.getTileSquare(x, y);

			if (!tile.IsEmpty) {
				tile.removeObject();
			}

			if (this.isTileIsolated(tile)) {
				local avg = 0;

				for (local n = 0; n < 6; ++n) {
					if (tile.hasNextTile(n)) {
						avg += tile.getNextTile(n).Level;
					}
				}

				tile.Level = avg / 6;
			}

			::Tactical.addEntityToMap(e, tile.Coords.X, tile.Coords.Y);

			if (!::World.getTime().IsDaytime && e.getBaseProperties().IsAffectedByNight) {
				::Legends.Effects.grant(e, ::Legends.Effect.Night);
			}

			if (::Tactical.getWeather().IsRaining && e.getBaseProperties().IsAffectedByRain) {
				::Legends.Effects.grant(e, ::Legends.Effect.LegendRain);
			}
		}
	};

	o.placePlayersInFormation = function (_players, _offsetX = 0, _offsetY = 0) {
		for (local x = 11 + _offsetX; x <= 14 + _offsetX; x = ++x) {
			for (local y = 10; y <= 20 + _offsetY; y = ++y) {
				::Tactical.getTile(x, y - x / 2).removeObject();
			}
		}

		local positions = [];
		positions.resize(27, 0);

		foreach (e in _players) {
			local p = e.getPlaceInFormation();
			if (positions[p] == 1) {
				p += 9;
			} else {
				positions[p] = 1;
			}

			local x = 13 - p / 9 + _offsetX;
			local y = 30 - (11 + p - p / 9 * 9) + _offsetY;
			local tile = ::Tactical.getTileSquare(x, y);

			if (!tile.IsEmpty) {
				tile.removeObject();
			}

			if (this.isTileIsolated(tile)) {
				local avg = 0;

				for (local x = 0; x < 6; x = ++x) {
					if (tile.hasNextTile(x)) {
						avg = avg + tile.getNextTile(x).Level;
					}
				}

				tile.Level = avg / 6;
			}

			::Tactical.addEntityToMap(e, tile.Coords.X, tile.Coords.Y);

			if (!::World.getTime().IsDaytime && e.getBaseProperties().IsAffectedByNight) {
				::Legends.Effects.grant(e, ::Legends.Effect.Night);
			}

			if (::Tactical.getWeather().IsRaining && e.getBaseProperties().IsAffectedByRain) {
				::Legends.Effects.grant(e, ::Legends.Effect.LegendRain);
			}
		}
	};

	o.spawnEntitiesInCircleDistant <- function (_entities) {
		foreach (e in _entities) {
			local x = 0;
			local y = 0;
			local tries = 0;

			if (!::World.FactionManager.isAlliedWithPlayer(e.Faction)) {
				while (1) {
					x = ::Math.rand(1, 32);
					y = ::Math.rand(1, 32);

					if (x > 4 && x < 27 && y > 4 && y < 27) {
						continue;
					}

					if (::Tactical.isValidTileSquare(x, y) && ::Tactical.getTileSquare(x, y).IsEmpty && !this.isTileIsolated(::Tactical.getTileSquare(x, y))) {
						break;
					}

					tries = ++tries;

					if (tries >= 500) {
						break;
					}
				}
			} else {
				while (1) {
					x = ::Math.rand(12, 20);
					y = ::Math.rand(12, 20);

					if (::Tactical.isValidTileSquare(x, y) && ::Tactical.getTileSquare(x, y).IsEmpty && !this.isTileIsolated(::Tactical.getTileSquare(x, y))) {
						break;
					}

					tries = ++tries;

					if (tries >= 500) {
						break;
					}
				}
			}

			if (tries >= 500) {
				continue;
			}

			local tile = ::Tactical.getTileSquare(x, y);
			local entity = ::Tactical.spawnEntity(e.Script, tile.Coords.X, tile.Coords.Y);
			this.setupEntity(entity, e);
		}
	};

	o.isTileIsolated = function (_tile) {
		local isCompletelyIsolated = true;

		for (local i = 0; i != 6; i = ++i) {
			if (!_tile.hasNextTile(i)) {
				continue;
			}

			if (_tile.getNextTile(i).IsEmpty && ::Math.abs(_tile.Level - _tile.getNextTile(i).Level) <= 1) {
				isCompletelyIsolated = false;
				break;
			}
		}

		if (isCompletelyIsolated) {
			return true;
		}

		local size = ::Tactical.getMapSize();

		if (_tile.Level == 0 && ::Tactical.getTileSquare(0, 0).Level == 3 && ::Tactical.getTileSquare(size.X - 1, size.Y - 1).Level == 3 && ::Tactical.getTileSquare(0, size.Y - 1).Level == 3 && ::Tactical.getTileSquare(size.X - 1, 0).Level == 3) {
			return false;
		}

		local allFactions = [];
		allFactions.resize(128, 0); //Yuck, we have this dynamic throughout the code, but not sure how to get that dynamic here

		for (local i = 0; i != 128; i = ++i) {
			allFactions[i] = i;
		}

		local navigator = ::Tactical.getNavigator();
		local settings = navigator.createSettings();
		settings.ActionPointCosts = ::Const.SameMovementAPCost;
		settings.FatigueCosts = ::Const.PathfinderMovementFatigueCost;
		settings.AllowZoneOfControlPassing = true;
		settings.AlliedFactions = allFactions;

		if (!navigator.findPath(_tile, ::Tactical.getTileSquare(0, 0), settings, 1) && !navigator.findPath(_tile, ::Tactical.getTileSquare(size.X - 1, size.Y - 1), settings, 1) && !navigator.findPath(_tile, ::Tactical.getTileSquare(0, size.Y - 1), settings, 1) && !navigator.findPath(_tile, ::Tactical.getTileSquare(size.X - 1, 0), settings, 1)) {
			return true;
		}

		return false;
	};

	o.resurrect = function (_info, _delay = 0) {
		if (_info.Type == "") {
			return;
		}

		if (_info.Tile == null || !this.MSU.Tile.canResurrectOnTile(_info.Tile, true)) {
			return;
		}

		if (_info.Tile.IsVisibleForPlayer) {
			::Tactical.CameraDirector.addMoveToTileEvent(_delay, _info.Tile, -1, this.onResurrect.bindenv(this), _info, ::Const.Tactical.Settings.CameraWaitForEventDelay, ::Const.Tactical.Settings.CameraNextEventDelay);
			::Tactical.CameraDirector.addDelay(1.5);
		} else {
			this.onResurrect(_info);

			if (::Tactical.TurnSequenceBar.getActiveEntity() != null && ::Tactical.TurnSequenceBar.getActiveEntity().isPlayerControlled()) {
				::Tactical.TurnSequenceBar.getActiveEntity().setDirty(true);
			}
		}
	};

	local onResurrect = o.onResurrect;
	o.onResurrect = function (_info, _force = false) {
		// holy flame stops the resurrection
		if (_info.Tile.Properties.Effect != null && _info.Tile.Properties.Effect.Type == "legend_holy_flame") {
			if (_info.Tile.IsVisibleForPlayer) {
				::Tactical.EventLog.log("The simmering holy flame stops the dead from raising back to life again.");
			}

			return null;
		}

		return onResurrect(_info, _force);
	};

	o.isAllowedToDualWield <- function (_entity) {
		local faction = _entity.getFaction();
		if (faction == ::Const.Faction.Player || faction == ::Const.Faction.PlayerAnimals || ::World.FactionManager.isAlliedWithPlayer(faction)) {
			return false;
		}
		local barredEntities = [
			::Const.EntityType.Zombie,
			::Const.EntityType.ZombieYeoman,
			::Const.EntityType.ZombieKnight,
			::Const.EntityType.ZombieBetrayer,
			::Const.EntityType.ZombieBoss
		]; // should move this to a config or smth

		if (::Legends.S.oneOf(_entity.getType(), barredEntities)) {
			return false;
		}
		return true;
	};

	local setupEntity = o.setupEntity;
	o.setupEntity = function (_e, _t) {
		setupEntity(_e, _t);
		if (("Outfits") in _t) {
			//this is mostly only used for free companies currently, I'll admit I just can't think of a better way to do these
			_e.m.Outfits = _t.Outfits;
		}
		::Legends.Scaling.scaleEnemy(_e, _t);

		// Small chance for enemies with a 1H weapon and free offhand to dual wield
		if (!this.isAllowedToDualWield(_e)) {
			return;
		}

		if (::Legends.Effects.has(_e, ::Legends.Effect.LegendDualWielding)) {
			return;
		}

		local items = _e.getItems();
		local mh = items.getItemAtSlot(::Const.ItemSlot.Mainhand);
		local oh = items.getItemAtSlot(::Const.ItemSlot.Offhand);
		if (mh == null || oh != null || !mh.isItemType(::Const.Items.ItemType.Weapon) || !items.canBeDualWielded(mh)) {
			return;
		}

		if (::Math.rand(1, 100) <= 10) {
			items.equip(::new(::IO.scriptFilenameByHash(mh.ClassNameHash)));
			items.updateDualWield();
		}
	};

	local setupAmbience = o.setupAmbience;
	o.setupAmbience = function (_worldTile) {
		setupAmbience(_worldTile);
		this.m.IsLegendRaining = false;

		if (!::Tactical.getWeather().IsRaining) {
			return;
		}

		// snowfall and falling leaves are built as rain as well for some weird reason
		local type = _worldTile.TacticalType;
		if (_worldTile.Type == ::Const.World.TerrainType.AutumnForest || type == ::Const.World.TerrainTacticalType.AutumnForest || type == ::Const.World.TerrainTacticalType.Snow || type == ::Const.World.TerrainTacticalType.SnowyForest || type == ::Const.World.TerrainTacticalType.SnowyHills) {
			return;
		}

		this.m.IsLegendRaining = true;

		foreach (instances in this.getAllInstances()) {
			foreach (e in instances) {
				if (e.getBaseProperties().IsAffectedByRain) {
					::Legends.Effects.grant(e, ::Legends.Effect.LegendRain);
				}
			}
		}
	};

	local getHostilesNum = o.getHostilesNum;
	o.getHostilesNum = function () {
		/** Part of lindwurm fix, that makes them count as one enemy in battle by ignoring entities with 'tail' flag */
		local count = getHostilesNum();
		if (!::Tactical.State.isScenarioMode()) {
			for (local i = 0; i != ::World.FactionManager.getFactions().len(); i++) {
				if (!::World.FactionManager.isAlliedWithPlayer(i)) {
					for (local j = 0; j != this.m.Instances[i].len(); j++) {
						if (this.m.Instances[i][j].getFlags().has("tail")) {
							count -= 1;
						}
					}
				}
			}
		}
		return count;
	};

	o.updateTileEffects = function () {
		local garbage = [];

		foreach (i, tile in this.m.TileEffects) {
			if (tile.Effect.Timeout <= ::Time.getRound()) {
				garbage.push(i);
			}
		}

		garbage.reverse();

		foreach (trash in garbage) {
			this.m.TileEffects[trash].Tile.Properties.Effect = null;
			this.m.TileEffects[trash].Tile.clear(::Const.Tactical.DetailFlag.Effect);

			foreach (p in this.m.TileEffects[trash].Particles) {
				p.die();
			}

			this.m.TileEffects.remove(trash);
		}

		local properties = ::Tactical.State.getStrategicProperties();

		if (::Tactical.State.isScenarioMode() || ::Time.getRound() != 1 || properties == null || !("LegendSpiderEggs" in properties) || !properties.LegendSpiderEggs) {
			return;
		}

		local types = [
			::Const.EntityType.Spider,
			::Const.EntityType.LegendSpiderSoldier,
			::Const.EntityType.LegendSpiderLeaper,
			::Const.EntityType.LegendSpiderWeaver
		];
		local spiders = 0;

		foreach (e in ::Tactical.TurnSequenceBar.getAllEntities()) {
			if (types.find(e.getType()) != null && !::isKindOf(e, "spider_bodyguard")) {
				spiders++;
			}
		}

		if (spiders <= 5) {
			return;
		}

		local mapSize = ::Tactical.getMapSize();

		for (local x = 0; x < mapSize.X; x++) {
			for (local y = 0; y < mapSize.Y; y++) {
				local tile = ::Tactical.getTileSquare(x, y);

				if (!tile.IsEmpty && ::Math.rand(1, 100) <= 30 && tile.getEntity().hasSprite("web")) {
					tile.getEntity().getSprite("web").Visible = true;
				}
			}
		}

		local eggs = spiders / 5;
		local faction = ::World.FactionManager.getFactionOfType(::Const.FactionType.Beasts).getID();

		for (local attempts = 0; attempts < 750 && eggs > 0; attempts++) {
			local tile = ::Tactical.getTileSquare(::Math.rand(5, mapSize.X - 8), ::Math.rand(7, mapSize.Y - 7));

			if (!tile.IsEmpty || tile.IsVisibleForPlayer || tile.IsHidingEntity || this.isTileIsolated(tile)) {
				continue;
			}

			::Tactical.spawnEntity("scripts/entity/tactical/enemies/spider_eggs", tile.Coords).setFaction(faction);
			eggs--;
		}
	}
});
