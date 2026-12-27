this.perk_legend_big_game_hunter <- this.inherit("scripts/skills/skill", {
	m = {},

	function create() {
		::Legends.Perks.onCreate(this, ::Legends.Perk.LegendBigGameHunter);
		this.m.Type = ::Const.SkillType.Perk | ::Const.SkillType.StatusEffect;
	}

	function onUpdate(_properties) {
		this.m.Type = !this.getContainer().getActor().isPlacedOnMap() ? ::Const.SkillType.Perk : (::Const.SkillType.Perk | ::Const.SkillType.StatusEffect);
	}

	function onAnySkillUsed(_skill, _targetEntity, _properties) {
		if (_targetEntity == null) {
			return;
		}
		local actor = this.getContainer().getActor();
		if (!actor.isArmedWithRangedWeapon()) {
			return;
		}

		if (::Legends.FavoriteEnemy.getCategory(_targetEntity) == ::Legends.FavoriteEnemy.Types.Beast) {
			_properties.DamageRegularMult += 1.0 - _targetEntity.getHitpoints() / (_targetEntity.getHitpointsMax() * 1.0);
		} else {
			_properties.RangedDamageMult *= 1.1;
		}
	}
});
