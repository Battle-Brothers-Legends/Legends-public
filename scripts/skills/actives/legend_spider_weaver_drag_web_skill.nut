this.legend_spider_weaver_drag_web_skill <- this.inherit("scripts/skills/skill", {
	m = {
		Distance = 2
	},

	function create() {
		::Legends.Actives.onCreate(this, ::Legends.Active.LegendSpiderWeaverDragWeb);
		this.m.Description = "Haul in prey and drag a webbed opponent towards you. They stay caught in the web.";
		this.m.SoundOnUse = ::Legends.S.setSounds("sounds/enemies/dlc2/giant_spider_attack", 5);
		this.m.Type = ::Const.SkillType.Active;
		this.m.Order = ::Const.SkillOrder.UtilityTargeted;
		this.m.IsSerialized = false;
		this.m.IsActive = true;
		this.m.IsTargeted = true;
		this.m.IsStacking = false;
		this.m.IsAttack = false;
		this.m.IsRanged = true;
		this.m.IsIgnoredAsAOO = true;
		this.m.ActionPointCost = 4;
		this.m.FatigueCost = 15;
		this.m.MinRange = 2;
		this.m.MaxRange = 6;
		this.m.MaxLevelDifference = 4;
	}

	function getTooltip() {
		local tooltip = this.getDefaultUtilityTooltip();
		tooltip.extend([
			{
				id = 6,
				type = "text",
				icon = "ui/icons/vision.png",
				text = "Has a range of [color=%positive%]" + this.m.MaxRange + "[/color] tiles"
			},
			{
				id = 7,
				type = "text",
				icon = "ui/icons/special.png",
				text = "Drags an opponent caught in a web up to [color=%positive%]" + this.m.Distance + "[/color] tiles closer to you"
			},
			{
				id = 8,
				type = "text",
				icon = "ui/icons/special.png",
				text = "Can only be used on targets caught in a web"
			}
		]);
		return tooltip;
	}

	function getPulledToTile(_userTile, _targetTile) {
		local current = _targetTile;

		for (local step = 0; step < this.m.Distance; step++) {
			local best = null;

			for (local i = 0; i < 6; i++) {
				if (!current.hasNextTile(i)) {
					continue;
				}

				local tile = current.getNextTile(i);

				if (!tile.IsEmpty || ::Math.abs(tile.Level - current.Level) > 1 || tile.getDistanceTo(_userTile) >= current.getDistanceTo(_userTile)) {
					continue;
				}

				if (best == null || tile.Level < best.Level) {
					best = tile;
				}
			}

			if (best == null || best.getDistanceTo(_userTile) == 0) {
				break;
			}

			current = best;
		}

		return current.ID == _targetTile.ID ? null : current;
	}

	function onVerifyTarget(_originTile, _targetTile) {
		if (!this.skill.onVerifyTarget(_originTile, _targetTile)) {
			return false;
		}

		local target = _targetTile.getEntity();

		if (target.isAlliedWith(this.getContainer().getActor()) || !target.getSkills().hasSkill("effects.web") || target.getCurrentProperties().IsImmuneToKnockBackAndGrab) {
			return false;
		}

		return this.getPulledToTile(_originTile, _targetTile) != null;
	}

	function onUse(_user, _targetTile) {
		local target = _targetTile.getEntity();
		local pullToTile = this.getPulledToTile(_user.getTile(), _targetTile);

		if (pullToTile == null) {
			return false;
		}

		if (!_user.isHiddenToPlayer() && pullToTile.IsVisibleForPlayer) {
			::Tactical.EventLog.log(::Const.UI.getColorizedEntityName(_user) + " drags in " + ::Const.UI.getColorizedEntityName(target));
		}

		local skills = target.getSkills();
		skills.removeByID("effects.shieldwall");
		skills.removeByID("effects.spearwall");
		skills.removeByID("effects.riposte");
		::Tactical.State.handleInvoluntaryMovement(target, _user, _targetTile, pullToTile, this, null, null);
		return true;
	}

});
