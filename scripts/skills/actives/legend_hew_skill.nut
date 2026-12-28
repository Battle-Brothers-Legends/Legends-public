this.legend_hew_skill <- this.inherit("scripts/skills/skill", {
	m = {
		ApplyHead = false,
		SoundsA = ::Legends.S.setSounds("sounds/combat/cleave_hit_hitpoints", 3),
		SoundsB = ::Legends.S.setSounds("sounds/combat/chop_hit", 3)
	},

	function create() {
		::Legends.Actives.onCreate(this, ::Legends.Active.LegendHew);
		this.m.Description = "An overhead strike that bears the full force on the targets entire body.";
		this.m.KilledString = "Hewed";
		this.m.SoundOnUse = ::Legends.S.setSounds("sounds/combat/overhead_strike", 3);
		this.m.SoundOnHit = ::Legends.S.setSounds("sounds/combat/execute_hit", 3);
		this.m.Type = ::Const.SkillType.Active;
		this.m.Order = ::Const.SkillOrder.OffensiveTargeted;
		this.m.IsSerialized = false;
		this.m.IsActive = true;
		this.m.IsTargeted = true;
		this.m.IsStacking = false;
		this.m.IsAttack = true;
		this.m.IsIgnoredAsAOO = false;
		this.m.IsWeaponSkill = true;
		this.m.InjuriesOnBody = ::Const.Injury.CuttingBody;
		this.m.InjuriesOnHead = ::Const.Injury.CuttingHead;
		this.m.DirectDamageMult = 0.25;
		this.m.ActionPointCost = 6;
		this.m.FatigueCost = 15;
		this.m.MinRange = 1;
		this.m.MaxRange = 1;
		this.m.ChanceDecapitate = 99;
		this.m.ChanceDisembowel = 99;
		this.m.ChanceSmash = 0;
	}

	function getTooltip() {
		local tooltip = this.getDefaultTooltip();

		local specialized = this.getContainer().getActor().getCurrentProperties().IsSpecializedInCleavers;
		local dmg = specialized ? 20 : 10;
		tooltip.push({
			id = 8,
			type = "text",
			icon = "ui/icons/special.png",
			text = "Inflicts additional stacking [color=%damage%]%_damage%[/color] bleeding damage per turn, for 2 turns",
			param = [["_damage", dmg]]
		});
		tooltip.push({
			id = 6,
			type = "text",
			icon = "ui/icons/special.png",
			text = "Hits both head and body"
		});
		return tooltip;
	}

	function onAfterUpdate(_properties) {
		this.m.FatigueCostMult = _properties.IsSpecializedInCleavers ? ::Const.Combat.WeaponSpecFatigueMult : 1.0;
	}

	function onUse(_user, _targetTile) {
		local targetEntity = _targetTile.getEntity();

		if (::Legends.S.isEntityNullOrDead(targetEntity)) {
			return false;
		}

		local hp = targetEntity.getHitpoints();
		this.m.ApplyHead = true;
		this.spawnAttackEffect(_targetTile, ::Const.Tactical.AttackEffectChop);
		local success = this.attackEntity(_user, targetEntity);

		this.m.ApplyHead = false;
		::Time.scheduleEvent(::TimeUnit.Virtual, 10, this.followUpAttack.bindenv(this), {
			User = _user,
			TargetTile = _targetTile,
			TargetEntity = targetEntity,
			Success = success
		});

		if (!::Legends.S.isEntityNullOrDead(targetEntity) && success) {
			::Legends.S.applyBleed(targetEntity, _user, hp, this.m.SoundsA, this.m.SoundsB);
		}

		return success;
	}

	function followUpAttack(_tag) {
		if (_tag.Success && !_tag.TargetTile.IsEmpty && !::Legends.S.isEntityNullOrDead(_tag.User, _tag.TargetEntity) && this.getContainer() != null) {
			local hp = _tag.TargetEntity.getHitpoints();
			local p = this.getContainer().buildPropertiesForUse(this, _tag.TargetEntity);
			local hitInfo = clone ::Const.Tactical.HitInfo;
			local damageMult = p.MeleeDamageMult * p.DamageTotalMult;
			local damageRegular = ::Math.rand(p.DamageRegularMin, p.DamageRegularMax) * p.DamageRegularMult;
			local damageArmor = ::Math.rand(p.DamageRegularMin, p.DamageRegularMax) * p.DamageArmorMult;
			local damageDirect = ::Math.minf(1.0, p.DamageDirectMult * (this.m.DirectDamageMult + p.DamageDirectAdd + p.DamageDirectMeleeAdd));
			hitInfo.DamageRegular = damageRegular * damageMult;
			hitInfo.DamageArmor = damageArmor * damageMult;
			hitInfo.DamageDirect = damageDirect;
			hitInfo.BodyPart = ::Const.BodyPart.Body;
			hitInfo.BodyDamageMult = 1.0;
			hitInfo.FatalityChanceMult = 1.0;
			_tag.TargetEntity.onDamageReceived(_tag.User, this, hitInfo);
			::Legends.S.applyBleed(_tag.TargetEntity, _tag.User, hp, this.m.SoundsA, this.m.SoundsB);
		}
	}

	function onAnySkillUsed(_skill, _targetEntity, _properties) {
		if (_skill != this) {
			return;
		}

		if (this.m.ApplyHead) {
			_properties.HitChance[::Const.BodyPart.Head] = 100;
		}

		_properties.DamageTooltipMinMult *= 2.0;
		_properties.DamageTooltipMaxMult *= 2.0;

		if (_targetEntity != null && _properties.IsSpecializedInCleavers) {
			_properties.DamageTotalMult *= 0.8;
		} else {
			_properties.DamageTotalMult *= 0.7;
		}
	}
});
