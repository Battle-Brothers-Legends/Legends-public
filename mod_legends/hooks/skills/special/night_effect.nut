::mods_hookExactClass("skills/special/night_effect", function (o) {
	o.m.Vision <- 2;
	o.m.Stats <- 0.3;

	o.isHidden <- @() ! this.getContainer().getActor().getCurrentProperties().IsAffectedByNight;

	o.getTooltip = function () {
		local tooltip = this.skill.getTooltip();
		tooltip.extend([
			{
				id = 11,
				type = "text",
				icon = "ui/icons/vision.png",
				text = "[color=%negative%]-" + this.m.Vision + "[/color] Vision"
			},
			{
				id = 12,
				type = "text",
				icon = "ui/icons/ranged_skill.png",
				text = "[color=%negative%]-" + this.m.Stats * 100 + "%[/color] Ranged Skill"
			},
			{
				id = 13,
				type = "text",
				icon = "ui/icons/ranged_defense.png",
				text = "[color=%negative%]-" + this.m.Stats * 100 + "%[/color] Ranged Defense"
			}
		]);
		return tooltip;
	}

	o.getBonus <- function(){
		local trophy = this.getContainer().getActor().getItems().getItemAtSlot(::Const.ItemSlot.Accessory);
		local mitigation = trophy == null ? null : ::Legends.Items.NamedBeast.getField(trophy, "NightMitigation");
		local mult = mitigation == null ? 1.0 : 1.0 - mitigation * 0.01;
		this.m.Vision = ::Math.round(2 * mult);
		this.m.Stats = 0.3 * mult;
	}

	o.onUpdate = function (_properties) {
		if (_properties.IsAffectedByNight) {
			this.getBonus();
			_properties.Vision -= this.m.Vision;
			_properties.RangedSkillMult *= (1.0 - this.m.Stats);
			_properties.RangedDefenseMult *= (1.0 - this.m.Stats);
		}
	}

	o.getActorHoverTooltip <- function (_activeEntity, _stacks = 1) {
		return "[color=%negative%]-" + this.m.Vision + "[/color]" + ::Legends.Text.inlineIcons("vision") + ", [color=%negative%]-" + this.m.Stats * 100 + "%[/color] " + ::Legends.Text.inlineIcons(["ranged_skill", "ranged_defense"]);
	}
});
