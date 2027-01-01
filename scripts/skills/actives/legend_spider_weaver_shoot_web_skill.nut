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

		if (this.getContainer().getActor().isEngagedInMelee()) {
			tooltip.push({
				id = 11,
				type = "text",
				icon = "ui/tooltips/warning.png",
				text = "[color=%negative%]Can not be used because this character is engaged in melee[/color]"
			});
		}

		if (this.getContainer().getActor().getCurrentProperties().IsSpecializedInNetCasting) {
			tooltip.push({
				id = 10,
				type = "text",
				icon = "ui/icons/special.png",
				text = "Has a chance to also web opponents next to the target, based on Ranged Skill and Ranged Defense"
			});
		}
		return tooltip;
	}

	function isUsable() {
		return this.web_skill.isUsable() && !this.getContainer().getActor().isEngagedInMelee();
	}

	function onUse(_user, _targetTile) {
		local ret = this.web_skill.onUse(_user, _targetTile);
		local properties = _user.getCurrentProperties();

		if (properties.IsSpecializedInNetCasting && ret != false) {
			local chance = properties.getRangedSkill() + properties.getRangedDefense();
			local successes = 1.0;

			for (local i = 0; i < 6; i++) {
				if (!_targetTile.hasNextTile(i)) {
					continue;
				}

				local next = _targetTile.getNextTile(i);

				if (!next.IsOccupiedByActor || ::Math.abs(next.Level - _targetTile.Level) > 1) {
					continue;
				}

				local entity = next.getEntity();

				if (entity.isAlliedWith(_user) || entity.getCurrentProperties().IsRooted) {
					continue;
				}

				if (::Math.rand(1, 100) < ::Math.floor(chance / (successes + 1.0))) {
					successes += (this.web_skill.onUse(_user, next) != false ? 1.0 : 0.0);
				}
			}
		}

		this.m.Cooldown = 1; // once each turn;
		return ret;
	}
});
