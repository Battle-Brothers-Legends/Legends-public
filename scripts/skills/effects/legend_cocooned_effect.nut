this.legend_cocooned_effect <- this.inherit("scripts/skills/skill", {
	m = {},

	function create() {
		::Legends.Effects.onCreate(this, ::Legends.Effect.LegendCocooned);
		this.m.Description = "A thick cocoon of webbing holds this character in place and leaves them unable to act. To break free, the web will have to be cut by someone else.";
		this.m.Type = ::Const.SkillType.StatusEffect;
		this.m.IsActive = false;
		this.m.IsStacking = false;
		this.m.IsRemovedAfterBattle = true;
	}

	function isCocooned() {
		return this.getContainer().hasSkill("effects.web");
	}

	function isHidden() {
		return !this.isCocooned();
	}

	function getTooltip() {
		local tooltip = this.skill.getTooltip();
		tooltip.extend([
			{
				id = 10,
				type = "text",
				icon = "ui/icons/special.png",
				text = "[color=%negative%]Unable to act[/color] while trapped in a web"
			},
			{
				id = 11,
				type = "text",
				icon = "ui/icons/special.png",
				text = "[color=%negative%]Unable to break free[/color] on their own"
			}
		]);
		return tooltip;
	}

	function onUpdate(_properties) {
		if (this.isCocooned()) {
			_properties.IsStunned = true;
		}
	}

});
