::mods_hookExactClass("entity/world/party", function(o)
{
	o.m.StashInventory <- false;

	o.getStashInventory <- function ()
	{
		return this.m.StashInventory;
	}

	o.setOrigin <- function ( _origin )
	{
		this.getFlags().set("CaravanOrigin", _origin.getID());
	}

	o.getOrigin <- function ()
	{
		return this.getFlags().has("CaravanOrigin") ? ::World.getEntityByID(this.getFlags().get("CaravanOrigin")) : null;
	}

	local getTooltip = o.getTooltip;
	o.getTooltip = function ()
	{
		local ret = getTooltip();

		local f = ::World.FactionManager.getFaction(this.getFaction());

		if (this.getFlags().has("CaravanOrigin") && f != null)
		{
			local town = ::World.getEntityByID(this.getFlags().get("CaravanOrigin"));

			if (town != null)
			{
				ret.push({
					id = 50,
					type = "hint",
					icon = f.getUIBanner(),
					text = "A caravan from " + town.getName()
				});
			}
		}

		// add noble house flavor tooltip
		if (f != null && f.getType() == ::Const.FactionType.NobleHouse) {
			local flavor = ::Const.GetFactionNobleFlavorText(f);
			local icon = f.getUIBanner();

			foreach (entry in ret) {
				if ("icon" in entry && entry.icon == icon) {
					entry.text += flavor;
					break;
				}
			}
		}

		if (::World.Assets.m.ProfessionEffect.LegendGreasedPalms > 0 && this.m.Flags.get("IsCaravan"))
		{
			local inv = this.getStashInventory().getItems();

			if (inv.len() == 0)
			{
				ret.push({
					id = 51,
					type = "text",
					text = "[color=%negative%][u]Inventory is empty[/u][/color]"
				});
			}
			else
			{
				local num = ::Math.min(inv.len(), ::Math.round(::World.Assets.m.ProfessionEffect.LegendGreasedPalms));

				ret.push({
					id = 51,
					type = "text",
					text = "[u]Transporting:[/u]"
				});

				for (local i = 0; i < num; ++i)
				{
					ret.push({
						id = 52 + i,
						type = "text",
						icon = "ui/items/" + inv[i].getIcon(),
						text = inv[i].getName()
					});
				}

				if (inv.len() > ::Math.round(::World.Assets.m.ProfessionEffect.LegendGreasedPalms))
				{
					ret.push({
						id = 53 + num,
						type = "text",
						text = "And " + (inv.len() - ::Math.round(::World.Assets.m.ProfessionEffect.LegendGreasedPalms)) + " more item(s)"
					});
				}
			}
		}

		if (::Legends.Mod.ModSettings.getSetting("PartyResources").getValue()) {
			ret.push({
				id = 66,
				type = "hint",
				text = "Party resources: " + this.getStrength()
			});
		}

		if (::Const.LegendMod.DebugMode)
		{
			ret.extend([
				{
					id = 6,
					type = "hint",
					text = "Resources: " + this.getResources()
				},
				{
					id = 6,
					type = "hint",
					text = "Goods: " + this.getInventory().len()
				}
			]);
		}

		return ret;
	}

	local create = o.create;
	o.create = function ()
	{
		create();
		this.m.StashInventory = this.new("scripts/items/stash_container");
		this.m.StashInventory.setResizable(true);
		this.m.StashInventory.setID("caravan");
	}

	o.onUpdate = function ()
	{
		this.world_entity.onUpdate();
		local delta = ::Math.maxf(0.0, ::Time.getVirtualTimeF() - this.m.LastUpdateTime);
		this.m.LastUpdateTime = ::Time.getVirtualTimeF();

		if (this.isInCombat())
		{
			this.setOrders("Fighting");
			return;
		}

		if (this.m.StunTime > ::Time.getVirtualTimeF())
		{
			return;
		}

		if (this.m.Controller != null)
		{
			this.m.Controller.think();
		}

		if (this.m.Flags.get("IsAlps"))
		{
			this.m.IsLeavingFootprints = false;

			if (::World.getTime().IsDaytime)
			{
				this.m.VisibilityMult = 0.0;
				this.getController().getBehavior(::Const.World.AI.Behavior.ID.Attack).setEnabled(false);
			}
			else
			{
				this.m.VisibilityMult = 1.0;
				this.getController().getBehavior(::Const.World.AI.Behavior.ID.Attack).setEnabled(true);
			}
		}

		if (this.m.Path != null)
		{
			if (this.m.Path.isAtWaypoint(this.getPos()))
			{
				this.m.Path.pop();

				if (this.m.Path.isEmpty())
				{
					this.m.Path = null;
					this.m.Destination = null;
				}
			}

			if (this.m.Path != null)
			{
				this.m.Destination = ::World.tileToWorld(this.m.Path.getCurrent());
			}
		}

		if (this.m.Destination != null)
		{
			if (this.m.IsMirrored)
			{
				if (this.getSprite("bodyUp").HasBrush)
				{
					if (this.m.Destination.Y < this.getPos().Y)
					{
						this.getSprite("bodyUp").Visible = false;
						this.getSprite("body").Visible = true;
					}
					else
					{
						this.getSprite("bodyUp").setHorizontalFlipping(this.m.Destination.X < this.getPos().X);
						this.getSprite("bodyUp").Visible = true;
						this.getSprite("body").Visible = false;
					}
				}

				this.getSprite("body").setHorizontalFlipping(this.m.Destination.X < this.getPos().X);
			}

			local myTile = this.getTile();
			local speed = this.m.BaseMovementSpeed;

			local terrainTable = ::Const.World.TerrainTypeSpeedMult;
			if (this.getFaction() == ::Const.Faction.Player) {
				local tTable = [];
				tTable.resize(terrainTable.len(), 0);
				for (local i = 0; i < terrainTable.len(); i++) {
					tTable[i] += ::Const.World.TerrainTypeSpeedMult[i];
				}
				local broTable = [];
				foreach (bro in ::World.getPlayerRoster().getAll()) {
					broTable = bro.getCurrentProperties().Modifiers.Terrain;
					if (broTable == null) {
						continue;
					}
					for (local i = 0; i < terrainTable.len(); i++) {
						if (i in ::Const.CharacterProperties.TerrainTypes) {
							tTable[i] += broTable[::Const.CharacterProperties.TerrainTypes[i]];
						}
					}
				}
				if (::World.Assets.m.ProfessionEffect.LegendTrailblazer > 0) {
					for (local i = 0; i < terrainTable.len(); i++) {
						if (::Const.World.TerrainTypeSpeedMult[i] <= 1.0 && ::Const.World.TerrainTypeSpeedMult[i] > 0.0) {
							tTable[i] *= ::Math.minf(1.0, (::Const.World.TerrainTypeSpeedMult[i] + ::World.Assets.m.ProfessionEffect.LegendTrailblazer)) / ::Const.World.TerrainTypeSpeedMult[i];
						}
					}
				}

				for (local i = 0; i < terrainTable.len(); ++i) {
					tTable[i] *= (1 + ::World.Assets.m.ProfessionEffect.LegendWheelMaintenance);
				}

				terrainTable = tTable;
			}

			speed *= (1.0 - ::Math.minf(0.5, this.m.Troops.len() * ::Const.World.MovementSettings.SlowDownPartyPerTroop));
			speed *= ::Const.World.MovementSettings.GlobalMult;
			if (!this.isIgnoringCollision()) {
				if (myTile.HasRoad) {
					speed *=::Math.maxf(terrainTable[myTile.Type] * ::Const.World.MovementSettings.RoadMult, 1.0);
				} else {
					speed *= terrainTable[myTile.Type];
				}

				if (this.m.IsPlayer) {
					speed *= ::World.Assets.getTerrainTypeSpeedMult(myTile.Type);
				}
			}

			if (this.m.IsSlowerAtNight && !::World.isDaytime()) {
				speed *= ::Const.World.MovementSettings.NighttimeMult;
			}

			if (myTile.HasRiver) {
				speed *= ::Const.World.MovementSettings.RiverMult;
			}

			if (this.getFaction() != ::Const.Faction.Player) {
				speed *= ::Const.World.MovementSettings.NotPlayerMult;
			}

			speed *= delta;

			if (this.m.IsLeavingFootprints && !myTile.IsOccupied)
			{
				if (::Time.getVirtualTimeF() - this.m.LastFootprintTime >= 1.0)
				{
					local scale;

					if (this.m.FootprintSizeOverride == 0.0)
					{
						scale = ::Math.minf(1.0, ::Math.maxf(0.4, this.m.Troops.len() * 0.05));
					}
					else
					{
						scale = this.m.FootprintSizeOverride;
					}

					::World.spawnFootprint(this.createVec(this.getPos().X - 5, this.getPos().Y - 15), this.m.Footprints[this.getDirection8To(this.m.Destination)] + "_0" + this.m.LastFootprintType, scale, this.m.FootprintSizeOverride != 0.0 ? 30.0 : 0.0, ::World.Assets.getFootprintVision(), this.m.FootprintType);
					this.m.LastFootprintTime = ::Time.getVirtualTimeF();
					this.m.LastFootprintType = this.m.LastFootprintType == 1 ? 2 : 1;
				}
			}

			if (!this.move(this.m.Destination, speed))
			{
				this.m.Destination = null;
			}
		}

		if (this.m.IdleSoundsIndex != 0 && this.m.LastIdleSound + 10.0 < ::Time.getRealTimeF() && ::Math.rand(1, 100) <= 5 && this.isVisibleToEntity(::World.State.getPlayer(), 500))
		{
			this.m.LastIdleSound = ::Time.getRealTimeF();
			::Sound.play(::Const.SoundPartyAmbience[this.m.IdleSoundsIndex][::Math.rand(0, ::Const.SoundPartyAmbience[this.m.IdleSoundsIndex].len() - 1)], ::Const.Sound.Volume.Ambience, this.getPos());
		}
	}

	o.onCombatLost = function ()
	{
		// World Economy: Track caravan destroyed
		if (this.getFlags().has("CaravanInvestment"))
		{
			local origin = this.getOrigin();
			if (!::Legends.S.isNull(origin))
			{
				local destinationID = this.getFlags().get("CaravanDestinationID");
				if (destinationID == null)
				{
					::logWarning("CaravanDestinationID is null for a recently destroyed caravan. This should only happen for caravans loaded from an older save.");
				}
				local investment = this.getFlags().get("CaravanInvestment");
				local profit = this.getFlags().get("CaravanProfit");
				local inv = this.getStashInventory().getItems();
				local coords = this.getTile().Coords;
				local caravanHistoryData = ::Const.World.Common.WorldEconomy.Trade.createCaravanHistoryData(::Const.World.Common.WorldEconomy.Trade.CaravanHistoryType.Destroyed, origin.getID(), destinationID, investment, profit, inv, [coords.X, coords.Y]);
				origin.updateCaravanSentHistory(caravanHistoryData);
			}
		}

		::World.EntityManager.onWorldEntityDestroyed(this, false);
		this.world_entity.onCombatLost();
	}

	o.onDiscovered = function () {
		this.world_entity.onDiscovered();
		if(::Legends.Mod.ModSettings.getSetting("PauseOnEnemySighted").getValue() && !::World.State.isPaused() && this.isAttackable() && this.getFaction() != 0 && !this.isAlliedWithPlayer() && this.getTile().getDistanceTo(::World.State.getPlayer().getTile()) <= 12) {
			::World.State.m.IsPauseOnEnemySightedRequested = true;
		}
	}

	o.addToInventory <- function ( _i )
	{
		if (typeof _i == "string") this.world_entity.addToInventory(_i);
		else this.m.StashInventory.add(_i);
	}

	o.clearInventory <- function ()
	{
		this.world_entity.clearInventory();
		this.m.StashInventory.clear();
	}

	o.onDropLootForPlayer = function ( _lootTable )
	{
		this.world_entity.onDropLootForPlayer(_lootTable);
		this.dropMoney(this.m.Loot.Money, _lootTable);
		this.dropAmmo(this.m.Loot.Ammo, _lootTable);
		this.dropMedicine(this.m.Loot.Medicine, _lootTable);
		this.dropArmorParts(this.m.Loot.ArmorParts, _lootTable);

		_lootTable.extend(this.m.StashInventory.getItems());

		if (this.m.Flags.get("IsCaravan"))
		{
			::World.Statistics.getFlags().increment("CaravansRaided");

			local faction = ::World.FactionManager.getFaction(this.getFaction());
			local faction_flags = faction.getFlags();
			local fcr = faction_flags.getAsInt("FactionsCaravansRaided");
			faction_flags.set("FactionsCaravansRaided", fcr + 1);
		}
	}

	local onSerialize = o.onSerialize;
	o.onSerialize = function ( _out )
	{
		onSerialize( _out );
		this.m.StashInventory.onSerialize(_out);
	}

	local onDeserialize = o.onDeserialize;
	o.onDeserialize = function ( _in )
	{
		onDeserialize( _in );
		this.m.StashInventory.onDeserialize(_in);
	}
});
