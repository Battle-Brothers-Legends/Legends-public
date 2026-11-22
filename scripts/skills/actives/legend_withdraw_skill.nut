this.legend_withdraw_skill <- this.inherit("scripts/skills/skill", {
	m = {},
	function create()
	{
		::Legends.Actives.onCreate(this, ::Legends.Active.LegendWithdraw);
		this.m.Description = "Command your ally to withdraw in an orderly manner, potentially keeping them out of danger.";
		this.m.SoundOnUse = ::Legends.S.setSounds("sounds/enemies/hook", 3);
		this.m.SoundOnHitHitpoints = ::Legends.S.setSounds("sounds/enemies/hook_hit", 3);
		this.m.Type = this.Const.SkillType.Active;
		this.m.Order = this.Const.SkillOrder.UtilityTargeted;
		this.m.IsSerialized = false;
		this.m.IsActive = true;
		this.m.IsTargeted = true;
		this.m.IsStacking = false;
		this.m.IsAttack = false;
		this.m.IsIgnoredAsAOO = true;
		this.m.IsWeaponSkill = true;
		this.m.HitChanceBonus = 0;
		this.m.ActionPointCost = 8;
		this.m.FatigueCost = 30;
		this.m.MinRange = 2;
		this.m.MaxRange = 2;
	}

	function getTooltip()
	{
		local ret = this.getDefaultUtilityTooltip();
		return ret;
	}

	function findTileToKnockBackTo( _userTile, _targetTile )
	{
		return this.getPulledToTile(_userTile, _targetTile);
	}

	function getPulledToTile( _userTile, _targetTile )
	{
		local dir = _targetTile.getDirectionTo(_userTile);

		if (_targetTile.hasNextTile(dir))
		{
			local tile = _targetTile.getNextTile(dir);

			if (tile.Level <= _targetTile.Level && tile.IsEmpty)
			{
				return tile;
			}
		}

		dir = dir - 1 >= 0 ? dir - 1 : 5;

		if (_targetTile.hasNextTile(dir))
		{
			local tile = _targetTile.getNextTile(dir);

			if (tile.getDistanceTo(_userTile) == 1 && tile.Level <= _targetTile.Level && tile.IsEmpty)
			{
				return tile;
			}
		}

		dir = _targetTile.getDirectionTo(_userTile);
		dir = dir + 1 <= 5 ? dir + 1 : 0;

		if (_targetTile.hasNextTile(dir))
		{
			local tile = _targetTile.getNextTile(dir);

			if (tile.getDistanceTo(_userTile) == 1 && tile.Level <= _targetTile.Level && tile.IsEmpty)
			{
				return tile;
			}
		}

		return null;
	}

	function onAfterUpdate( _properties ) {
		if (::Legends.Perks.has(this, ::Legends.Perk.Taunt)) {
			this.m.FatigueCostMult = this.Const.Combat.WeaponSpecFatigueMult;
			this.m.RangeMax = 3;
		}
	}

	function onVerifyTarget ( _originTile, _targetTile ) {
		local pulledTo = this.skill.getForcedMovementDestinationTile(_originTile, _targetTile, false);
		local target = _targetTile.getEntity();
		if (pulledTo == null) {
			return false;
		}

		if (target == null) {
			return false;
		}

		if (!target.isAlliedWith(this.getContainer().getActor())) {
			return false;
		}

		if (target.IsRooted) {
			return false;
		}

		return true;
	}

	function onUse( _user, _targetTile )
	{
		local target = _targetTile.getEntity();
		local success = true;
		this.m.IsAttack = false;


		local pullToTile = this.getPulledToTile(_user.getTile(), _targetTile);

		if (pullToTile == null) {
			success = false;
		}

		if (!_user.isHiddenToPlayer() && pullToTile.IsVisibleForPlayer) {
			this.Tactical.EventLog.log(this.Const.UI.getColorizedEntityName(_user) + " orders " + this.Const.UI.getColorizedEntityName(_targetTile.getEntity()) + " to withdraw");
		}

		if (this.m.SoundOnHit.len() != 0) {
			this.Sound.play(this.m.SoundOnHit[this.Math.rand(0, this.m.SoundOnHit.len() - 1)], this.Const.Sound.Volume.Skill, _user.getPos());
		}

		_user.getSkills().onTargetHit(this, target, this.Const.BodyPart.Body, 0, 0);
		this.Tactical.State.handleInvoluntaryMovement(target, _user, _targetTile, pullToTile, this, null, this.onHookingComplete);
		this.m.IsAttack = true;
		return success;
	}

	function onHookingComplete( _entity, _tag )
	{
		_tag.Attacker.setDirty(true);
	}

});

