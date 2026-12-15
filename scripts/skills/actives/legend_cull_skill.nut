this.legend_cull_skill <- this.inherit("scripts/skills/skill", {
	m = {},
	function create() {
		::Legends.Actives.onCreate(this, ::Legends.Active.LegendCull);
		this.m.Description = "A heavy axe to the back when your enemy's morale is broken and they're at their most vulnerable.";
		this.m.KilledString = "Culled";
		this.m.SoundOnUse = ::Legends.S.setSounds("sounds/combat/chop", 3);
		this.m.SoundOnHit = ::Legends.S.setSounds("sounds/combat/chop_hit", 3);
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
		this.m.DirectDamageMult = 0.3;
		this.m.ActionPointCost = 4;
		this.m.FatigueCost = 20;
		this.m.MinRange = 1;
		this.m.MaxRange = 1;
		this.m.ChanceDecapitate = 100;
		this.m.ChanceDisembowel = 25;
		this.m.ChanceSmash = 0;
	}

	function getTooltip() {
		local ret = this.getDefaultTooltip();
		ret.extend([{
			id = 7,
			type = "text",
			icon = "ui/icons/damage_dealt.png",
			text = "[color=%positive%]20%[/color] extra damage done against enemies that are [color=%status%]Wavering[/color] or [color=%status%]Breaking[/color], and [color=%positive%]30%[/color] against enemies that are [color=%status%]Fleeing[/color]"
		},
		{
			id = 8,
			type = "text",
			icon = "ui/icons/direct_damage.png",
			text = "[color=%positive%]+10%[/color] of any damage ignores armor against enemies that are [color=%status%]Wavering[/color] or [color=%status%]Breaking[/color], and [color=%positive%]20%[/color] against enemies that are [color=%status%]Fleeing[/color]"
		},
		{
			id = 9,
			type = "text",
			icon = "ui/icons/hitchance.png",
			text = "Has [color=%positive%]+10%[/color] chance to hit against enemies that are [color=%status%]Wavering[/color] or [color=%status%]Breaking[/color], and [color=%positive%]20%[/color] against enemies that are [color=%status%]Fleeing[/color]"
		},
		{
			id = 10,
			type = "text",
			icon = "ui/icons/block.png",
			text = "Reduce the damage mitigated from block by [color=%negative%]50%[/color] against enemies that are [color=%status%]Wavering[/color] or [color=%status%]Breaking[/color], and [color=%positive%]100%[/color] against enemies that are [color=%status%]Fleeing[/color]"
		}]);
		return ret;
	}

	function onAfterUpdate( _properties ) {
		this.m.FatigueCostMult = ::Legends.Weapons.isCharacterWeaponSpecialized(_properties, this.getItem()) ? ::Const.Combat.WeaponSpecFatigueMult : 1.0;
	}

	function onUse( _user, _targetTile ) {
		this.spawnAttackEffect(_targetTile, ::Const.Tactical.AttackEffectChop);
		return this.attackEntity(_user, _targetTile.getEntity());
	}

	function onAnySkillUsed( _skill, _targetEntity, _properties ) {
		if (_skill != this) {
			return;	
		}
		this.m.BlockBypass = 0.0; // only the current target's morale counts
		if (_targetEntity == null) {
			return;
		}
		local morale = _targetEntity.getMoraleState();
		if (morale == ::Const.MoraleState.Wavering || morale == ::Const.MoraleState.Breaking) {
			_properties.DamageTotalMult *= 1.2;
			_properties.DamageDirectAdd += 0.1;
			this.m.HitChanceBonus += 10;
			_properties.MeleeSkill += 10;
			this.m.BlockBypass = 0.5;
		}
		if (morale == ::Const.MoraleState.Fleeing) {
			_properties.DamageTotalMult *= 1.3;
			_properties.DamageDirectAdd += 0.2;
			this.m.HitChanceBonus += 20;
			_properties.MeleeSkill += 20;
			this.m.BlockBypass = 1.0;
		}
	}

});

