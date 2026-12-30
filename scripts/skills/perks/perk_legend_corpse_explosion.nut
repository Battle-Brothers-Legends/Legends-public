this.perk_legend_corpse_explosion <- this.inherit("scripts/skills/skill", {
	m = {},

	function create() {
		::Legends.Perks.onCreate(this, ::Legends.Perk.LegendCorpseExplosion);
	}

	function onAdded() {
		if (!::Legends.Actives.has(this, ::Legends.Active.CorpseExplosion)) {
			::Legends.Actives.grant(this, ::Legends.Active.CorpseExplosion, function (_skill) {
				_skill.m.ActionPointCost = 6;
				_skill.m.FatigueCost = 30;
				_skill.m.MinRange = 1;
				_skill.m.MaxRange = 12;
			}.bindenv(this));
		}
	}

	function onRemoved() {
		::Legends.Actives.remove(this, ::Legends.Active.CorpseExplosion);
	}
});
