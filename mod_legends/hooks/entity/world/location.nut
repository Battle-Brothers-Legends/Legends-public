::mods_hookExactClass("entity/world/location", function (o) {
	o.m.IsContractOnly <- false;
	o.m.WasAlreadyRumoured <- false;
	o.m.RevealedByLayOfTheLand <- false;

	o.isShowingDefenders = function () {
		return this.m.IsShowingDefenders || ::World.Assets.getOrigin().getID() == "scenario.rangers" || ::World.Assets.getOrigin().getID() == "scenario.legends_rangers";
	};

	local getTooltip = o.getTooltip;
	o.getTooltip = function () {
		local ret = getTooltip();

		if (this.m.RevealedByLayOfTheLand) {
			local loot = this.getLoot().getItems();

			if (loot.len() == 0) {
				ret.push({
					id = 51,
					type = "text",
					text = "[color=%negative%][u]No extra items in the location[/u][/color]"
				});
			} else {
				local num = ::Math.min(loot.len(), ::Math.round(::World.Assets.m.ProfessionEffect.LegendCutToTheChase));
				ret.push({
					id = 51,
					type = "text",
					text = "[u]Items:[/u]"
				});
				for (local i = 0; i < num; ++i) {
					if (::MSU.isKindOf(loot[i], "weapon") || ::MSU.isKindOf(loot[i], "legend_armor") || ::MSU.isKindOf(loot[i], "legend_helmet")) {
						ret.push({
							id = 52 + i,
							type = "text",
							icon = "ui/items/" + loot[i].getIcon(),
							icons = ::Legends.Items.getItemIconPaths(loot[i]),
							text = loot[i].makeName()
						});
					} else {
						ret.push({
							id = 52 + i,
							type = "text",
							icon = "ui/items/" + loot[i].getIcon(),
							text = loot[i].getName()
						});
					}
				}
				if (loot.len() > ::Math.round(::World.Assets.m.ProfessionEffect.LegendCutToTheChase)) {
					ret.push({
						id = 53 + num,
						type = "text",
						text = "And " + (loot.len() - ::Math.round(::World.Assets.m.ProfessionEffect.LegendCutToTheChase)) + " more item(s)"
					});
				}
			}
		}

		if (::Legends.Mod.ModSettings.getSetting("PartyResources").getValue()) {
			ret.push({
				id = 66,
				type = "hint",
				text = "Party resources: " + this.calculateResources()
			});
		}

		return ret;
	};

	// named item chances:
	// 10% shield
	// 30% weapon
	// 25% armor
	// 35% helmet
	o.onSpawned = function () {
		local nearestSettlement = 9000;
		local myTile = this.getTile();

		foreach (s in ::World.EntityManager.getSettlements()) {
			local d = myTile.getDistanceTo(s.getTile());

			if (d < nearestSettlement) {
				nearestSettlement = d;
			}
		}

		if (!this.isLocationType(::Const.World.LocationType.Unique)) {
			local num = 0;

			for (local chance = (this.m.Resources + nearestSettlement * 4) / 5.0 - 37.0; num < 2;) {
				local r = ::Math.rand(1, 100);

				if (r <= chance) {
					chance = chance - r;
					num = ++num;
					local type = ::Math.rand(1, 100);

					if (type <= 30) {
						local weapons = clone ::Const.Items.NamedWeapons;

						if (this.m.NamedWeaponsList != null && this.m.NamedWeaponsList.len() != 0) {
							weapons.extend(this.m.NamedWeaponsList);
							weapons.extend(this.m.NamedWeaponsList);
						}

						this.m.Loot.add(this.new("scripts/items/" + weapons[::Math.rand(0, weapons.len() - 1)]));
					} else if (type <= 40) {
						local shields = clone ::Const.Items.NamedShields;

						if (this.m.NamedShieldsList != null && this.m.NamedShieldsList.len() != 0) {
							shields.extend(this.m.NamedShieldsList);
							shields.extend(this.m.NamedShieldsList);
						}

						this.m.Loot.add(this.new("scripts/items/" + shields[::Math.rand(0, shields.len() - 1)]));
					} else if (type <= 65) {
						local helmets = clone ::Const.Items.NamedHelmets;

						if (this.m.NamedHelmetsList != null && this.m.NamedHelmetsList.len() != 0) {
							helmets.extend(this.m.NamedHelmetsList);
							helmets.extend(this.m.NamedHelmetsList);
						}
						local weightName = ::Legends.Items.convNameToList(helmets);
						this.m.Loot.add(::Legends.Items.pickHelmet(weightName));
					} else if (type <= 100) {
						local armor = clone ::Const.Items.NamedArmors;
						if (this.m.NamedArmorsList != null && this.m.NamedArmorsList.len() != 0) {
							armor.extend(this.m.NamedArmorsList);
							armor.extend(this.m.NamedArmorsList);
						}
						local weightName = ::Legends.Items.convNameToList(armor);
						this.m.Loot.add(::Legends.Items.pickArmor(weightName));
					}
				} else {
					break;
				}
			}
		}
	};

	o.onDiscovered = function () {
		this.world_entity.onDiscovered();
		this.getTile().clearAllBut(::Const.World.DetailType.Road | ::Const.World.DetailType.Shore);
		this.getLabel("name").Visible = ::Const.World.AI.VisualizeNameOfLocations && this.m.IsShowingLabel;

		if (!this.isHiddenToPlayer() && this.getTypeID() != "location.battlefield") {
			::World.Statistics.getFlags().increment("LocationsDiscovered");

			if (::World.Assets.m.ProfessionEffect.LegendCartographer > 0) {
				local dist = 9999;

				foreach (s in ::World.EntityManager.getSettlements()) {
					local d = s.getTile().getDistanceTo(this.getTile());
					dist = d < dist ? d : dist;
				}

				local reward = ::Math.min(::World.Assets.m.ProfessionEffect.LegendCartographer * 400, ::Math.max(::World.Assets.m.ProfessionEffect.LegendCartographer * 100, ::World.Assets.m.ProfessionEffect.LegendCartographer * 10 * dist));

				if (this.isLocationType(::Const.World.LocationType.Unique)) {
					reward = reward * 2;
				}

				::World.Assets.addMoney(reward);
			}

			::World.Ambitions.onLocationDiscovered(this);
		}

		if (this.m.OnDiscovered != null) {
			::World.Events.fire(this.m.OnDiscovered);
		}
	};

	o.calculateResources <- function () {
		local resources = this.m.Resources;

		if (this.m.IsScalingDefenders) {
			resources *= ::Math.minf(3.0, 1.0 + ::World.getTime().Days * 0.0075) * ::Const.World.Scaling.getCampDistanceScaling(this.getTile());
		}

		if (!this.isAlliedWithPlayer()) {
			resources *= ::Const.Difficulty.EnemyMult[::World.Assets.getCombatDifficulty()];
		}

		if (::Time.getVirtualTimeF() - this.m.LastSpawnTime <= 60.0) {
			resources *= 0.75;
		}
		return resources;
	};

	o.createDefenders = function () {
		local resources = this.calculateResources();

		local best = {
			Troops = []
		};

		if (this.m.DefenderSpawnList && ("Name" in this.m.DefenderSpawnList)) {
			best = ::Legends.DynamicTroops.buildDynamicTroopList(this.m.DefenderSpawnList, resources);
		} else {
			local bestCost = -9000;

			foreach (party in this.m.DefenderSpawnList) {
				if (party.Cost > resources) {
					continue;
				}

				if (best == null || party.Cost > bestCost) {
					best = party;
					bestCost = party.Cost;
				}
			}

			local potential = [];

			foreach (party in this.m.DefenderSpawnList) {
				if (party.Cost > resources || party.Cost < bestCost * 0.75) {
					continue;
				}

				potential.push(party);
			}

			if (potential.len() != 0) {
				best = potential[::Math.rand(0, potential.len() - 1)];
			}

			if (best == null) {
				bestCost = 9000;

				foreach (party in this.m.DefenderSpawnList) {
					if (::Math.abs(party.Cost - resources) < bestCost) {
						best = party;
						bestCost = ::Math.abs(party.Cost - resources);
					}
				}
			}
		}

		if (best == null) {
			return;
		}

		this.m.Troops = [];

		if (::Time.getVirtualTimeF() - this.m.LastSpawnTime <= 60.0) {
			this.m.DefenderSpawnDay = ::World.getTime().Days - 7;
		} else {
			this.m.DefenderSpawnDay = ::World.getTime().Days;
		}

		local troopMbMap = {};
		foreach (t in best.Troops) {
			local key = "Enemy" + t.Type.ID;
			if (!(key in troopMbMap)) {
				troopMbMap[key] <- ::Legends.FavoriteEnemy.getFavEnemyBossChance(t.Type.ID);
			}

			local mb = troopMbMap[key];

			for (local i = 0; i != t.Num; i = ++i) {
				::Const.World.Common.addTroop(this, t, false, mb);
			}
		}

		this.updateStrength();
	};

	local onCombatLost = o.onCombatLost;
	o.onCombatLost = function () {
		::Legends.Maps.cleanUpOnLocationDestroyed(this);
		onCombatLost();
	};

	local setResources = o.setResources;
	o.setResources <- function (_v) {
		setResources(::Math.max(0, ::Math.round(_v)));
	};

	o.getNewResources <- function () {
		return 0;
	};

	local onSerialize = o.onSerialize;
	o.onSerialize = function (_out) {
		onSerialize(_out);
		_out.writeBool(this.m.IsShowingDefenders);
		_out.writeBool(this.m.WasAlreadyRumoured);
		_out.writeBool(this.m.RevealedByLayOfTheLand);
	};

	local onDeserialize = o.onDeserialize;
	o.onDeserialize = function (_in) {
		onDeserialize(_in);
		this.m.IsShowingDefenders = _in.readBool();
		this.m.WasAlreadyRumoured = _in.readBool();
		this.m.RevealedByLayOfTheLand = _in.readBool();
	};
});
