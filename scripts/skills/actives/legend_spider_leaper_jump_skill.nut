this.legend_spider_leaper_jump_skill <- this.inherit("scripts/skills/skill", {
	m = {},

	function create() {
		::Legends.Actives.onCreate(this, ::Legends.Active.LegendSpiderLeaperJump);
		this.m.Description = "Jump up to 4 tiles away, clearing anything and anyone in between.";
		this.m.SoundOnUse = ["sounds/combat/jump_01.wav"];
		this.m.Type = ::Const.SkillType.Active;
		this.m.Order = ::Const.SkillOrder.Any;
		this.m.IsSerialized = false;
		this.m.IsActive = true;
		this.m.IsTargeted = true;
		this.m.IsTargetingActor = false;
		this.m.IsVisibleTileNeeded = false;
		this.m.IsStacking = false;
		this.m.IsAttack = false;
		this.m.IsIgnoredAsAOO = true;
		this.m.IsDisengagement = true;
		this.m.ActionPointCost = 8;
		this.m.FatigueCost = 20;
		this.m.MinRange = 1;
		this.m.MaxRange = 4;
		this.m.MaxLevelDifference = 2;
	}

	function getTooltip() {
		local tooltip = this.getDefaultUtilityTooltip();
		tooltip.push({
			id = 6,
			type = "text",
			icon = "ui/icons/vision.png",
			text = "Has a range of [color=%positive%]" + this.m.MaxRange + "[/color] tiles and ignores anything in between"
		});
		tooltip.push({
			id = 7,
			type = "text",
			icon = "ui/icons/special.png",
			text = "Leaves a Zone of Control without triggering free attacks"
		});
		if (this.getContainer().getActor().getCurrentProperties().IsRooted) {
			tooltip.push({
				id = 9,
				type = "text",
				icon = "ui/tooltips/warning.png",
				text = "[color=%negative%]Cannot be used while rooted[/color]"
			});
		}
		return tooltip;
	}

	function isUsable() {
		return this.skill.isUsable() && !this.getContainer().getActor().getCurrentProperties().IsRooted;
	}

	function onVerifyTarget(_originTile, _targetTile) {
		return this.skill.onVerifyTarget(_originTile, _targetTile) && _targetTile.IsEmpty;
	}

	function onUse(_user, _targetTile) {
		::Tactical.getNavigator().teleport(_user, _targetTile, null, null, false);
		return true;
	}
});
