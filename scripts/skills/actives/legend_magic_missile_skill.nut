this.legend_magic_missile_skill <- this.inherit("scripts/skills/legend_magic_skill", {
	m = {
		Range = 6,
		BaseFatigueCost = 20
	},

	function create() {
		this.legend_magic_skill.create();
		this.m.DamageInitiativeMin = 15;
		this.m.DamageInitiativeMax = 35;
		::Legends.Actives.onCreate(this, ::Legends.Active.LegendMagicMissile);
		this.m.Description = "A small force bolt made of solid magic, shot straight at your foe.";
		this.m.KilledString = "Shot";
		this.m.SoundOnUse = ::Legends.S.setSounds("sounds/combat/magic_missile", 2);
		this.m.SoundOnHit = ::Legends.S.setSounds("sounds/combat/arrow_hit", 3);
		this.m.SoundOnHitShield = ::Legends.S.setSounds("sounds/combat/shield_hit_arrow", 3);
		this.m.SoundOnMiss = ::Legends.S.setSounds("sounds/combat/arrow_miss", 3);
		this.m.Type = ::Const.SkillType.Active;
		this.m.Order = ::Const.SkillOrder.OffensiveTargeted;
		this.m.Delay = 1000;
		this.m.IsSerialized = false;
		this.m.IsActive = true;
		this.m.IsTargeted = true;
		this.m.IsStacking = false;
		this.m.IsAttack = true;
		this.m.IsRanged = true;
		this.m.IsIgnoredAsAOO = true;
		this.m.IsShowingProjectile = true;
		this.m.IsDoingForwardMove = false;
		this.m.InjuriesOnBody = ::Const.Injury.PiercingBody;
		this.m.InjuriesOnHead = ::Const.Injury.PiercingHead;
		this.m.DirectDamageMult = 0.4;
		this.m.ActionPointCost = 6;
		this.m.FatigueCost = this.m.BaseFatigueCost;
		this.m.MinRange = 1;
		this.m.MaxRange = 6;
		this.m.MaxLevelDifference = 6;
		this.m.ProjectileType = ::Const.ProjectileType.Missile;
		this.m.HitChanceBonus = 20;
	}

	function getTooltip() {
		local ret = this.getDefaultTooltip();
		ret.push({
			id = 8,
			type = "text",
			icon = "ui/icons/initiative.png",
			text = "Chance to hit is based on Ranged Skill, and damage is increased by [color=%positive%]1[/color] for every point of Initiative above [color=%positive%]" + this.m.DamageInitiativeCutoff + "[/color]"
		});

		local actor = this.getContainer().getActor();
		if (!actor.isArmedWithMagicStaff()) {
			ret.push({
				id = 10,
				type = "text",
				icon = "ui/tooltips/warning.png",
				text = "[color=%negative%]Can only be used while wielding a magic staff[/color]"
			});
		} else if (actor.isEngagedInMelee()) {
			ret.push({
				id = 10,
				type = "text",
				icon = "ui/tooltips/warning.png",
				text = "[color=%negative%]Cannot be used while engaged in melee[/color]"
			});
		}

		return ret;
	}

	function isUsable() {
		local actor = this.getContainer().getActor();
		return this.skill.isUsable() && !actor.isEngagedInMelee() && actor.isArmedWithMagicStaff();
	}

	function onAfterUpdate(_properties) {
		this.m.FatigueCost = this.m.BaseFatigueCost;
		this.m.MaxRange = this.m.Range - 1 + (_properties.IsSpecializedInStaves ? 1 : 0);
		this.m.BlockBypass = 0;
		if (_properties.IsSpecializedInStaves) {
			this.m.FatigueCostMult = ::Const.Combat.WeaponSpecFatigueMult;
			this.m.ActionPointCost -= 1;
			this.m.BlockBypass += 0.25;
		}

		if (this.m.Container.hasPerk(::Legends.Perk.LegendMagicMissileFocus)) {
			this.m.ActionPointCost -= 1;
			this.m.BlockBypass += 0.25;
		}
		if (this.m.Container.hasPerk(::Legends.Perk.LegendMasteryMagicMissile)) {
			this.m.ActionPointCost -= 1;
			this.m.FatigueCost -= 6;
			this.m.BlockBypass += 0.25;
		}
	}
});
