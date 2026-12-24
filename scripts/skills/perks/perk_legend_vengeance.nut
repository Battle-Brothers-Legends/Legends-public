this.perk_legend_vengeance <- this.inherit("scripts/skills/skill", {
	m = {},

	function create() {
		::Legends.Perks.onCreate(this, ::Legends.Perk.LegendVengeance);
	}

	function swearVengeance(_user, _condition) {
		local vengeanceEffect = ::Legends.Effects.get(_user, ::Legends.Effect.LegendVengeance);
		if (_condition) {
			if (vengeanceEffect == null) {
				::Legends.Effects.grant(_user, ::Legends.Effect.LegendVengeance);
			} else {
				vengeanceEffect.m.Stacks += 1;
			}
		}
	}

	function onBeforeDamageReceived(_attacker, _skill, _hitInfo, _properties) {
		local actor = this.getContainer().getActor();
		if (!::Legends.S.isEntityNullOrDead(_attacker)) {
			this.swearVengeance(actor, !_attacker.isAlliedWith(actor));
		}
	}

	// other actor death part handled in actor's onOtherActorDeath
});
