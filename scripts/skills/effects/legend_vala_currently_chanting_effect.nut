this.legend_vala_currently_chanting_effect <- this.inherit("scripts/skills/skill", {
	m = {},

	function create() {
		::Legends.Effects.onCreate(this, ::Legends.Effect.LegendValaCurrentlyChanting);
		this.m.Description = "Vala is currently chanting";
		this.m.Order = ::Const.SkillOrder.VeryLast + 6;
		this.m.IsRemovedAfterBattle = true;
	}

	function onUpdate(_properties) {
		_properties.TargetAttractionMult *= 1.33;
	}

	function onRemoved() {
		local actor = this.getContainer().getActor();
		::Legends.Effects.remove(actor, ::Legends.Effect.LegendValaChantDisharmony);
		::Legends.Effects.remove(actor, ::Legends.Effect.LegendValaChantFury);
		::Legends.Effects.remove(actor, ::Legends.Effect.LegendValaChantSenses);
	}
});
