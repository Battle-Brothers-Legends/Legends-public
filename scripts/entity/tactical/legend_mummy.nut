this.legend_mummy <- this.inherit("scripts/entity/tactical/actor", {
	m = {
		ResurrectionValue = 2.0,
		ResurrectionChance = 33,
		ResurrectWithScript = "scripts/entity/tactical/legend_mummy",
		IsResurrectingOnFatality = false,
		IsResurrectable = true
	},

	function create() {
		this.m.Type = ::Const.EntityType[this.m.Entity];
		this.m.XP = ::Const.Tactical.Actor[this.m.Entity].XP;
		this.m.BloodType = ::Const.BloodType.Bones;
		this.m.MoraleState = ::Const.MoraleState.Ignore;
		this.actor.create();
		this.m.Sound[::Const.Sound.ActorEvent.DamageReceived] = ::Legends.S.setSounds("sounds/enemies/mummy_hurt", 2);
		this.m.Sound[::Const.Sound.ActorEvent.Death] = ::Legends.S.setSounds("sounds/enemies/mummy_die", 4);
		this.m.Sound[::Const.Sound.ActorEvent.Resurrect] = ::Legends.S.setSounds("sounds/enemies/skeleton_rise", 4);
		this.m.Sound[::Const.Sound.ActorEvent.Idle] = ::Legends.S.setSounds("sounds/enemies/mummy_idle", 3);
		this.m.Sound[::Const.Sound.ActorEvent.Move] = ::Legends.S.setSounds("sounds/enemies/mummy_idle", 3);
		this.getFlags().add("undead");
		this.getFlags().add("skeleton");
	}

	function playSound(_type, _volume, _pitch = 1.0) {
		if (_type != ::Const.Sound.ActorEvent.Move || ::Math.rand(1, 100) <= 50) {
			this.actor.playSound(_type, _volume, _pitch);
		}
	}

	function onDeath(_killer, _skill, _tile, _fatalityType) {
		if (_killer != null) {
			::Legends.Effects.grant(_killer, ::Legends.Effect.LegendCurseOfTheMummy);
		}
		local appearance = this.getItems().getAppearance();
		local targetScale = 0.9;
		local flip = ::Math.rand(1, 100) < 50;
		this.m.IsCorpseFlipped = flip;
		local isResurrectable = _fatalityType != ::Const.FatalityType.Decapitated && this.m.IsResurrectable;
		local corpse = clone ::Const.Corpse;

		if (_tile != null) {
			local sprite_body = this.getSprite("body");
			local sprite_head = this.getSprite("head");
			//local sprite_face = this.getSprite("face");
			local decal = _tile.spawnDetail(sprite_body.getBrush().Name + "_dead", ::Const.Tactical.DetailFlag.Corpse, flip, false, ::Const.Combat.HumanCorpseOffset);
			decal.Color = sprite_body.Color;
			decal.Saturation = sprite_body.Saturation;
			decal.Scale = targetScale;

			if (appearance.CorpseArmor != "") {
				local armorDecal;

				if (this.doesBrushExist(appearance.CorpseArmor + "_skeleton")) {
					armorDecal = appearance.CorpseArmor + "_skeleton";
				} else {
					armorDecal = appearance.CorpseArmor;
				}

				local decal = _tile.spawnDetail(armorDecal, ::Const.Tactical.DetailFlag.Corpse, flip, false, ::Const.Combat.HumanCorpseOffset);
				decal.Scale = targetScale;
			}

			local helmetLowerLayers = [
				"HelmetLayerVanityLowerCorpse",
				"HelmetLayerVanity2LowerCorpse"
			];
			local helmetLayers = [
				"HelmetCorpse",
				"HelmetLayerHelmLowerCorpse",
				"HelmetLayerTopLowerCorpse",
				"HelmetLayerHelmCorpse",
				"HelmetLayerTopCorpse",
				"HelmetLayerVanityCorpse",
				"HelmetLayerVanity2Corpse"
			];

			if (_fatalityType != ::Const.FatalityType.Decapitated) {
				foreach (layer in helmetLowerLayers) {
					if (appearance[layer] != "") {
						local decal = _tile.spawnDetail(appearance[layer], ::Const.Tactical.DetailFlag.Corpse, flip, false, ::Const.Combat.HumanCorpseOffset);
						decal.Scale = targetScale;
					}
				}

				if (!appearance.HideCorpseHead) {
					local decal = _tile.spawnDetail(sprite_head.getBrush().Name + "_dead", ::Const.Tactical.DetailFlag.Corpse, flip, false, ::Const.Combat.HumanCorpseOffset);
					decal.Color = sprite_head.Color;
					decal.Saturation = sprite_head.Saturation;
					decal.Scale = targetScale;
				}

				//if (!appearance.HideCorpseHead)
				//{
				//	local decal = _tile.spawnDetail(sprite_face.getBrush().Name + "_dead", ::Const.Tactical.DetailFlag.Corpse, flip, false, ::Const.Combat.HumanCorpseOffset);
				//	decal.Color = sprite_face.Color;
				//	decal.Saturation = sprite_face.Saturation;
				//	decal.Scale = targetScale;
				//}

				foreach (layer in helmetLayers) {
					if (appearance[layer] != "") {
						local decal = _tile.spawnDetail(appearance[layer], ::Const.Tactical.DetailFlag.Corpse, flip, false, ::Const.Combat.HumanCorpseOffset);
						decal.Scale = targetScale;
					}
				}
			} else if (_fatalityType == ::Const.FatalityType.Decapitated) {
				local layers = [];

				//uncomment this and the one lower if we ever fix offsets on helms to accommodate decap heads having hats
				//foreach (layer in helmetLowerLayers) {
				//	if (appearance[layer] != "") {
				//		layers.push(appearance[layer]);
				//	}
				//}

				if (!appearance.HideCorpseHead) {
					layers.push(sprite_head.getBrush().Name + "_dead");
				}

				if (!appearance.HideCorpseHead) {
					//layers.push(sprite_face.getBrush().Name + "_dead");
				}

				//foreach (layer in helmetLayers) {
				//	if (appearance[layer] != "") {
				//		layers.push(appearance[layer]);
				//	}
				//}

				local decap = ::Tactical.spawnHeadEffect(this.getTile(), layers, this.createVec(-20, 15), -90.0, "");
				local idx = 0;
				//foreach (layer in helmetLowerLayers) {
				//	if (appearance[layer] != "") {
				//		decap[idx].Scale = targetScale;
				//		decap[idx].setHorizontalFlipping(true);
				//		idx = ++idx;
				//	}
				//}

				if (!appearance.HideCorpseHead) {
					decap[idx].Color = sprite_head.Color;
					decap[idx].Saturation = sprite_head.Saturation;
					decap[idx].Scale = targetScale;
					decap[idx].setHorizontalFlipping(true);
					idx = ++idx;
				}

				//foreach (layer in helmetLayers) {
				//	if (appearance[layer] != "") {
				//		decap[idx].Scale = targetScale;
				//		decap[idx].setHorizontalFlipping(true);
				//		idx = ++idx;
				//	}
				//}

			}

			if (_skill && _skill.getProjectileType() == ::Const.ProjectileType.Arrow) {
				local armorDecal;

				if (appearance.CorpseArmor != "" && this.doesBrushExist(appearance.CorpseArmor + "_skeleton")) {
					armorDecal = appearance.CorpseArmor + "_skeleton_arrows";
				} else if (appearance.CorpseArmor != "") {
					armorDecal = appearance.CorpseArmor + "_arrows";
				} else {
					armorDecal = appearance.Corpse + "_arrows";
				}

				if (this.doesBrushExist(armorDecal)) {
					decal = _tile.spawnDetail(armorDecal, ::Const.Tactical.DetailFlag.Corpse, flip, false, ::Const.Combat.HumanCorpseOffset);
					decal.Saturation = 0.85;
				}
			} else if (_skill && _skill.getProjectileType() == ::Const.ProjectileType.Javelin) {
				local armorDecal;

				if (appearance.CorpseArmor != "" && this.doesBrushExist(appearance.CorpseArmor + "_skeleton")) {
					armorDecal = appearance.CorpseArmor + "_skeleton_javelin";
				} else if (appearance.CorpseArmor != "") {
					armorDecal = appearance.CorpseArmor + "_javelin";
				} else {
					armorDecal = appearance.Corpse + "_javelin";
				}

				if (this.doesBrushExist(armorDecal)) {
					decal = _tile.spawnDetail(armorDecal, ::Const.Tactical.DetailFlag.Corpse, flip, false, ::Const.Combat.HumanCorpseOffset);
					decal.Saturation = 0.85;
				}
			}

			this.spawnTerrainDropdownEffect(_tile);
			local custom = {
				//Face = sprite_face.getBrush().Name,
				Head = sprite_body.getBrush().Name,
				Body = sprite_body.getBrush().Name,
				BodyColor = sprite_body.Color,
				BodySaturation = sprite_body.Saturation
			};
			corpse.Type = this.m.ResurrectWithScript;
			corpse.Faction = this.getFaction();
			corpse.CorpseName = (this.m.IsGeneratingKillName ? ::Const.Strings.getArticleCapitalized(this.getName()) : "") + this.getName();
			corpse.Tile = _tile;
			corpse.Value = this.m.ResurrectionValue;
			corpse.Armor = this.m.BaseProperties.Armor;
			corpse.Items = this.getItems();
			corpse.Color = sprite_body.Color;
			corpse.Saturation = sprite_body.Saturation;
			corpse.Custom = custom;
			corpse.IsHeadAttached = _fatalityType != ::Const.FatalityType.Decapitated;
			corpse.IsConsumable = false;

			if (isResurrectable) {
				corpse.IsResurrectable = true;
			}

			//_tile.Properties.set("Corpse", corpse);
			//::Tactical.Entities.addCorpse(_tile);
		}

		local deathLoot = this.getItems().getDroppableLoot(_killer);
		local tileLoot = this.getLootForTile(_killer, deathLoot);
		this.dropLoot(_tile, tileLoot, !flip);

		if (_tile == null) {
			::Tactical.Entities.addUnplacedCorpse(corpse);
		} else {
			_tile.Properties.set("Corpse", corpse);
			::Tactical.Entities.addCorpse(_tile);
		}

		this.actor.onDeath(_killer, _skill, _tile, _fatalityType);
	}

	function onResurrected(_info) {
		if (_info.Custom != null) {
			//local face = this.getSprite("face");
			local head = this.getSprite("head");
			local body = this.getSprite("body");
			//face.setBrush(_info.Custom.Face);

			body.setBrush(_info.Custom.Body);
			body.Color = _info.Custom.BodyColor;
			body.Saturation = _info.Custom.BodySaturation;
		}

		this.actor.onResurrected(_info);
		this.m.IsResurrected = true;
		this.pickupMeleeWeaponAndShield(this.getTile());
		this.getSkills().update();
		this.m.XP /= 4;
		local tile = this.getTile();

		for (local i = 0; i < 6; i++) {
			if (tile.hasNextTile(i)) {
				local otherTile = tile.getNextTile(i);

				if (!otherTile.IsOccupiedByActor) {
				} else {
					local otherActor = otherTile.getEntity();
					local numEnemies = otherTile.getZoneOfControlCountOtherThan(otherActor.getAlliedFactions());

					if (otherActor.m.MaxEnemiesThisTurn < numEnemies && !otherActor.isAlliedWith(this)) {
						local difficulty = ::Math.maxf(10.0, 50.0 - this.getXPValue() * 0.1);
						otherActor.checkMorale(-1, difficulty);
						otherActor.m.MaxEnemiesThisTurn = numEnemies;
					}
				}
			}
		}
	}

	function onFactionChanged() {
		this.actor.onFactionChanged();
		local flip = !this.isAlliedWithPlayer();
		this.getSprite("body").setHorizontalFlipping(flip);
		this.getSprite("injury_body").setHorizontalFlipping(flip);
		this.getSprite("armor").setHorizontalFlipping(flip);
		this.getSprite("armor_layer_chain").setHorizontalFlipping(flip);
		this.getSprite("armor_layer_plate").setHorizontalFlipping(flip);
		this.getSprite("armor_layer_tabard").setHorizontalFlipping(flip);
		this.getSprite("armor_layer_cloak").setHorizontalFlipping(flip);
		this.getSprite("armor_upgrade_back").setHorizontalFlipping(flip);
		this.getSprite("head").setHorizontalFlipping(flip);
		//this.getSprite("face").setHorizontalFlipping(flip);
		this.getSprite("injury").setHorizontalFlipping(flip);
		foreach (a in ::Const.CharacterSprites.Helmets) {
			if (!this.hasSprite(a)) {
				continue;
			}
			this.getSprite(a).setHorizontalFlipping(flip);
		}

		this.getSprite("body_blood").setHorizontalFlipping(flip);
		this.getSprite("dirt").setHorizontalFlipping(flip);
	}

	function onInit() {
		this.actor.onInit();
		this.addSprite("socket").setBrush("bust_base_undead");
		local body = this.addSprite("body");
		body.setBrush("bust_mummy_body_0" + ::Math.rand(1, 2));
		body.setHorizontalFlipping(true);
		// body.Saturation = 0.8;

		// if (::Math.rand(0, 100) < 75)
		// {
		// 	body.varySaturation(0.2);
		// }

		// if (::Math.rand(0, 100) < 90)
		// {
		// 	body.varyColor(0.025, 0.025, 0.025);
		// }

		this.m.BloodColor = body.Color;
		this.m.BloodSaturation = body.Saturation;
		local injury_body = this.addSprite("injury_body");
		injury_body.Visible = false;

		if (this.doesBrushExist(body.getBrush().Name + "_injured")) {
			injury_body.setBrush(body.getBrush().Name + "_injured");
			injury_body.setHorizontalFlipping(true);
		}

		this.addSprite("armor");
		this.addSprite("armor_layer_chain");
		this.addSprite("armor_layer_plate");
		this.addSprite("armor_layer_tabard");
		this.addSprite("armor_layer_cloak");
		this.addSprite("armor_upgrade_back");

		local head = this.addSprite("head");
		//head.setBrush("bust_skeleton_head_03");
		local headVariant = ::Math.rand(1, 7);
		head.setBrush("bust_mummy_head_0" + headVariant);
		head.Color = body.Color;
		head.Saturation = body.Saturation;
		local injury = this.addSprite("injury");
		injury.setBrush(headVariant > 4 ? "bust_mummy_head_injured" : "bust_skeleton_head_injured");

		//local face = this.addSprite("face");
		//face.setBrush("mummy_head_0" + ::Math.rand(1, 4));

		foreach (a in ::Const.CharacterSprites.Helmets) {
			this.addSprite(a);
		}

		local body_blood = this.addSprite("body_blood");
		body_blood.setBrush("bust_body_bloodied_02");
		body_blood.setHorizontalFlipping(true);
		body_blood.Visible = false;
		local body_dirt = this.addSprite("dirt");
		body_dirt.setBrush("bust_body_dirt_02");
		body_dirt.setHorizontalFlipping(true);
		body_dirt.Visible = ::Math.rand(1, 100) <= 33;
		this.addDefaultStatusSprites();
		this.getSprite("status_rooted").Scale = 0.55;
		local b = this.m.BaseProperties;
		b.setValues(::Const.Tactical.Actor[this.m.Entity]);
		b.IsAffectedByNight = false;
		b.IsAffectedByInjuries = false;
		b.IsImmuneToBleeding = true;
		b.IsImmuneToPoison = true;
		this.m.ActionPoints = b.ActionPoints;
		this.m.Hitpoints = b.Hitpoints;
		this.m.ActionPointCosts = ::Const.DefaultMovementAPCost;
		this.m.FatigueCosts = ::Const.DefaultMovementFatigueCost;
		this.m.CurrentProperties = clone b;
		::Legends.Traits.grant(this, ::Legends.Trait.RacialLegendMummy);
		::Legends.Effects.grant(this, ::Legends.Effect.DoubleGrip);
		::Legends.Actives.grant(this, ::Legends.Active.HandToHand);
		::Legends.Perks.grant(this, ::Legends.Perk.Rotation);
		::Legends.Perks.grant(this, ::Legends.Perk.BattleForged);
		::Legends.Perks.grant(this, ::Legends.Perk.SteelBrow);
		if (!::Tactical.State.isScenarioMode() && ::World.getTime().Days >= ::Const.World.Scaling.AncientDead.LegendsSkeletonShieldSpecDay) {
			::Legends.Perks.grant(this, ::Legends.Perk.ShieldExpert);
		}
		::Legends.Perks.grant(this, ::Legends.Perk.Fearsome);
	}
});
