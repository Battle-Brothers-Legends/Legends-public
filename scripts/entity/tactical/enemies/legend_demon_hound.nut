this.legend_demon_hound <- this.inherit("scripts/entity/tactical/actor", {
	m = {
		DistortTargetA = null,
		DistortTargetPrevA = this.createVec(0, 0),
		DistortAnimationStartTimeA = 0,
		DistortTargetB = null,
		DistortTargetPrevB = this.createVec(0, 0),
		DistortAnimationStartTimeB = 0,
		DistortTargetC = null,
		DistortTargetPrevC = this.createVec(0, 0),
		DistortAnimationStartTimeC = 0
		SoundOnTeleport = [
			"sounds/enemies/ghost_death_01.wav",
			"sounds/enemies/ghost_death_02.wav"
		],
		RestoreSpritesAfterTeleport = false
	},

	function create() {
		this.m.Type = ::Const.EntityType.LegendDemonHound;
		this.m.BloodType = ::Const.BloodType.Bones;
		this.m.MoraleState = ::Const.MoraleState.Ignore;
		this.m.XP = ::Const.Tactical.Actor.LegendDemonHound.XP;
		this.m.IsEmittingMovementSounds = true;
		this.actor.create();
		this.m.Sound[::Const.Sound.ActorEvent.DamageReceived] = ::Legends.S.setSounds("sounds/enemies/hollen_hurt", 3);
		this.m.Sound[::Const.Sound.ActorEvent.Death] = ::Legends.S.setSounds("sounds/enemies/hollen_death", 2);
		this.m.Sound[::Const.Sound.ActorEvent.Idle] = ::Legends.S.setSounds("sounds/enemies/hollen_idle", 2);
		this.m.Sound[::Const.Sound.ActorEvent.Move] = ::Legends.S.setSounds("sounds/enemies/hollen_charge", 5);
		this.m.SoundPitch = ::Math.rand(90, 110) * 0.01;
		this.getFlags().add("undead");
		this.getFlags().add("skeleton");
		this.m.AIAgent = this.new("scripts/ai/tactical/agents/wardog_agent");
		this.m.AIAgent.removeBehavior(::Const.AI.Behavior.ID.Retreat);
		this.m.AIAgent.removeBehavior(::Const.AI.Behavior.ID.Flee);
		this.m.AIAgent.setActor(this);

		local rolls = ::Legends.Items.extraLootChance(1);
		for (local i = 0; i < rolls; i++) {
			this.m.OnDeathLootTable.extend([
				[50, "scripts/items/misc/legend_demon_hound_bones_item"]
			]);
		}
	}

	function onDamageReceived(_attacker, _skill, _hitInfo) {
		local ret = this.actor.onDamageReceived(_attacker, _skill, _hitInfo);

		if (!::Legends.S.isEntityNullOrDead(this)) {
			::Time.scheduleEvent(::TimeUnit.Virtual, 30, this.teleport.bindenv(this), 0);
		}

		return ret;
	}

	function teleport(_retries = 0) {
		if (::Legends.S.isEntityNullOrDead(this) || ::Legends.S.isEntityMovementDisabled(this)) {
			return;
		}

		if (this.m.CurrentMovementType == ::Const.Tactical.MovementType.Involuntary || ::Tactical.getNavigator().isTravelling(this)) {
			if (_retries > 20) {
				::logDebug("legend_demon_hound: " + this.getName() + " was still being moved after 20 retries (involuntary: " + (this.m.CurrentMovementType == ::Const.Tactical.MovementType.Involuntary) + ", travelling: " + ::Tactical.getNavigator().isTravelling(this) + "), teleporting anyway");
				this.setCurrentMovementType(::Const.Tactical.MovementType.Default); // temporary fix, assume any movement has finished by now
			} else {
				::Time.scheduleEvent(::TimeUnit.Virtual, 50, this.teleport.bindenv(this), _retries + 1);
				return;
			}
		}

		::Sound.play(this.m.SoundOnTeleport[::Math.rand(0, this.m.SoundOnTeleport.len() - 1)], ::Const.Sound.Volume.Skill);

		local result = {
			TargetTile = this.getTile(),
			Destinations = []
		};
		::Tactical.queryTilesInRange(this.getTile(), 2, 6, false, [], this.onQueryTiles, result);

		if (result.Destinations.len() == 0) {
			return;
		}

		local targetTile = result.Destinations[::Math.rand(0, result.Destinations.len() - 1)];
		local tag = {
			User = this,
			TargetTile = targetTile,
			OnDone = this.onTeleportDone,
			OnFadeIn = this.onFadeIn,
			OnFadeDone = this.onFadeDone,
			OnTeleportStart = this.onTeleportStart,
			SpawnFogEffect = this.spawnFogEffect,
			IgnoreColors = false
		};

		if (this.getTile().IsVisibleForPlayer) {
			local effect = {
				Delay = 0,
				Quantity = 12,
				LifeTimeQuantity = 12,
				SpawnRate = 100,
				Brushes = [
					"bust_demon_hound_essence"
				],
				Stages = [
					{
						LifeTimeMin = 0.7,
						LifeTimeMax = 0.7,
						ColorMin = this.createColor("ffffff5f"),
						ColorMax = this.createColor("ffffff5f"),
						ScaleMin = 1.0,
						ScaleMax = 1.0,
						RotationMin = 0,
						RotationMax = 0,
						VelocityMin = 80,
						VelocityMax = 100,
						DirectionMin = this.createVec(-1.0, -1.0),
						DirectionMax = this.createVec(1.0, 1.0),
						SpawnOffsetMin = this.createVec(-10, -10),
						SpawnOffsetMax = this.createVec(10, 10),
						ForceMin = this.createVec(0, 0),
						ForceMax = this.createVec(0, 0)
					},
					{
						LifeTimeMin = 0.7,
						LifeTimeMax = 0.7,
						ColorMin = this.createColor("ffffff2f"),
						ColorMax = this.createColor("ffffff2f"),
						ScaleMin = 0.9,
						ScaleMax = 0.9,
						RotationMin = 0,
						RotationMax = 0,
						VelocityMin = 80,
						VelocityMax = 100,
						DirectionMin = this.createVec(-1.0, -1.0),
						DirectionMax = this.createVec(1.0, 1.0),
						ForceMin = this.createVec(0, 0),
						ForceMax = this.createVec(0, 0)
					},
					{
						LifeTimeMin = 0.1,
						LifeTimeMax = 0.1,
						ColorMin = this.createColor("ffffff00"),
						ColorMax = this.createColor("ffffff00"),
						ScaleMin = 0.9,
						ScaleMax = 0.9,
						RotationMin = 0,
						RotationMax = 0,
						VelocityMin = 80,
						VelocityMax = 100,
						DirectionMin = this.createVec(-1.0, -1.0),
						DirectionMax = this.createVec(1.0, 1.0),
						ForceMin = this.createVec(0, 0),
						ForceMax = this.createVec(0, 0)
					}
				]
			};
			::Tactical.spawnParticleEffect(false, effect.Brushes, this.getTile(), effect.Delay, effect.Quantity, effect.LifeTimeQuantity, effect.SpawnRate, effect.Stages, this.createVec(0, 40));
			this.storeSpriteColors();
			this.fadeTo(this.createColor("ffffff00"), 0);
			this.onTeleportStart(tag);
		} else if (targetTile.IsVisibleForPlayer) {
			this.storeSpriteColors();
			this.fadeTo(this.createColor("ffffff00"), 0);
			this.onTeleportStart(tag);
		} else {
			tag.IgnoreColors = true;
			this.onTeleportStart(tag);
		}
	}

	function onQueryTiles(_tile, _tag) {
		if (!_tile.IsEmpty) {
			return;
		}

		_tag.Destinations.push(_tile);
	}

	function onTeleportStart(_tag) {
		if (::Legends.S.isEntityNullOrDead(_tag.User)) {
			return;
		}
		::Tactical.getNavigator().teleport(_tag.User, _tag.TargetTile, _tag.OnDone, _tag, false, 0.0);
	}

	function onTeleportDone(_entity, _tag) {
		if (!_entity.isHiddenToPlayer()) {
			_tag.SpawnFogEffect(_entity.getTile());
			::Time.scheduleEvent(::TimeUnit.Virtual, 400, _tag.OnFadeIn, _tag);
		} else {
			_tag.User.m.RestoreSpritesAfterTeleport = true;
		}
	}

	function onFadeIn(_tag) {
		if (!_tag.IgnoreColors) {
			if (_tag.User.isHiddenToPlayer()) {
				_tag.User.restoreSpriteColors();
			} else {
				_tag.User.fadeToStoredColors(300);
				::Time.scheduleEvent(::TimeUnit.Virtual, 300, _tag.OnFadeDone, _tag);
			}
		}
	}

	function onFadeDone(_tag) {
		_tag.User.restoreSpriteColors();
	}

	function onDeath(_killer, _skill, _tile, _fatalityType) {
		if (!::Tactical.State.isScenarioMode() && _killer != null && _killer.isPlayerControlled()) {
			this.updateAchievement("OvercomingFear", 1, 1);
		}

		local flip = ::Math.rand(0, 100) < 50;
		this.m.IsCorpseFlipped = flip;

		if (_tile != null) {
			this.spawnFogEffect(_tile, true);

			local decal = _tile.spawnDetail("bust_demon_hound_dead", ::Const.Tactical.DetailFlag.Corpse, flip, false);
			decal.Scale = 0.9;
			decal.setBrightness(0.9);

			if (_fatalityType != ::Const.FatalityType.Decapitated) {
				decal = _tile.spawnDetail("bust_demon_hound_head_dead", ::Const.Tactical.DetailFlag.Corpse, flip);
				decal.Scale = 0.9;
				decal.setBrightness(0.9);
			} else if (_fatalityType == ::Const.FatalityType.Decapitated) {
				local layers = [
					"bust_demon_hound_head_dead"
				];

				local decap = ::Tactical.spawnHeadEffect(this.getTile(), layers, this.createVec(-20, 15), -90.0, "");
				decap[0].Scale = 0.9;
				decap[0].setHorizontalFlipping(true);
			}

			this.spawnTerrainDropdownEffect(_tile);
		}

		local deathLoot = this.getItems().getDroppableLoot(_killer);
		local tileLoot = this.getLootForTile(_killer, deathLoot);
		local corpse = this.generateCorpse(_tile, _fatalityType, _killer);
		this.dropLoot(_tile, tileLoot, !flip);

		if (_tile == null) {
			::Tactical.Entities.addUnplacedCorpse(corpse);
		} else {
			_tile.Properties.set("Corpse", corpse);
			::Tactical.Entities.addCorpse(_tile);
		}

		this.actor.onDeath(_killer, _skill, _tile, _fatalityType);
	}

	function generateCorpse(_tile, _fatalityType, _killer) {
		local corpse = clone ::Const.Corpse;
		corpse.Faction = this.getFaction();
		corpse.CorpseName = "A " + this.getName();
		corpse.Armor = this.m.BaseProperties.Armor;
		corpse.Items = this.getItems().prepareItemsForCorpse(_killer);
		corpse.IsHeadAttached = _fatalityType != ::Const.FatalityType.Decapitated;
		corpse.IsConsumable = false;
		corpse.IsResurrectable = false;
		if (_tile != null) {
			corpse.Tile = _tile;
		}
		return corpse;
	}

	// function setBrushes(_body, _spirit)
	// {
	// 	local body = "bust_demon_hound_0" + _body
	// 	local spirit = "bust_demon_hound_spirit_0" + _spirit
	// 	this.m.Items.getAppearance().Body = body;
	// 	this.getSprite("body").setBrush(body);
	// 	this.getSprite("head").setBrush(spirit);
	// 	this.getSprite("blur_1").setBrush(spirit);
	// 	this.getSprite("blur_2").setBrush(spirit);
	// 	if (_body == 2)
	// 	{
	// 		this.getSprite("injury_body").Visible = true;
	// 	}

	// }

	function onInit() {
		this.actor.onInit();
		this.setRenderCallbackEnabled(true);
		local b = this.m.BaseProperties;
		b.setValues(::Const.Tactical.Actor.LegendDemonHound);
		b.IsAffectedByNight = false;
		b.IsAffectedByInjuries = false;
		b.IsImmuneToBleeding = true;
		b.IsImmuneToPoison = true;
		b.IsAffectedByRain = false;
		this.m.ActionPoints = b.ActionPoints;
		this.m.Hitpoints = b.Hitpoints;
		this.m.CurrentProperties = clone b;
		this.m.ActionPointCosts = ::Const.SameMovementAPCost;
		this.m.FatigueCosts = ::Const.DefaultMovementFatigueCost;

		this.m.Items.getAppearance().Body = "bust_demon_hound_01";
		this.addSprite("socket").setBrush("bust_base_undead");
		this.addSprite("fog").setBrush("bust_ghost_fog_02");

		local body = this.addSprite("body");
		body.setBrush("bust_demon_hound_0" + ::Math.rand(1, 2));
		// body.Saturation = 1.0;
		// body.setBrightness(0.7);
		// body.varySaturation(0.25);
		// body.varyColor(0.2, 0.2, 0.2);

		this.addSprite("injury");
		local injury = this.addSprite("injury_body");
		injury.Visible = false;
		injury.setBrush("bust_demon_hound_injury");

		local blur_1 = this.addSprite("blur_1");
		blur_1.setBrush("bust_demon_hound_spirit_01");
		blur_1.varySaturation(0.25);
		blur_1.varyColor(0.2, 0.2, 0.2);
		local blur_2 = this.addSprite("blur_2");
		blur_2.setBrush("bust_demon_hound_spirit_01");
		blur_2.varySaturation(0.25);
		blur_2.varyColor(0.2, 0.2, 0.2);
		local blur_3 = this.addSprite("blur_3");
		blur_3.setBrush("bust_demon_hound_spirit_01");
		blur_3.varySaturation(0.25);
		blur_3.varyColor(0.2, 0.2, 0.2);
		this.addDefaultStatusSprites();
		this.getSprite("status_rooted").Scale = 0.55;
		this.setSpriteOffset("status_rooted", this.createVec(-5, -5));
		::Legends.Traits.grant(this, ::Legends.Trait.RacialSkeleton);
		::Legends.Actives.grant(this, ::Legends.Active.LegendDemonHoundBite);
		::Legends.Effects.grant(this, ::Legends.Effect.LegendDemonHoundAuraSource);
		::Legends.Perks.grant(this, ::Legends.Perk.Pathfinder);
		::Legends.Perks.grant(this, ::Legends.Perk.LegendWindReader);
		::Legends.Perks.grant(this, ::Legends.Perk.Fearsome);
		if (::Legends.isLegendaryDifficulty()) {
			::Legends.Perks.grant(this, ::Legends.Perk.Nimble);
		}

	}

	function onRender() {
		this.actor.onRender();

		if (this.m.RestoreSpritesAfterTeleport && !this.isHiddenToPlayer()) {
			this.m.RestoreSpritesAfterTeleport = false;
			this.fadeToStoredColors(300);
			::Time.scheduleEvent(::TimeUnit.Virtual, 300, this, this.onFadeDone);
		}

		if (this.m.DistortTargetA == null) {
			this.m.DistortTargetA = this.createVec(::Math.rand(0, 8) - 4, ::Math.rand(0, 8) - 4);
			this.m.DistortAnimationStartTimeA = ::Time.getVirtualTimeF();
		}

		if (this.moveSpriteOffset("blur_1", this.m.DistortTargetPrevA, this.m.DistortTargetA, 3.8, this.m.DistortAnimationStartTimeA)) {
			this.m.DistortAnimationStartTimeA = ::Time.getVirtualTimeF();
			this.m.DistortTargetPrevA = this.m.DistortTargetA;
			this.m.DistortTargetA = this.createVec(::Math.rand(0, 8) - 4, ::Math.rand(0, 8) - 4);
		}

		if (this.m.DistortTargetB == null) {
			this.m.DistortTargetB = this.createVec(::Math.rand(0, 8) - 4, ::Math.rand(0, 8) - 4);
			this.m.DistortAnimationStartTimeB = ::Time.getVirtualTimeF();
		}

		if (this.moveSpriteOffset("blur_2", this.m.DistortTargetPrevB, this.m.DistortTargetB, 4.9000001, this.m.DistortAnimationStartTimeB)) {
			this.m.DistortAnimationStartTimeB = ::Time.getVirtualTimeF();
			this.m.DistortTargetPrevB = this.m.DistortTargetB;
			this.m.DistortTargetB = this.createVec(::Math.rand(0, 8) - 4, ::Math.rand(0, 8) - 4);
		}

		if (this.m.DistortTargetC == null) {
			this.m.DistortTargetC = this.createVec(::Math.rand(0, 8) - 4, ::Math.rand(0, 8) - 4);
			this.m.DistortAnimationStartTimeC = ::Time.getVirtualTimeF();
		}

		if (this.moveSpriteOffset("blur_3", this.m.DistortTargetPrevC, this.m.DistortTargetC, 4.3, this.m.DistortAnimationStartTimeC)) {
			this.m.DistortAnimationStartTimeC = ::Time.getVirtualTimeF();
			this.m.DistortTargetPrevC = this.m.DistortTargetC;
			this.m.DistortTargetC = this.createVec(::Math.rand(0, 8) - 4, ::Math.rand(0, 8) - 4);
		}
	}

	function onFactionChanged() {
		this.actor.onFactionChanged();
		local flip = isAlliedWithPlayer();
		getSprite("body").setHorizontalFlipping(flip);
		getSprite("injury").setHorizontalFlipping(flip);
		getSprite("fog").setHorizontalFlipping(flip);
		getSprite("blur_1").setHorizontalFlipping(flip);
		getSprite("blur_2").setHorizontalFlipping(flip);
		getSprite("blur_3").setHorizontalFlipping(flip);
	}

	function spawnFogEffect(_tile, _isBigger = false) {
		local effect = {
			Delay = 0,
			Quantity = 12,
			LifeTimeQuantity = 12,
			SpawnRate = 100,
			Brushes = [
				"explosion_01",
				"explosion_02",
				"explosion_03"
			],
			Stages = [
				{
					LifeTimeMin = 1.0,
					LifeTimeMax = 1.0,
					ColorMin = this.createColor("5a8ba95f"),
					ColorMax = this.createColor("5a8ba95f"),
					ScaleMin = _isBigger ? 1.0: 0.5,
					ScaleMax = _isBigger ? 1.0: 0.5,
					RotationMin = 0,
					RotationMax = 0,
					VelocityMin = 80,
					VelocityMax = 100,
					DirectionMin = this.createVec(-1.0, -1.0),
					DirectionMax = this.createVec(1.0, 1.0),
					SpawnOffsetMin = this.createVec(-10, -10),
					SpawnOffsetMax = this.createVec(10, 10),
					ForceMin = this.createVec(0, 0),
					ForceMax = this.createVec(0, 0)
				},
				{
					LifeTimeMin = 1.0,
					LifeTimeMax = 1.0,
					ColorMin = this.createColor("5a8ba92f"),
					ColorMax = this.createColor("5a8ba92f"),
					ScaleMin = _isBigger ? 0.9: 0.3,
					ScaleMax = _isBigger ? 0.9: 0.3,
					RotationMin = 0,
					RotationMax = 0,
					VelocityMin = 80,
					VelocityMax = 100,
					DirectionMin = this.createVec(-1.0, -1.0),
					DirectionMax = this.createVec(1.0, 1.0),
					ForceMin = this.createVec(0, 0),
					ForceMax = this.createVec(0, 0)
				},
				{
					LifeTimeMin = 0.1,
					LifeTimeMax = 0.1,
					ColorMin = this.createColor("ffffff00"),
					ColorMax = this.createColor("ffffff00"),
					ScaleMin = 0.1,
					ScaleMax = 0.1,
					RotationMin = 0,
					RotationMax = 0,
					VelocityMin = 80,
					VelocityMax = 100,
					DirectionMin = this.createVec(-1.0, -1.0),
					DirectionMax = this.createVec(1.0, 1.0),
					ForceMin = this.createVec(0, 0),
					ForceMax = this.createVec(0, 0)
				}
			]
		};
		::Tactical.spawnParticleEffect(false, effect.Brushes, _tile, effect.Delay, effect.Quantity, effect.LifeTimeQuantity, effect.SpawnRate, effect.Stages, this.createVec(0, 40));
	}
});
