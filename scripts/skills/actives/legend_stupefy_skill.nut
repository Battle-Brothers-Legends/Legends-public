this.legend_stupefy_skill <- this.inherit("scripts/skills/skill", {
	m = {},

	function create() {
		::Legends.Actives.onCreate(this, ::Legends.Active.LegendStupefy);
		this.m.Description = "Assault the senses of your target with a conjured flurry of colorful sparks, whirs, and pops. Such an astonishing display is sure to leave anyone too bewildered to fight effectively.";
		this.m.KilledString = "Dazed";
		this.m.SoundOnUse = ::Legends.S.setSounds("sounds/combat/stupefy", 5);
		this.m.SoundOnHit = ["sounds/humans/0/human_fatigue_01.wav"];
		this.m.SoundVolume = 1.25;
		this.m.Type = ::Const.SkillType.Active;
		this.m.Order = ::Const.SkillOrder.UtilityTargeted;
		this.m.IsSerialized = false;
		this.m.IsActive = true;
		this.m.IsTargeted = true;
		this.m.IsStacking = false;
		this.m.IsAttack = false;
		this.m.IsRanged = true;
		this.m.ActionPointCost = 3;
		this.m.FatigueCost = 12;
		this.m.MinRange = 1;
		this.m.MaxRange = 4;
		this.m.MaxLevelDifference = 4;
	}

	function onAfterUpdate(_properties) {
		if (_properties.IsSpecializedInStaves) {
			this.m.FatigueCostMult = ::Const.Combat.WeaponSpecFatigueMult;
			this.m.ActionPointCost -= 1;
			this.m.MaxRange += 1;
		}
	}

	function isUsable() {
		local actor = this.getContainer().getActor();
		return this.skill.isUsable() && !actor.isEngagedInMelee() && actor.isArmedWithMagicStaff();
	}

	function getTooltip() {
		local ret = this.getDefaultUtilityTooltip();
		ret.push({
			id = 7,
			type = "text",
			icon = "ui/icons/special.png",
			text = "Leave your opponent stupefied, halving their Damage, Fatigue and Initiative"
		});
		ret.push({
			id = 7,
			type = "text",
			icon = "ui/icons/special.png",
			text = "Hit chance based on the difference of Resolve between the user and the target."
		});
		if (!this.getContainer().getActor().isArmedWithMagicStaff()) {
			ret.push({
				id = 10,
				type = "text",
				icon = "ui/tooltips/warning.png",
				text = "[color=%negative%]Can only be used while wielding a magic staff[/color]"
			});
		}
		return ret;
	}

	function getHitchance(_targetEntity) {
		local chance = ::Math.round(40 + (this.getContainer().getActor().getCurrentProperties().getBravery() - _targetEntity.getCurrentProperties().getBravery()) / 2);
		return ::Math.max(0, ::Math.min(100, chance));
	}

	function onUse(_user, _targetTile) {
		local targetEntity = _targetTile.getEntity();
		local roll = ::Math.rand(1, 100);
		local chance = this.getHitchance(targetEntity);

		local logString = ::Const.UI.getColorizedEntityName(_user) + " tries to stupefy " + ::Const.UI.getColorizedEntityName(targetEntity) + " (Chance: " + chance + ", Rolled: " + roll + ")\n";

		if (roll <= chance) {
			this.spawnAttackEffect(_targetTile, ::Const.Tactical.AttackEffectBash);

			if (!::Legends.S.isEntityNullOrDead(targetEntity)) {
				::Legends.Effects.grant(targetEntity, ::Legends.Effect.LegendStupefied, function (_effect) {
					_effect.m.TurnsLeft = ::Math.max(1, 1 + this.getCurrentProperties().NegativeStatusEffectDuration);
				}.bindenv(targetEntity));

				if (!_user.isHiddenToPlayer() && _targetTile.IsVisibleForPlayer) {
					::Tactical.EventLog.log(logString + ::Const.UI.getColorizedEntityName(_user) + " stupefied " + ::Const.UI.getColorizedEntityName(targetEntity) + ".");
				}
			}
		} else {
			::Tactical.EventLog.log(logString + ::Const.UI.getColorizedEntityName(_user) + " failed to stupefy " + ::Const.UI.getColorizedEntityName(targetEntity));
		}
	}
});
