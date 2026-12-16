this.legend_entice_skill <- this.inherit("scripts/skills/skill", {
	m = {},
	function create() {
		::Legends.Actives.onCreate(this, ::Legends.Active.LegendEntice);
		this.m.Description = "With a trick of the light, captivate your target in such a way that they can\'t help but approach you.";
		this.m.SoundOnUse = ::Legends.S.setSounds("sounds/combat/hook", 3);
		this.m.SoundOnHit = ::Legends.S.setSounds("sounds/combat/hook_hit", 3);
		this.m.Type = ::Const.SkillType.Active;
		this.m.Order = ::Const.SkillOrder.UtilityTargeted;
		this.m.IsSerialized = false;
		this.m.IsActive = true;
		this.m.IsTargeted = true;
		this.m.IsStacking = false;
		this.m.IsAttack = false;
		this.m.IsRanged = true;
		this.m.IsIgnoredAsAOO = true;
		this.m.HitChanceBonus = 10;
		this.m.ActionPointCost = 2;
		this.m.FatigueCost = 10;
		this.m.MinRange = 2;
		this.m.MaxRange = 9;
	}

	function getTooltip() {
		local ret = this.getDefaultUtilityTooltip();
		ret.push({
			id = 7,
			type = "text",
			icon = "ui/icons/vision.png",
			text = "Has a range of [color=%positive%]9[/color] tiles"
		});
		ret.push({
			id = 7,
			type = "text",
			icon = "ui/icons/special.png",
			text = "Has a [color=%positive%]100%[/color] chance to Stagger on a hit"
		});
		ret.push({
			id = 6,
			type = "text",
			icon = "ui/icons/hitchance.png",
			text = "Has [color=%positive%]+10%[/color] chance to hit"
		});
		return ret;
	}

	function findTileToKnockBackTo(_userTile, _targetTile) {
		return this.getPulledToTile(_userTile, _targetTile);
	}

	function getPulledToTile(_userTile, _targetTile) {
		local dir = _targetTile.getDirectionTo(_userTile);

		if (_targetTile.hasNextTile(dir)) {
			local tile = _targetTile.getNextTile(dir);

			if (tile.Level <= _userTile.Level && tile.IsEmpty) {
				return tile;
			}
		}

		dir = dir - 1 >= 0 ? dir - 1 : 5;

		if (_targetTile.hasNextTile(dir)) {
			local tile = _targetTile.getNextTile(dir);

			if (tile.getDistanceTo(_userTile) == 1 && tile.Level <= _userTile.Level && tile.IsEmpty) {
				return tile;
			}
		}

		dir = _targetTile.getDirectionTo(_userTile);
		dir = dir + 1 <= 5 ? dir + 1 : 0;

		if (_targetTile.hasNextTile(dir)) {
			local tile = _targetTile.getNextTile(dir);

			if (tile.getDistanceTo(_userTile) == 1 && tile.Level <= _userTile.Level && tile.IsEmpty) {
				return tile;
			}
		}

		return null;
	}

	function onAfterUpdate(_properties) {
		this.m.FatigueCostMult = _properties.IsSpecializedInMusic ? ::Const.Combat.WeaponSpecFatigueMult : 1.0;
		this.m.ActionPointCost = _properties.IsSpecializedInMusic ? 5 : 6;
	}

	function onVerifyTarget(_originTile, _targetTile) {
		if (!this.skill.onVerifyTarget(_originTile, _targetTile)) {
			return false;
		}

		if (_targetTile.getEntity().getCurrentProperties().IsRooted) {
			return false;
		}

		local pulledTo = this.getPulledToTile(_originTile, _targetTile);

		if (pulledTo == null) {
			return false;
		}

		return true;
	}

	function onUse(_user, _targetTile) {
		local target = _targetTile.getEntity();
		local isVisible = !_user.isHiddenToPlayer() && _targetTile.IsVisibleForPlayer;
		local chance = _user.getBravery();
		local rolled = ::Math.rand(1, 100);

		if (isVisible) {
			::Tactical.EventLog.logEx(::Const.UI.getColorizedEntityName(_user) + " uses " + this.getName() + " on " + ::Const.UI.getColorizedEntityName(target) + (rolled > chance ? " and fails" : " and succeeds") + " (Chance: " + chance + ", Rolled: " + rolled + ")");
		}

		if (rolled > chance) {
			return false;
		}

		local pullToTile = this.getPulledToTile(_user.getTile(), _targetTile);

		if (pullToTile == null) {
			if (isVisible) {
				::Tactical.EventLog.log(::Const.UI.getColorizedEntityName(target) + " has nowhere to be pulled to");
			}
			return false;
		}

		if (target.getCurrentProperties().IsImmuneToKnockBackAndGrab) {
			if (isVisible) {
				::Tactical.EventLog.log(::Const.UI.getColorizedEntityName(target) + " cannot be moved");
			}
			return false;
		}

		if (!_user.isHiddenToPlayer() && pullToTile.IsVisibleForPlayer) {
			::Tactical.EventLog.log(::Const.UI.getColorizedEntityName(_user) + " hooks in " + ::Const.UI.getColorizedEntityName(target));
		}

		::Legends.Effects.grant(target, ::Legends.Effect.Staggered);

		if (!_user.isHiddenToPlayer() && _targetTile.IsVisibleForPlayer) {
			::Tactical.EventLog.log(::Const.UI.getColorizedEntityName(_user) + " has staggered " + ::Const.UI.getColorizedEntityName(target) + " for one turn");
		}

		::Tactical.State.handleInvoluntaryMovement(target, _user, _targetTile, pullToTile, this, null, null);

		return true;
	}
	function isUsable() {
		return this.skill.isUsable() && !this.getContainer().getActor().isEngagedInMelee();
	}
	function onAnySkillUsed(_skill, _targetEntity, _properties) {
		if (_skill == this) {
			_properties.RangedSkill += 10;
		}
	}

});
