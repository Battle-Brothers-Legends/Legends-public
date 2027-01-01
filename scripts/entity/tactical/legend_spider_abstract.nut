this.legend_spider_abstract <- this.inherit("scripts/entity/tactical/actor", {
	m = {
		Size = 1.0,
		SizeRange = [70, 90],
		Brush = "",
		BodyBrush = null,
		BodyScale = 1.0,
		HeadScale = 1.0,
		Bodies = 1,
		Heads = 1,
		Injuries = 1,
		Variant = 1,
		Stats = null,
		CorpseName = "A Webknecht",
		DistortTargetA = null,
		DistortTargetPrevA = this.createVec(0, 0),
		DistortTargetB = null,
		DistortTargetPrevB = this.createVec(0, 0),
		DistortTargetC = null,
		DistortTargetPrevC = this.createVec(0, 0),
		DistortAnimationStartTimeA = 0,
		IsFlipping = false
	},

	function create() {
		if (this.m.BodyBrush == null) {
			this.m.BodyBrush = this.m.Brush;
		}

		this.m.BloodType = ::Const.BloodType.Green;
		this.m.XP = this.m.Stats.XP;
		this.m.BloodSplatterOffset = this.createVec(0, 0);
		this.m.DecapitateSplatterOffset = this.createVec(20, -15);
		this.m.DecapitateBloodAmount = 1.0;
		this.m.ConfidentMoraleBrush = "icon_confident_orcs";
		this.m.ExcludedInjuries = [
			"injury.fractured_hand",
			"injury.crushed_finger",
			"injury.fractured_elbow",
			"injury.smashed_hand",
			"injury.broken_arm",
			"injury.cut_arm_sinew",
			"injury.cut_arm",
			"injury.split_hand",
			"injury.pierced_hand",
			"injury.pierced_arm_muscles",
			"injury.burnt_hands"
		];
		this.actor.create();
		this.m.Sound[::Const.Sound.ActorEvent.DamageReceived] = ::Legends.S.setSounds("sounds/enemies/dlc2/giant_spider_hurt", 7);
		this.m.Sound[::Const.Sound.ActorEvent.Death] = ::Legends.S.setSounds("sounds/enemies/dlc2/giant_spider_death", 8);
		this.m.Sound[::Const.Sound.ActorEvent.Flee] = ::Legends.S.setSounds("sounds/enemies/dlc2/giant_spider_flee", 4);
		this.m.Sound[::Const.Sound.ActorEvent.Idle] = ::Legends.S.setSounds("sounds/enemies/dlc2/giant_spider_idle", 16);
		this.m.Sound[::Const.Sound.ActorEvent.Move] = this.m.Sound[::Const.Sound.ActorEvent.Idle];
		this.m.SoundVolume[::Const.Sound.ActorEvent.Move] = 0.7;
		this.m.SoundVolume[::Const.Sound.ActorEvent.Idle] = 2.0;
		this.m.SoundPitch = ::Math.rand(95, 105) * 0.01;
	}

	function playSound(_type, _volume, _pitch = 1.0) {
		if (_type == ::Const.Sound.ActorEvent.Move && ::Math.rand(1, 100) <= 33) {
			return;
		}

		this.actor.playSound(_type, _volume, _pitch);
	}

	function onRender() {
		this.actor.onRender();

		if (this.m.DistortTargetA == null) {
			this.m.DistortTargetA = this.m.IsFlipping ? this.createVec(0, 1.0 * this.m.Size) : this.createVec(0, -1.0 * this.m.Size);
			this.m.DistortTargetB = !this.m.IsFlipping ? this.createVec(-0.5 * this.m.Size, 0) : this.createVec(0.5 * this.m.Size, 0);
			this.m.DistortTargetC = !this.m.IsFlipping ? this.createVec(0.5 * this.m.Size, 0) : this.createVec(-0.5 * this.m.Size, 0);
			this.m.DistortAnimationStartTimeA = ::Time.getVirtualTimeF() - ::Math.rand(10, 100) * 0.01;
		}

		this.moveSpriteOffset("legs_back", this.m.DistortTargetPrevB, this.m.DistortTargetB, 1.0, this.m.DistortAnimationStartTimeA);
		this.moveSpriteOffset("legs_front", this.m.DistortTargetPrevC, this.m.DistortTargetC, 1.0, this.m.DistortAnimationStartTimeA);
		this.moveSpriteOffset("body", this.m.DistortTargetPrevA, this.m.DistortTargetA, 1.0, this.m.DistortAnimationStartTimeA);
		this.moveSpriteOffset("body_detail", this.m.DistortTargetPrevA, this.m.DistortTargetA, 1.0, this.m.DistortAnimationStartTimeA);
		this.moveSpriteOffset("injury", this.m.DistortTargetPrevA, this.m.DistortTargetA, 1.0, this.m.DistortAnimationStartTimeA);

		if (this.moveSpriteOffset("head", this.m.DistortTargetPrevA, this.m.DistortTargetA, 1.0, this.m.DistortAnimationStartTimeA)) {
			this.m.DistortAnimationStartTimeA = ::Time.getVirtualTimeF();
			this.m.DistortTargetPrevA = this.m.DistortTargetA;
			this.m.DistortTargetA = this.m.IsFlipping ? this.createVec(0, 1.0 * this.m.Size) : this.createVec(0, -1.0 * this.m.Size);
			this.m.DistortTargetPrevB = this.m.DistortTargetB;
			this.m.DistortTargetB = !this.m.IsFlipping ? this.createVec(-0.5 * this.m.Size, 0) : this.createVec(0.5 * this.m.Size, 0);
			this.m.DistortTargetPrevC = this.m.DistortTargetC;
			this.m.DistortTargetC = !this.m.IsFlipping ? this.createVec(0.5 * this.m.Size, 0) : this.createVec(-0.5 * this.m.Size, 0);
			this.m.IsFlipping = !this.m.IsFlipping;
		}
	}

	function onDeath(_killer, _skill, _tile, _fatalityType) {
		local flip = ::Math.rand(0, 100) < 50;

		if (_tile != null) {
			this.m.IsCorpseFlipped = flip;
			local body = this.getSprite("body");
			local head = this.getSprite("head");
			local headBrush = this.m.Brush + "_head_0" + ::Math.min(this.m.Variant, this.m.Heads) + "_dead";
			local bodyScale = 0.9 * this.m.Size * this.m.BodyScale;
			local headScale = 0.9 * this.m.Size * this.m.HeadScale;
			local decal = _tile.spawnDetail(this.m.BodyBrush + "_body_01_dead", ::Const.Tactical.DetailFlag.Corpse, flip);
			decal.Color = body.Color;
			decal.Saturation = body.Saturation;
			decal.Scale = bodyScale;

			if (_fatalityType != ::Const.FatalityType.Decapitated) {
				decal = _tile.spawnDetail(headBrush, ::Const.Tactical.DetailFlag.Corpse, flip);
				decal.Color = head.Color;
				decal.Saturation = head.Saturation;
				decal.Scale = headScale;
			} else {
				local decap = ::Tactical.spawnHeadEffect(this.getTile(), [headBrush], this.createVec(-50, -10), 0.0, "bust_spider_head_01_dead_bloodpool");
				decap[0].Color = head.Color;
				decap[0].Saturation = head.Saturation;
				decap[0].Scale = headScale;
			}

			if (_skill && _skill.getProjectileType() == ::Const.ProjectileType.Arrow) {
				decal = _tile.spawnDetail("bust_spider_body_01_dead_arrows", ::Const.Tactical.DetailFlag.Corpse, flip);
				decal.Scale = bodyScale;
			}

			if (_fatalityType == ::Const.FatalityType.Disemboweled) {
				decal = _tile.spawnDetail("bust_spider_gut", ::Const.Tactical.DetailFlag.Corpse, flip);
				decal.Scale = bodyScale;
			} else if (_fatalityType == ::Const.FatalityType.Smashed) {
				decal = _tile.spawnDetail("bust_spider_skull", ::Const.Tactical.DetailFlag.Corpse, flip);
				decal.Scale = bodyScale;
			}

			this.spawnTerrainDropdownEffect(_tile);
			this.spawnFlies(_tile);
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
		corpse.CorpseName = this.m.CorpseName;
		corpse.IsHeadAttached = _fatalityType != ::Const.FatalityType.Decapitated;
		corpse.IsConsumable = false;
		corpse.Tile = _tile;
		corpse.Items = this.getItems().prepareItemsForCorpse(_killer);
		return corpse;
	}

	function onInit() {
		this.actor.onInit();
		this.setRenderCallbackEnabled(true);
		local b = this.m.BaseProperties;
		b.setValues(this.m.Stats);
		b.IsAffectedByNight = false;
		b.IsImmuneToDisarm = true;
		b.IsImmuneToPoison = true;
		this.m.ActionPoints = b.ActionPoints;
		this.m.Hitpoints = b.Hitpoints;
		this.m.CurrentProperties = clone b;
		this.m.ActionPointCosts = ::Const.DefaultMovementAPCost;
		this.m.FatigueCosts = ::Const.DefaultMovementFatigueCost;
		this.m.MaxTraversibleLevels = 3;
		this.m.Variant = ::Math.rand(1, this.m.Bodies);
		this.addSprite("socket").setBrush("bust_base_beasts");
		local legs_back = this.addSprite("legs_back");
		legs_back.setBrush(this.m.Brush + "_legs_back");
		local body = this.addSprite("body");
		body.setBrush(this.m.BodyBrush + "_body_0" + this.m.Variant);

		if (::Math.rand(0, 100) < 90) {
			body.varySaturation(0.3);
		}

		if (::Math.rand(0, 100) < 90) {
			body.varyColor(0.1, 0.1, 0.1);
		}

		if (::Math.rand(0, 100) < 90) {
			body.varyBrightness(0.1);
		}

		this.addSprite("body_detail").Visible = false;
		local legs_front = this.addSprite("legs_front");
		legs_front.setBrush(this.m.Brush + "_legs_front");
		legs_front.Color = body.Color;
		legs_front.Saturation = body.Saturation;
		legs_back.Color = body.Color;
		legs_back.Saturation = body.Saturation;
		local head = this.addSprite("head");
		head.setBrush(this.m.Brush + "_head_0" + ::Math.min(this.m.Variant, this.m.Heads));
		head.Color = body.Color;
		head.Saturation = body.Saturation;
		local injury = this.addSprite("injury");
		injury.Visible = false;
		injury.setBrush(this.m.BodyBrush + "_0" + ::Math.min(this.m.Variant, this.m.Injuries) + "_injured");
		this.addDefaultStatusSprites();
		this.getSprite("status_rooted").Scale = 0.65;
		this.setSpriteOffset("status_rooted", this.createVec(7, 10));
		this.setSpriteOffset("status_stunned", this.createVec(0, -20));
		this.setSpriteOffset("arrow", this.createVec(0, -20));
		this.setSize(::Math.rand(this.m.SizeRange[0], this.m.SizeRange[1]) * 0.01);
		::Legends.S.scaleBaseProperties(b);
	}

	function setSize(_s) {
		this.m.Size = _s;
		this.m.DecapitateBloodAmount = _s * 0.75;
		local bodyScale = _s * this.m.BodyScale;
		local offset = this.createVec(0, -10.0 * (1.0 - bodyScale));

		foreach (sprite in ["body", "body_detail", "head", "injury", "legs_back", "legs_front"]) {
			this.getSprite(sprite).Scale = bodyScale;
			this.setSpriteOffset(sprite, offset);
		}

		this.getSprite("head").Scale = _s * this.m.HeadScale;
		this.getSprite("status_rooted").Scale = bodyScale * 0.65;
		this.getSprite("status_rooted_back").Scale = bodyScale * 0.65;
		this.setSpriteOffset("status_rooted", this.createVec(7, 10 - 10.0 * (1.0 - bodyScale)));
		this.setSpriteOffset("status_rooted_back", this.createVec(7, 10 - 10.0 * (1.0 - bodyScale)));
	}

});
