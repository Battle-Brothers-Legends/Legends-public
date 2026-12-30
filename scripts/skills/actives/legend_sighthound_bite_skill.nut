this.legend_sighthound_bite_skill <- this.inherit("scripts/skills/skill", {
	m = {},

	function create() {
		::Legends.Actives.onCreate(this, ::Legends.Active.LegendSighthoundBite);
		this.m.Description = "";
		this.m.KilledString = "Mangled";
		this.m.SoundOnUse = ::Legends.S.setSounds("sounds/enemies/wardog_bite", 7, 0);
		this.m.Type = ::Const.SkillType.Active;
		this.m.Order = ::Const.SkillOrder.OffensiveTargeted;
		this.m.IsSerialized = false;
		this.m.IsActive = true;
		this.m.IsTargeted = true;
		this.m.IsStacking = false;
		this.m.IsAttack = true;
		this.m.IsUsingActorPitch = true;
		this.m.InjuriesOnBody = ::Const.Injury.CuttingBody;
		this.m.InjuriesOnHead = ::Const.Injury.CuttingHead;
		this.m.DirectDamageMult = 0.1;
		this.m.ActionPointCost = 5;
		this.m.FatigueCost = 10;
		this.m.MinRange = 1;
		this.m.MaxRange = 1;
	}

	function onScheduledTargetHit(_info) {
		_info.Properties.DamageRegularMin += 30;
		_info.Properties.DamageRegularMax += 45;
		_info.Properties.DamageArmorMult *= 0.4;
		this.skill.onScheduledTargetHit(_info);
	}

	function onUse(_user, _targetTile) {
		return this.attackEntity(_user, _targetTile.getEntity());
	}
});
