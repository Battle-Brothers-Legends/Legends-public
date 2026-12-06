this.legend_named_block_effect <- this.inherit("scripts/skills/skill", {
	m = {
		Bonus = 0
	},

	function create() {
		::Legends.Effects.onCreate(this, ::Legends.Effect.LegendNamedBlock);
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

	function onBeingAttacked (_attacker, _skill, _properties) {
		if (_skill == null) {
			return;
		}

		if (_skill.isRanged()) {
			return;
		}
		_properties.Block += this.m.Bonus;
	}

	function setBonus(_bonus) {
		this.m.Bonus = _bonus;
	}
});
