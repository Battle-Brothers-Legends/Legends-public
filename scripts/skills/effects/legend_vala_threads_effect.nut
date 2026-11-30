this.legend_vala_threads_effect <- this.inherit("scripts/skills/skill", {
	m = {
		Stacks = 1
	},

	function create() {
		::Legends.Effects.onCreate(this, ::Legends.Effect.LegendValaThreads);
		this.m.Order = ::Const.SkillOrder.Last;
	}

	function getTooltip() {
		local tooltip = this.skill.getTooltip();
		tooltip.extend([
			{
				id = 6,
				type = "text",
				icon = "ui/icons/health.png",
				text = "[color=%negative%]-" + this.m.Stacks * 10 + "%[/color] Health"
			},
			{
				id = 6,
				type = "text",
				icon = "ui/icons/damage_received.png",
				text = "[color=%positive%]+" + this.m.Stacks * 10 + "%[/color] increased Damage received"
			}
		]);

		return tooltip;
	}

	function onUpdate(_properties) {
		if (this.getContainer().getActor().getHitpointsMax() > 1) {
			_properties.HitpointsMult *= 1.0 - (this.m.Stacks / 10.0);
		}
		_properties.DamageReceivedTotalMult *= 1.0 + (this.m.Stacks / 10.0);
	}

	function onRefresh() {
		if (this.m.Stacks < 5) {
			local actor = this.getContainer().getActor();
			++this.m.Stacks;
			this.spawnIcon("status_effect_78", actor.getTile());
			actor.getSkills().update();
			actor.setDirty(true);
		}
	}

	function onCombatFinished() {
		this.removeSelf();
	}

	function getActorHoverTooltip(_activeEntity, _stacks = 1) {
		return "[color=%negative%]-" + this.m.Stacks * 10 + "%[/color] " + ::Legends.Text.inlineIcons("health") + " [color=%positive%]+" + this.m.Stacks * 10 + "%[/color] " + ::Legends.Text.inlineIcons("damage_received");
	}
});
