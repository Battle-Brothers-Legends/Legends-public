this.legend_buckler_bash_skill <- this.inherit("scripts/skills/skill", {
	m = {},

	function create() {
		::Legends.Actives.onCreate(this, ::Legends.Active.LegendBucklerBash);
		this.m.Description = "A quick punch forward with a solid buckler. Anyone hit with a blow like this will be dazed and gasping for air, unable to put full force behind their blows for two turns.";
		this.m.KilledString = "Bashed to death";
		this.m.SoundOnUse = ::Legends.S.setSounds("sounds/combat/cudgel", 3);
		this.m.SoundOnHit = ::Legends.S.setSounds("sounds/combat/cudgel_hit", 4);
		this.m.SoundVolume = 1.25;
		this.m.Type = ::Const.SkillType.Active;
		this.m.Order = ::Const.SkillOrder.UtilityTargeted;
		this.m.IsSerialized = false;
		this.m.IsActive = true;
		this.m.IsTargeted = true;
		this.m.IsStacking = false;
		this.m.IsAttack = true;
		this.m.IsIgnoredAsAOO = true;
		this.m.IsWeaponSkill = false;
		this.m.InjuriesOnBody = ::Const.Injury.BluntBody;
		this.m.InjuriesOnHead = ::Const.Injury.BluntHead;
		this.m.DirectDamageMult = 0.2;
		this.m.ActionPointCost = 4;
		this.m.FatigueCost = 10;
		this.m.MinRange = 1;
		this.m.MaxRange = 1;
		this.m.ChanceDecapitate = 0;
		this.m.ChanceDisembowel = 0;
		this.m.ChanceSmash = 33;
		this.m.HitChanceBonus = 10;
	}

	function getTooltip() {
		local ret = this.getDefaultTooltip();
		local fatPerHit = (this.getContainer().getActor().getCurrentProperties().FatigueDealtPerHitMult + 1) * ::Const.Combat.FatigueReceivedPerHit;
		ret.push({
			id = 6,
			type = "text",
			icon = "ui/icons/special.png",
			text = "Inflicts [color=%damage%]%_fatPerHit%[/color] extra fatigue",
			param = [["_fatPerHit", fatPerHit]]
		});
		ret.push({
			id = 7,
			type = "text",
			icon = "ui/icons/special.png",
			text = "Has a [color=%positive%]100%[/color] chance to apply [color=%status%]Baffled[/color] on a hit"
		});
		return ret;
	}

	function onAfterUpdate(_properties) {
		this.m.FatigueCostMult = _properties.IsSpecializedInShields ? ::Const.Combat.WeaponSpecFatigueMult : 1.0;
		if (::Legends.Perks.has(this, ::Legends.Perk.ShieldBash)) {
			this.m.ActionPointCost -= 2;
		}
	}

	function onUse(_user, _targetTile) {
		local target = _targetTile.getEntity();
		this.spawnAttackEffect(_targetTile, ::Const.Tactical.AttackEffectBash);
		local success = this.attackEntity(_user, target);

		if (!_user.isAlive() || _user.isDying()) {
			return success;
		}

		if (success && target.isAlive() && !target.getCurrentProperties().IsImmuneToDaze) {
			::Legends.Effects.grant(target, ::Legends.Effect.LegendBaffled);

			if (!_user.isHiddenToPlayer() && _targetTile.IsVisibleForPlayer) {
				::Tactical.EventLog.log(::Const.UI.getColorizedEntityName(_user) + " struck a blow that leaves " + ::Const.UI.getColorizedEntityName(target) + " baffled");
			}
		}

		return success;
	}

	function onAnySkillUsed(_skill, _targetEntity, _properties) {
		if (_skill != this) {
			return;
		}
		_properties.DamageRegularMin = this.getItem().m.RegularDamage;
		_properties.DamageRegularMax = this.getItem().m.RegularDamageMax;
		_properties.DamageArmorMult = 0.5;
		_properties.FatigueDealtPerHitMult += 1.0;
		local bonus = _properties.IsSpecializedInShields ? 15 : 0;
		_properties.MeleeSkill += this.addHitChanceBonus(bonus);
		if (::Legends.Perks.has(this, ::Legends.Perk.ShieldBash)) {
			_properties.DamageArmorMult = 1.0;
			_properties.DamageDirectAdd += 0.1;
			_properties.DamageTotalMult *= 1.50;
		}
		if (::Legends.Perks.has(this, ::Legends.Perk.LegendAmbidextrous)) {
			_properties.DamageRegularMin += 5;
			_properties.DamageRegularMax += 5;
		}
	}

	function onAnySkillExecuted(_skill, _targetTile, _targetEntity, _forFree) {
		local actor = this.getContainer().getActor();
		if (!actor.getCurrentProperties().IsSpecializedInShields || _skill.getID() == ::Legends.Actives.getID(::Legends.Active.Lunge)) {
			return;
		}

		if (_skill == this || !_skill.m.IsAttack) {
			return;
		}

		if (!_forFree) {
			::Legends.S.delayEvaluationForFollowUp(actor, this);
			::Time.scheduleEvent(::TimeUnit.Virtual, ::Const.Combat.RiposteDelay, function (_skill) {
				if (!::Legends.S.isEntityNullOrDead(actor, _targetEntity) && _targetEntity.isPlacedOnMap()) {
					_skill.executeFollowUpAttack({
						TargetTile = _targetEntity.getTile(),
						Skill = this
					});
				}
			}.bindenv(this), this);
		}
	}

	function executeFollowUpAttack(_info) {
		if (::Legends.S.isNull(_info.Skill)) {
			::logWarning("buckler bash is null for follow up attack for some reason");
			return;
		}

		if (_info.Skill.getContainer().getActor().getTile().getDistanceTo(_info.TargetTile) > _info.Skill.getMaxRange()) {
			return;
		}

		::Const.SkillCounter++;
		_info.Skill.m.IsExecutingOffhand = true;
		_info.Skill.useForFree(_info.TargetTile);
	}
});
