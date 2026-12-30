this.legend_warbear <- this.inherit("scripts/entity/tactical/actor", {
	m = {
		Item = null,
		Name = "Bear"
	},

	function setItem(_i) {
		if (typeof _i == "instance") {
			this.m.Item = _i;
		} else {
			this.m.Item = this.WeakTableRef(_i);
		}

		::Legends.Professions.onAnimalDeployed(this, _i);
	}

	function setName(_n) {
		this.m.Name = _n;
	}

	function getName() {
		return this.m.Name;
	}

	function create() {
		this.m.Type = ::Const.EntityType.LegendBear;
		this.m.XP = ::Const.Tactical.Actor.LegendBear.XP;
		this.m.BloodType = ::Const.BloodType.Red;
		this.actor.create();
		this.m.IsActingImmediately = true;
		this.m.BloodSplatterOffset = this.createVec(0, 0);
		this.m.DecapitateSplatterOffset = this.createVec(-4, -25);
		this.m.DecapitateBloodAmount = 0.5;
		this.m.Sound[::Const.Sound.ActorEvent.Death] = [
			"sounds/enemies/bear_dead.wav"
		];
		this.m.Sound[::Const.Sound.ActorEvent.Flee] = ::Legends.S.setSounds("sounds/enemies/unhold_flee", 4);
		this.m.Sound[::Const.Sound.ActorEvent.DamageReceived] = ::Legends.S.setSounds("sounds/enemies/bear_hit", 2);
		this.m.Sound[::Const.Sound.ActorEvent.Idle] = ::Legends.S.setSounds("sounds/enemies/bear_idle", 2);
		this.m.Sound[::Const.Sound.ActorEvent.Move] = this.m.Sound[::Const.Sound.ActorEvent.Idle];
		this.m.SoundVolume[::Const.Sound.ActorEvent.Death] = 0.7;
		this.m.AIAgent = this.new("scripts/ai/tactical/agents/wardog_agent");
		this.m.AIAgent.setActor(this);
	}

	function onDeath(_killer, _skill, _tile, _fatalityType) {
		::Legends.Professions.onAnimalDowned(this, _fatalityType);

		if (_tile != null) {
			local flip = ::Math.rand(0, 100) < 50;
			local appearance = this.getItems().getAppearance();
			local decal;
			this.m.IsCorpseFlipped = flip;
			decal = _tile.spawnDetail(this.getSprite("body").getBrush().Name + "_dead", ::Const.Tactical.DetailFlag.Corpse, flip);
			decal.setBrightness(0.9);
			decal.Scale = 0.95;

			if (appearance.CorpseArmor != "") {
				decal = _tile.spawnDetail(appearance.CorpseArmor, ::Const.Tactical.DetailFlag.Corpse, flip);
				decal.setBrightness(0.9);
				decal.Scale = 0.95;
			}

			if (_fatalityType != ::Const.FatalityType.Decapitated) {
				decal = _tile.spawnDetail(this.getSprite("head").getBrush().Name + "_dead", ::Const.Tactical.DetailFlag.Corpse, flip);
				decal.setBrightness(0.9);
				decal.Scale = 0.95;
			} else if (_fatalityType == ::Const.FatalityType.Decapitated) {
				local layers = [
					this.getSprite("head").getBrush().Name + "_dead"
				];
				local decap = ::Tactical.spawnHeadEffect(this.getTile(), layers, this.createVec(-20, 15), 0.0, "bust_wolf_head_bloodpool");
				decap[0].setBrightness(0.9);
				decap[0].Scale = 0.95;
			} else if (_skill && _skill.getProjectileType() == ::Const.ProjectileType.Arrow) {
				decal = _tile.spawnDetail(this.getSprite("body").getBrush().Name + "_dead_arrows", ::Const.Tactical.DetailFlag.Corpse, flip);
				decal.Scale = 0.95;
			} else if (_skill && _skill.getProjectileType() == ::Const.ProjectileType.Javelin) {
				decal = _tile.spawnDetail(this.getSprite("body").getBrush().Name + "_dead_javelin", ::Const.Tactical.DetailFlag.Corpse, flip);
				decal.Scale = 0.95;
			}

			this.spawnTerrainDropdownEffect(_tile);
			local corpse = clone ::Const.Corpse;
			corpse.CorpseName = this.getName();
			corpse.IsHeadAttached = _fatalityType != ::Const.FatalityType.Decapitated;
			corpse.IsResurrectable = false;
			_tile.Properties.set("Corpse", corpse);
			::Tactical.Entities.addCorpse(_tile);
		}

		if (this.m.Item != null && !this.m.Item.isNull()) {
			this.m.Item.setEntity(null);

			if (this.m.Item.getContainer() != null) {
				if (this.m.Item.getCurrentSlotType() == ::Const.ItemSlot.Bag) {
					this.m.Item.getContainer().removeFromBag(this.m.Item.get());
				} else {
					this.m.Item.getContainer().unequip(this.m.Item.get());
				}
			}

			this.m.Item = null;
		}

		this.actor.onDeath(_killer, _skill, _tile, _fatalityType);
	}

	function onFactionChanged() {
		this.actor.onFactionChanged();
		local flip = this.isAlliedWithPlayer();
		this.getSprite("body").setHorizontalFlipping(flip);
		this.getSprite("head").setHorizontalFlipping(flip);
		this.getSprite("injury").setHorizontalFlipping(flip);

		if (!::Tactical.State.isScenarioMode()) {
			local f = ::World.FactionManager.getFaction(this.getFaction());

			if (f != null) {
				this.getSprite("socket").setBrush(f.getTacticalBase());
			}
		} else {
			this.getSprite("socket").setBrush(::Const.FactionBase[this.getFaction()]);
		}
	}

	function onActorKilled(_actor, _tile, _skill) {
		this.actor.onActorKilled(_actor, _tile, _skill);

		if (this.getFaction() == ::Const.Faction.Player
			|| this.getFaction() == ::Const.Faction.PlayerAnimals)
		{
			local XPgroup = _actor.getXPValue();
			local brothers = ::Tactical.Entities.getInstancesOfFaction(::Const.Faction.Player);

			foreach (bro in brothers) {
				bro.addXP(::Math.max(1, ::Math.floor(XPgroup / brothers.len())));
			}
		}
	}

	function onInit() {
		this.actor.onInit();
		local b = this.m.BaseProperties;
		b.setValues(::Const.Tactical.Actor.LegendBear);
		b.TargetAttractionMult = 0.5;
		b.IsAffectedByInjuries = false;
		b.IsImmuneToDisarm = true;
		this.m.ActionPoints = b.ActionPoints;
		b.MeleeSkill += 10;
		this.m.ActionPointCosts = ::Const.DefaultMovementAPCost;
		this.m.FatigueCosts = ::Const.DefaultMovementFatigueCost;
		local variant = 2;
		this.m.Items.getAppearance().Body = "bear_01";
		this.addSprite("socket").setBrush("bust_base_player");
		local body = this.addSprite("body");
		body.setBrush("bear_01");
		body.varySaturation(0.15);
		body.varyColor(0.07, 0.07, 0.07);
		body.setHorizontalFlipping(this.isAlliedWithPlayer()); // Body and head both backwards w/o if spawns for player
		local head = this.addSprite("head");
		head.setBrush("bear_head_01");
		head.Color = body.Color;
		head.Saturation = body.Saturation;
		head.setHorizontalFlipping(this.isAlliedWithPlayer());
		local injury = this.addSprite("injury");
		injury.Visible = false;
		injury.setBrush("bear_01_injured");
		this.setAlwaysApplySpriteOffset(false);
		local offset = this.createVec(0, -10);
		this.setSpriteOffset("body", offset);
		this.setSpriteOffset("head", offset);
		this.setSpriteOffset("injury", offset);
		this.setSpriteOffset("armor", offset);
		this.addDefaultStatusSprites();
		this.getSprite("status_rooted").Scale = 0.58;
		this.setSpriteOffset("status_rooted", this.createVec(-6, -29));
		::Legends.Perks.grant(this, ::Legends.Perk.Pathfinder);
		::Legends.Perks.grant(this, ::Legends.Perk.HoldOut);
		::Legends.Perks.grant(this, ::Legends.Perk.Berserk);
		::Legends.Actives.grant(this, ::Legends.Active.LegendBearBite);
		::Legends.Actives.grant(this, ::Legends.Active.LegendBearClaws);
		::Legends.Actives.grant(this, ::Legends.Active.UnstoppableCharge);
		::Legends.Perks.grant(this, ::Legends.Perk.LegendBattleheart);
		::Legends.Perks.grant(this, ::Legends.Perk.LegendMuscularity);
		this.m.Hitpoints = b.Hitpoints + 8; // fill hp for summoned bear
		this.m.CurrentProperties = clone b;
	}

});
