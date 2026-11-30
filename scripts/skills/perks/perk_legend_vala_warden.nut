this.perk_legend_vala_warden <- this.inherit("scripts/skills/skill", {
	m = {
		WardenSummonSpent = false,
		WardenEntity = null
	},

	function create() {
		::Legends.Perks.onCreate(this, ::Legends.Perk.LegendValaWarden);
		this.m.Description = "Each individual has a Warden spirit that follows their soul from birth to death.";
		this.m.Type = ::Const.SkillType.Perk | ::Const.SkillType.StatusEffect;
		this.m.Order = ::Const.SkillOrder.VeryLast + 10;
		this.m.IsSerialized = true;
	}

	function isHidden() {
		return ::Legends.S.isNull(this.m.WardenEntity);
	}

	function getWarden() {
		return this.m.WardenEntity;
	}

	function getTooltip() {
		local tooltip = this.skill.getTooltip();
		tooltip.extend([
			{
				id = 6,
				type = "progressbar",
				icon = "ui/icons/health.png",
				value = this.m.WardenEntity.m.CurrentProperties.Hitpoints,
				valueMax = this.m.WardenEntity.m.CurrentProperties.Hitpoints,
				text = "" + this.m.WardenEntity.m.CurrentProperties.Hitpoints
				style = "hitpoints-slim"
			},
			{
				id = 7,
				type = "progressbar",
				icon = "ui/icons/initiative.png",
				value = this.m.WardenEntity.m.CurrentProperties.Initiative,
				valueMax = this.m.WardenEntity.m.CurrentProperties.Initiative,
				text = "" + this.m.WardenEntity.m.CurrentProperties.Initiative,
				style = "neutral-slim"
			},
			{
				id = 8,
				type = "progressbar",
				icon = "ui/icons/melee_skill.png",
				value = this.m.WardenEntity.m.CurrentProperties.MeleeSkill,
				valueMax = this.m.WardenEntity.m.CurrentProperties.MeleeSkill,
				text = "" + this.m.WardenEntity.m.CurrentProperties.MeleeSkill,
				style = "neutral-slim"
			},
			{
				id = 9,
				type = "progressbar",
				icon = "ui/icons/ranged_skill.png",
				value = this.m.WardenEntity.m.CurrentProperties.RangedSkill,
				valueMax = this.m.WardenEntity.m.CurrentProperties.RangedSkill,
				text = "" + this.m.WardenEntity.m.CurrentProperties.RangedSkill
				style = "neutral-slim"
			},
			{
				id = 10,
				type = "progressbar",
				icon = "ui/icons/melee_defense.png",
				value = this.m.WardenEntity.m.CurrentProperties.MeleeDefense,
				valueMax = this.m.WardenEntity.m.CurrentProperties.MeleeDefense,
				text = "" + this.m.WardenEntity.m.CurrentProperties.MeleeDefense
				style = "neutral-slim"
			},
			{
				id = 11,
				type = "progressbar",
				icon = "ui/icons/ranged_defense.png",
				value = this.m.WardenEntity.m.CurrentProperties.RangedDefense,
				valueMax = this.m.WardenEntity.m.CurrentProperties.RangedDefense,
				text = "" + this.m.WardenEntity.m.CurrentProperties.RangedDefense
				style = "neutral-slim"
			}
		]);
		if (this.getContainer().getActor().getSkills().hasEffect(::Legends.Effect.LegendValaSpiritualBond)) {
			tooltip.push({
				id = 12,
				type = "text",
				icon = "ui/icons/special.png",
				text = "Absorbs [color=%positive%]" + ::Math.min(50, ::Math.round(10.0 + (this.getContainer().getActor().getBravery() / 4.0))) + "%[/color] of the Vala\'s incoming health damage."
			});
		}
		return tooltip;
	}

	function onDeath(_fatalityType) {
		if (::Legends.S.isNull(this.m.WardenEntity)) {
			return;
		}
		this.m.WardenEntity.killSilently();
		this.m.WardenEntity = null;
	}

	function findTileToSpawnWarden() {
		local actor = this.getContainer().getActor();
		if (!actor.isPlacedOnMap()) {
			return null;
		}
		local EmptyTiles = [];
		local populateTiles = function (_tile, _emptyTiles) {
			if (_tile.IsEmpty) {
				_emptyTiles.push(_tile);
			}
		};
		::Tactical.queryTilesInRange(actor.getTile(), 1, 3, false, [], populateTiles, EmptyTiles);
		if (EmptyTiles.len() != 0) {
			return EmptyTiles[::Math.rand(0, EmptyTiles.len() - 1)];
		}
		return null;
	}

	function summonWarden() {
		if (this.m.WardenSummonSpent == false && ::Legends.S.isNull(this.m.WardenEntity)) {
			local WardenSpawnTile = this.findTileToSpawnWarden();
			if (WardenSpawnTile != null) {
				local entity = ::Tactical.spawnEntity("scripts/entity/tactical/legend_vala_warden_script", WardenSpawnTile.Coords.X, WardenSpawnTile.Coords.Y);
				entity.setName(this.getContainer().getActor().m.Name + "\'s Warden");
				entity.setFaction(::Const.Faction.PlayerAnimals);
				entity.setVala(this.getContainer().getActor());
				entity.setWardenStats(this.getContainer().getActor().getBravery());
				this.m.WardenEntity = ::WeakTableRef(entity);
				this.m.WardenSummonSpent = true;
				if (this.getContainer().getActor().getSkills().hasPerk(::Legends.Perk.LegendValaSpiritualBond)) {
					if (!this.getContainer().getActor().getSkills().hasEffect(::Legends.Effect.LegendValaSpiritualBond)) {
						::Legends.Effects.grant(this, ::Legends.Effect.LegendValaSpiritualBond, function (_effect) {
							_effect.setVala(this);
						}.bindenv(this));
					}
				}
				local effect = {
					Delay = 0,
					Quantity = 12,
					LifeTimeQuantity = 12,
					SpawnRate = 100,
					Brushes = [
						"bust_ghost_01"
					],
					Stages = [
						{
							LifeTimeMin = 1.0,
							LifeTimeMax = 1.0,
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
							LifeTimeMin = 1.0,
							LifeTimeMax = 1.0,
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
				::Tactical.spawnParticleEffect(false, effect.Brushes, this.m.WardenEntity.getTile(), effect.Delay, effect.Quantity, effect.LifeTimeQuantity, effect.SpawnRate, effect.Stages, this.createVec(0, 40));
				::Sound.play("sounds/enemies/ghost_death_01.wav");
			}
		}
	}

	function onCombatStarted() {
		this.m.WardenSummonSpent = false;
		this.summonWarden();
	}

	function onCombatFinished() {
		this.m.WardenEntity = null;
	}
});
