this.legend_nightmare_touch_skill <- this.inherit("scripts/skills/skill", {
	m = {},
	function create()
	{
		::Legends.Actives.onCreate(this, ::Legends.Active.LegendNightmareTouch);
		this.m.Description = "";
		this.m.KilledString = "Died of terror";
		this.m.SoundOnUse = ::Legends.S.setSounds("sounds/enemies/dlc2/alp_nightmare", 6);
		this.m.IsUsingActorPitch = true;
		this.m.Type = ::Const.SkillType.Active;
		this.m.Order = ::Const.SkillOrder.OffensiveTargeted;
		this.m.Delay = 400;
		this.m.IsSerialized = false;
		this.m.IsActive = true;
		this.m.IsTargeted = true;
		this.m.IsStacking = false;
		this.m.IsAttack = true;
		this.m.IsUsingHitchance = false;
		this.m.IsIgnoredAsAOO = true;
		this.m.DirectDamageMult = 1.0;
		this.m.ActionPointCost = 9;
		this.m.FatigueCost = 10;
		this.m.MinRange = 1;
		this.m.MaxRange = 1;
		this.m.BlockBypass = 1.0;
	}

	function getDamage( _actor )
	{
		return ::Math.max(5, 24 - ::Math.floor(_actor.getCurrentProperties().getBravery() * 0.25));
	}

	function onUse( _user, _targetTile )
	{
		local tag = {
			User = _user,
			TargetTile = _targetTile
		};
		::Time.scheduleEvent(::TimeUnit.Virtual, 400, this.onDelayedEffect.bindenv(this), tag);
		return true;
	}

	function onUpdate( _properties )
	{
		_properties.DamageRegularMin += 10;
		_properties.DamageRegularMax += 20;
		_properties.IsIgnoringArmorOnAttack = true;
	}

	function onDelayedEffect( _tag )
	{
		local _targetTile = _tag.TargetTile;
		local _user = _tag.User;
		this.attackEntity(_user, _targetTile.getEntity());
	}

	function onAnySkillUsed( _skill, _targetEntity, _properties )
	{
		if (_skill == this)
		{
			_properties.DamageRegularMin += this.getDamage(_targetEntity);
			_properties.DamageRegularMax += this.getDamage(_targetEntity);
			_properties.HitChanceMult[::Const.BodyPart.Head] = 0.0;
		}
	}


});

