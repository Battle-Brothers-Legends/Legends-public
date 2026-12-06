this.legend_named_lifesong_effect <- this.inherit("scripts/skills/skill", {
	m = {
		Bonus = 0
	},

	function create() {
		::Legends.Effects.onCreate(this, ::Legends.Effect.LegendNamedLifesong);
		this.m.Order = ::Const.SkillOrder.Item;
		this.m.IsStacking = true;
		this.m.IsWeaponSkill = true;
		this.m.IsHidden = true;
	}

	function getTooltip() {
		return [
			{
				id = 1,
				type = "title",
				text = this.getName()
			},
			{
				id = 2,
				type = "description",
				text = this.getDescription()
			}
		];
	}

	function setBonus(_bonus) {
		this.m.Bonus = _bonus;
	}
});
