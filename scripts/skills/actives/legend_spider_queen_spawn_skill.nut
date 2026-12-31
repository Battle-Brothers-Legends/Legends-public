this.legend_spider_queen_spawn_skill <- this.inherit("scripts/skills/skill", {
	m = {
		Cooldown = 0
	},

	function create() {
		::Legends.Actives.onCreate(this, ::Legends.Active.LegendSpiderQueenSpawn);
		this.m.Description = "Bring forth a cluster of spiderlings on every free tile around you.";
		this.m.SoundOnUse = ::Legends.S.setSounds("sounds/enemies/dlc2/giant_spider_egg_spawn", 4);
		this.m.Type = ::Const.SkillType.Active;
		this.m.Order = ::Const.SkillOrder.Any;
		this.m.IsSerialized = false;
		this.m.IsActive = true;
		this.m.IsTargeted = false;
		this.m.IsStacking = false;
		this.m.IsAttack = false;
		this.m.ActionPointCost = 8;
		this.m.FatigueCost = 20;
		this.m.MinRange = 0;
		this.m.MaxRange = 0;
	}

	function getTooltip() {
		local tooltip = this.getDefaultUtilityTooltip();
		tooltip.push({
			id = 6,
			type = "text",
			icon = "ui/icons/special.png",
			text = "Spawns an allied Spider Cluster on every free tile next to you"
		});
		tooltip.push({
			id = 7,
			type = "text",
			icon = "ui/icons/special.png",
			text = "Can be used again after [color=%negative%]2[/color] turns"
		});
		if (this.m.Cooldown != 0) {
			tooltip.push({
				id = 9,
				type = "text",
				icon = "ui/tooltips/warning.png",
				text = "[color=%negative%]Can not be used for another " + this.m.Cooldown + " turn(s)[/color]"
			});
		} else if (this.getContainer().getActor().isPlacedOnMap() && this.getFreeTiles().len() == 0) {
			tooltip.push({
				id = 9,
				type = "text",
				icon = "ui/tooltips/warning.png",
				text = "[color=%negative%]Needs a free tile next to you[/color]"
			});
		}
		return tooltip;
	}

	function getFreeTiles() {
		local ret = [];
		local myTile = this.getContainer().getActor().getTile();
		for (local i = 0; i < 6; i++) {
			if (!myTile.hasNextTile(i)) {
				continue;
			}

			local tile = myTile.getNextTile(i);
			if (tile.IsEmpty && ::Math.abs(tile.Level - myTile.Level) <= 1) {
				ret.push(tile);
			}
		}
		return ret;
	}

	function isUsable() {
		return this.skill.isUsable() && this.m.Cooldown == 0 && this.getFreeTiles().len() != 0;
	}

	function onTurnStart() {
		this.m.Cooldown = ::Math.max(0, this.m.Cooldown - 1);
	}

	function onCombatFinished() {
		this.m.Cooldown = 0;
	}

	function onUse(_user, _targetTile) {
		this.m.Cooldown = 3; // 2 full turns without it
		foreach (tile in this.getFreeTiles()) {
			local spawn = ::Tactical.spawnEntity("scripts/entity/tactical/enemies/legend_spider_cluster", tile.Coords);
			spawn.setFaction(_user.getFaction());
			spawn.m.XP = spawn.m.XP / 2;
		}
		return true;
	}
});
