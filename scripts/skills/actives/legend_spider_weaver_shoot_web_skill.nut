this.legend_spider_weaver_shoot_web_skill <- this.inherit("scripts/skills/actives/web_skill", {
	m = {},

	function create() {
		this.web_skill.create();
		::Legends.Actives.onCreate(this, ::Legends.Active.LegendSpiderWeaverShootWeb);
		this.m.Description = "Shoot a web of silk at an opponent up to 5 tiles away, rooting them in place and halving their damage, defenses and initiative. Does no damage.";
		this.m.ActionPointCost = 6;
		this.m.MaxRange = 5;
		this.m.MaxLevelDifference = 4;
		this.m.IsDoingForwardMove = false;
		this.m.IsRanged = true;
	}

	function getTooltip() {
		local tooltip = this.web_skill.getTooltip();
		tooltip.push({
			id = 7,
			type = "text",
			icon = "ui/icons/vision.png",
			text = "Has a range of [color=%positive%]" + this.m.MaxRange + "[/color] tiles"
		});
		tooltip.push({
			id = 8,
			type = "text",
			icon = "ui/icons/special.png",
			text = "Roots the target in place and halves its damage, defenses and Initiative until it breaks free"
		});
		tooltip.push({
			id = 9,
			type = "text",
			icon = "ui/icons/special.png",
			text = "Can only be used once each turn"
		});
		return tooltip;
	}

	function onUse(_user, _targetTile) {
		local ret = this.web_skill.onUse(_user, _targetTile);
		this.m.Cooldown = 1; // once each turn;
		return ret;
	}
});
