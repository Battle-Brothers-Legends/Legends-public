this.perk_legend_ballistics <- this.inherit("scripts/skills/skill", {
	m = {
		BonusRange = 1,
		ApplicableSkills = [
			::Legends.Active.ShootBolt,
			::Legends.Active.ShootStake
		]
	},
	function create() {
		::Legends.Perks.onCreate(this, ::Legends.Perk.LegendBallistics);
	}

	function onAfterUpdate( _properties ) {
		local s = ::Legends.Actives.get(this, ::Legends.Active.FireHandgonne);
		if (s != null) {
			s.m.MaxRange += this.m.BonusRange;
			// The getTooltip() function in fire_handgonne_skill has logic to display this bonus
		}
	}

	function onAnySkillUsed( _skill, _targetEntity, _properties ) {
		if (_targetEntity == null) {
			return;
		}

		local actor = this.getContainer().getActor();
		// if the target or the user is off the map here (like being mid Rotation) then getTile() on them crashes the game
		if (!actor.isPlacedOnMap() || !_targetEntity.isPlacedOnMap()) {
			return;
		}

		_properties.DamageAdditionalWithEachTile += 2;
		local distance = actor.getTile().getDistanceTo(_targetEntity.getTile());
		foreach (skill in this.m.ApplicableSkills) {
			if (_skill.getID() == ::Legends.Actives.getID(skill)) {
				_properties.DamageDirectAdd += distance <= 3 ? 0.15 : 0.05;
			}
		}
	}

});

