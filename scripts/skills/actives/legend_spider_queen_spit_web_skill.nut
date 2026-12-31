this.legend_spider_queen_spit_web_skill <- this.inherit("scripts/skills/actives/web_skill", {
	m = {},

	function create() {
		this.web_skill.create();
		::Legends.Actives.onCreate(this, ::Legends.Active.LegendSpiderQueenSpitWeb);
		this.m.Description = "Spit a web of silk at an opponent up to 2 tiles away, rooting them in place and halving their damage, defenses and initiative. Does no damage.";
		this.m.ActionPointCost = 6;
		this.m.MaxRange = 2;
		this.m.MaxLevelDifference = 1;
		this.m.IsDoingForwardMove = false;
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
			text = "Can be used again after [color=%negative%]1[/color] turn"
		});
		return tooltip;
	}

	function onUse(_user, _targetTile) {
		local ret = this.web_skill.onUse(_user, _targetTile);
		this.m.Cooldown = 2; // 1 full turn without it;
		return ret;
	}
});
