this.legend_basilisk_peck_skill <- this.inherit("scripts/skills/skill", {
	m = {
		DamageArmorMult = 1.85,
	},
	function create()
	{
		::Legends.Actives.onCreate(this, ::Legends.Active.LegendBasiliskPeck);
		this.m.Description = "no touch birb";
		this.m.KilledString = "Pecked to death";
		this.m.SoundOnUse = ::Legends.S.setSounds("sounds/combat/hammer_strike", 3);
		this.m.SoundOnHit = ::Legends.S.setSounds("sounds/combat/hammer_strike_hit", 3);
		this.m.SoundVolume = 1.1;
		this.m.Type = ::Const.SkillType.Active;
		this.m.Order = ::Const.SkillOrder.OffensiveTargeted;
		this.m.IsSerialized = false;
		this.m.IsActive = true;
		this.m.IsTargeted = true;
		this.m.IsStacking = false;
		this.m.IsAttack = true;
		// this.m.IsTooCloseShown = true;
		// this.m.IsWeaponSkill = true;
		this.m.InjuriesOnBody = ::Const.Injury.BluntBody;
		this.m.InjuriesOnHead = ::Const.Injury.BluntHead;
		this.m.DirectDamageMult = 0.5; //ignore armour multi.
		this.m.HitChanceBonus = 0;
		this.m.ActionPointCost = 6;
		this.m.FatigueCost = 20;
		this.m.MinRange = 1;
		this.m.MaxRange = 1;
		this.m.ChanceDecapitate = 0;
		this.m.ChanceDisembowel = 0;
		this.m.ChanceSmash = 50;
	}

	function getExpectedDamage( _target )
	{
		local ret = this.skill.getExpectedDamage(_target);
		ret.HitpointDamage = ::Math.max(10, ret.HitpointDamage);
		ret.TotalDamage = ::Math.max(10, ret.TotalDamage);
		return ret;
	}

	function onUse( _user, _targetTile )
	{
		this.spawnAttackEffect(_targetTile, ::Const.Tactical.AttackEffectBash);
		local target = _targetTile.getEntity();
		return this.attackEntity(_user, target);
	}

	function onScheduledTargetHit (_info) {
		_info.Properties.DamageMinimum = ::Math.max(_info.Properties.DamageMinimum, 10);
		_info.Properties.DamageRegularMin += 50;
		_info.Properties.DamageRegularMax += 75;
		_info.Properties.DamageArmorMult *= this.m.DamageArmorMult;
		this.skill.onScheduledTargetHit(_info);
	}
});

