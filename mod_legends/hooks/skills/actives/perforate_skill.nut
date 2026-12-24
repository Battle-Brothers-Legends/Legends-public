::mods_hookExactClass("skills/actives/perforate_skill", function (o) {
	o.onAfterUpdate = function (_properties) {
		if (::Legends.Weapons.isCharacterWeaponSpecialized(_properties, this.getItem())) {
			this.m.ActionPointCost -= 1;
		}
		this.m.FatigueCostMult = ::Legends.Weapons.isCharacterWeaponSpecialized(_properties, this.getItem()) ? ::Const.Combat.WeaponSpecFatigueMult : 1.0;
	}

	o.onUse = function (_user, _targetTile) {
		this.spawnAttackEffect(_targetTile, ::Const.Tactical.AttackEffectStab);
		local target = _targetTile.getEntity();
		local injuryCount = target.getSkills().getAllSkillsOfType(::Const.SkillType.TemporaryInjury).len();
		local ret = this.attackEntity(_user, target);
		local timeDelay = 200;

		if ((::Tactical.TurnSequenceBar.getActiveEntity() == null || ::Tactical.TurnSequenceBar.getActiveEntity().getID() == _user.getID()) && (!_user.isHiddenToPlayer() || _targetTile.IsVisibleForPlayer)) {
			this.m.IsDoingAttackMove = false;
			this.getContainer().setBusy(true);
			::Time.scheduleEvent(::TimeUnit.Virtual, 150, this.onAdditionalAttack, {
				User = _user,
				Skill = this,
				Target = target,
				IsLast = injuryCount < 1
			});

			for (local i = 0; i < injuryCount; i = ++i) {
				::Time.scheduleEvent(::TimeUnit.Virtual, timeDelay + ::Math.rand(0, 55), this.onAdditionalAttack, {
					User = _user,
					Skill = this,
					Target = target,
					IsLast = i == injuryCount - 1
				});
				timeDelay += 150;
			}

			return true;
		} else {
			for (local i = 0; i < injuryCount; i++) {
				if (!::Legends.S.isEntityNullOrDead(target)) {
					::Sound.play(::Legends.Array.rand(this.m.SoundOnUse), ::Const.Sound.Volume.Skill, _user.getPos());
					ret = this.attackEntity(_user, target) || ret;
				}
			}

			return ret;
		}
	}
});
