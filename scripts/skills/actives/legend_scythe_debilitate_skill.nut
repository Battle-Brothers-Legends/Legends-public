this.legend_scythe_debilitate_skill <- this.inherit("scripts/skills/actives/legend_debilitate_skill", {
	m = {},
	function create() {
		this.legend_debilitate_skill.create();
		::Legends.Actives.onCreate(this, ::Legends.Active.LegendScytheDebilitate);
		this.m.MaxRange = 2;
		this.m.ActionPointCost = 6;
		this.m.FatigueCost = 25;
	}

	o.onAfterUpdate = function (_properties) {
		if (::Legends.Weapons.isCharacterWeaponSpecialized(_properties, this.getItem())) {
			this.m.ActionPointCost -= 1;
			this.m.FatigueCostMult = ::Const.Combat.WeaponSpecFatigueMult;
		}
	}
});
