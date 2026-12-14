this.legend_draining_touch_skill <- this.inherit("scripts/skills/skill", {
	m = {},

	function create() {
		::Legends.Actives.onCreate(this, ::Legends.Active.LegendDrainingTouch);
		this.m.Description = "Siphon the life force from your foe to yourself - replenishing your health and diminishing theirs.\n\nIt will never kill your victim and you can\'t draw more health than you are missing. Damage drops off over distance and uses Melee Skill to hit.";
		this.m.KilledString = "Frightened to death";
		this.m.SoundOnUse = ::Legends.S.setSounds("sounds/combat/drain", 4);
		this.m.Type = ::Const.SkillType.Active;
		this.m.Order = ::Const.SkillOrder.UtilityTargeted;
		this.m.IsIgnoredAsAOO = true;
		this.m.IsSerialized = false;
		this.m.IsActive = true;
		this.m.IsTargeted = true;
		this.m.IsStacking = false;
		this.m.IsAttack = true;
		this.m.IsRanged = false;
		this.m.IsShowingProjectile = false;
		this.m.IsUsingHitchance = true;
		this.m.DirectDamageMult = 1.0;
		this.m.ActionPointCost = 5;
		this.m.FatigueCost = 10;
		this.m.MinRange = 1;
		this.m.MaxRange = 5;
		this.m.MaxLevelDifference = 5;
		this.m.BlockBypass = 1.0;
	}

	function onAfterUpdate(_properties) {
		if (_properties.IsSpecializedInStaves) {
			this.m.FatigueCostMult = ::Const.Combat.WeaponSpecFatigueMult;
			this.m.ActionPointCost -= 1;
			this.m.MaxRange += 1;
		}
	}

	function getTooltip() {
		return [
			{
				id = 1,
				type = "title",
				text = this.getName()
			},
			{
				id = 2,
				type = "description",
				text = this.getDescription()
			},
			{
				id = 3,
				type = "text",
				text = this.getCostString()
			},
			{
				id = 4,
				type = "text",
				icon = "ui/icons/health.png",
				text = "Siphons up to [color=%damage%]30%[/color] of targets health to you. Drops by [color=%negative%]5%[/color] for each tile distance."
			},
			{
				id = 5,
				type = "text",
				icon = "ui/icons/special.png",
				text = "cannot exceed tbd."
			}
		];
	}

	function isUsable() {
		local actor = this.getContainer().getActor();

		return this.skill.isUsable() && actor.getHitpoints() < actor.getHitpointsMax();
	}

	function onVerifyTarget(_originTile, _targetTile) {
		if (_targetTile.IsEmpty) {
			return false;
		}

		local target = _targetTile.getEntity();
		if (!target.isAttackable() || ::Legends.S.isEntityNullOrDead(target) || target.getFlags().has("IsSummoned")) {
			return false;
		}

		if (!this.m.IsRanged && this.m.IsVisibleTileNeeded && this.getMaxRange() > 1 && _originTile.getDistanceTo(_targetTile) > 1) {
			local myPos = _originTile.Pos;
			local targetPos = _targetTile.Pos;
			local Dx = (targetPos.X - myPos.X) / 2;
			local Dy = (targetPos.Y - myPos.Y) / 2;
			local x = myPos.X + Dx;
			local y = myPos.Y + Dy;
			local tileCoords = ::Tactical.worldToTile(this.createVec(x, y));
			local tile = ::Tactical.getTile(tileCoords);

			if (tile.Level > _originTile.Level && (_originTile.Level - tile.Level < -1 || _targetTile.Level - tile.Level < -1)) {
				return false;
			}
		}

		return true;
	}

	function onAnySkillUsed(_skill, _targetEntity, _properties) {
		if (_skill != this || _targetEntity == null) {
			return;
		}

		local actor = this.getContainer().getActor();
		local distance = _targetEntity.getTile().getDistanceTo(actor.getTile());
		local max = actor.getHitpointsMax() - actor.getHitpoints();

		local p = 0.3 - (0.05 * (distance - 1));
		local damage = ::Math.min(max, p * _targetEntity.getHitpoints());

		_properties.DamageArmorMult *= 0.0;
		_properties.DamageDirectAdd = 0;
		_properties.IsIgnoringArmorOnAttack = true;
		_properties.DamageRegularMin = damage;
		_properties.DamageRegularMax = damage;
	}

	function onTargetHit(_skill, _targetEntity, _bodyPart, _damageInflictedHitpoints, _damageInflictedArmor) {
		if (_skill != this) {
			return;
		}
		local actor = this.getContainer().getActor();
		local maxHP = actor.getHitpointsMax();
		actor.setHitpoints(::Math.min(actor.getHitpoints() + _damageInflictedHitpoints, maxHP));
	}

	function onUse(_user, _targetTile) {
		return this.attackEntity(_user, _targetTile.getEntity());
	}
});
