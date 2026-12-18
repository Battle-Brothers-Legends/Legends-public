::mods_hookExactClass("entity/tactical/enemies/lindwurm_tail", function (o) {
	local onInit = o.onInit;
	o.onInit = function () {
		onInit();
		local b = this.m.BaseProperties;
		b.IsAffectedByRain = false;
		::Legends.Perks.remove(this, ::Legends.Perk.HoldOut);
		if (::Legends.isLegendaryDifficulty()) {
			b.Hitpoints *= 1.5;
			this.m.ActionPoints = b.ActionPoints + 5;
			::Legends.Perks.grant(this, ::Legends.Perk.LegendMuscularity);
			::Legends.Perks.grant(this, ::Legends.Perk.Pathfinder);
			::Legends.Perks.grant(this, ::Legends.Perk.KillingFrenzy);
			::Legends.Traits.grant(this, ::Legends.Trait.Fearless);
		}
		this.getFlags().add("tail");

		local skills = this.getSkills();
		local skills_add = skills.add;
		skills.add = function (_skill, _order = 0) {
			if ((_skill.getID() in this.getActor().m.Body.m.EffectsSharedWithTailLookup || _skill.getID() == ::Legends.Effects.getID(::Legends.Effect.LegendChoked)) && (!("IsFromHead" in _skill.m) || !_skill.m.IsFromHead)) {
				return;
			}
			skills_add(_skill, _order);
		}.bindenv(skills);
	}

	local onDamageReceived = o.onDamageReceived;
	o.onDamageReceived = function (_attacker, _skill, _hitInfo) {
		if (!this.isAlive() || (_hitInfo.DamageRegular == 0 && _hitInfo.DamageArmor == 0)) {
			return 0;
		}

		local bodyRacial = ::Legends.Traits.get(this.m.Body, ::Legends.Trait.RacialLindwurm);
		if (bodyRacial != null) {
			bodyRacial.m.IsDamageFromTail = true;
		}
		local ret = onDamageReceived(_attacker, _skill, _hitInfo);
		if (bodyRacial != null) {
			bodyRacial.m.IsDamageFromTail = false;
		}

		return ret;
	}
});
