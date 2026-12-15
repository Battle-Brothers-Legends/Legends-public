this.legend_revolt_skill <- this.inherit("scripts/skills/skill", {
	m = {},
	function create() {
		::Legends.Actives.onCreate(this, ::Legends.Active.LegendRevolt);
		this.m.Description = "Concoct a mixture of smells so fetid and noxious, you force your target to retreat just so they can breathe. Targets hit will receive fatigue and may take damage if they are pushed down several levels of height. Shieldwall, Spearwall and Riposte will be canceled for a target that is successfully knocked back. A rooted target can not be knocked back. Uses Ranged Skill.";
		this.m.SoundOnHit = ::Legends.S.setSounds("sounds/combat/knockback_hit", 3);
		this.m.SoundOnMiss = ::Legends.S.setSounds("sounds/combat/impale", 3);
		this.m.Type = ::Const.SkillType.Active;
		this.m.Order = ::Const.SkillOrder.UtilityTargeted;
		this.m.IsSerialized = false;
		this.m.IsActive = true;
		this.m.IsTargeted = true;
		this.m.IsStacking = false;
		this.m.IsAttack = false;
		this.m.IsRanged = true;
		this.m.IsIgnoredAsAOO = true;
		this.m.IsTooCloseShown = true;
		this.m.HitChanceBonus = 10;
		this.m.ActionPointCost = 2;
		this.m.FatigueCost = 30;
		this.m.MinRange = 1;
		this.m.MaxRange = 6;
	}

	function getTooltip() {
		local ret = this.getDefaultUtilityTooltip();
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

		if (!this.getContainer().getActor().getCurrentProperties().IsSpecializedInMusic) {
			ret.push({
				id = 6,
				type = "text",
				icon = "ui/icons/hitchance.png",
				text = "Has [color=%negative%]-15%[/color] chance to hit targets directly adjacent, unless specialized in staves"
			});
		}

		return ret;
	}

	function findTileToKnockBackTo(_userTile, _targetTile) {
		local dir = _userTile.getDirectionTo(_targetTile);

		if (_targetTile.hasNextTile(dir)) {
			local knockToTile = _targetTile.getNextTile(dir);

			if (knockToTile.IsEmpty && knockToTile.Level - _userTile.Level <= 1) {
				return knockToTile;
			}
		}

		local altdir = dir - 1 >= 0 ? dir - 1 : 5;

		if (_targetTile.hasNextTile(altdir)) {
			local knockToTile = _targetTile.getNextTile(altdir);

			if (knockToTile.IsEmpty && knockToTile.Level - _userTile.Level <= 1) {
				return knockToTile;
			}
		}

		altdir = dir + 1 <= 5 ? dir + 1 : 0;

		if (_targetTile.hasNextTile(altdir)) {
			local knockToTile = _targetTile.getNextTile(altdir);

			if (knockToTile.IsEmpty && knockToTile.Level - _userTile.Level <= 1) {
				return knockToTile;
			}
		}

		return null;
	}

	function onAfterUpdate(_properties) {
		this.m.FatigueCostMult = _properties.IsSpecializedInMusic ? ::Const.Combat.WeaponSpecFatigueMult : 1.0;
		this.m.ActionPointCost = _properties.IsSpecializedInMusic ? 2 : 3;
	}

	function onVerifyTarget(_originTile, _targetTile) {
		if (!this.skill.onVerifyTarget(_originTile, _targetTile)) {
			return false;
		}

		if (_targetTile.getEntity().getCurrentProperties().IsRooted) {
			return false;
		}

		return true;
	}

	function onUse(_user, _targetTile) {
		local target = _targetTile.getEntity();
		local isVisible = !_user.isHiddenToPlayer() && _targetTile.IsVisibleForPlayer;
		local chance = this.getHitchance(target);
		local rolled = ::Math.rand(1, 100);

		if (isVisible) {
			::Tactical.EventLog.logEx(::Const.UI.getColorizedEntityName(_user) + " uses " + this.getName() + (rolled > chance ? " and misses " : " and hits ") + ::Const.UI.getColorizedEntityName(target) + " (Chance: " + chance + ", Rolled: " + rolled + ")");
		}

		if (rolled > chance) {
			if (this.m.SoundOnMiss.len() != 0) {
				::Sound.play(this.m.SoundOnMiss[::Math.rand(0, this.m.SoundOnMiss.len() - 1)], ::Const.Sound.Volume.Skill, _user.getPos());
			}

			target.onMissed(this.getContainer().getActor(), this);
			return false;
		}

		local knockToTile = this.findTileToKnockBackTo(_user.getTile(), _targetTile);

		if (knockToTile == null) {
			if (isVisible) {
				::Tactical.EventLog.log(::Const.UI.getColorizedEntityName(target) + " has nowhere to be knocked back to");
			}

			if (this.m.SoundOnMiss.len() != 0) {
				::Sound.play(this.m.SoundOnMiss[::Math.rand(0, this.m.SoundOnMiss.len() - 1)], ::Const.Sound.Volume.Skill, _user.getPos());
			}

			return false;
		}

		this.applyFatigueDamage(target, 10);

		if (target.getCurrentProperties().IsImmuneToKnockBackAndGrab) {
			if (isVisible) {
				::Tactical.EventLog.log(::Const.UI.getColorizedEntityName(target) + " cannot be moved");
			}

			if (this.m.SoundOnHit.len() != 0) {
				::Sound.play(this.m.SoundOnHit[::Math.rand(0, this.m.SoundOnHit.len() - 1)], ::Const.Sound.Volume.Skill, _user.getPos());
			}

			return false;
		}

		if (!_user.isHiddenToPlayer() && (_targetTile.IsVisibleForPlayer || knockToTile.IsVisibleForPlayer)) {
			::Tactical.EventLog.log(::Const.UI.getColorizedEntityName(_user) + " has knocked back " + ::Const.UI.getColorizedEntityName(target));
		}

		if (this.m.SoundOnHit.len() != 0) {
			::Sound.play(this.m.SoundOnHit[::Math.rand(0, this.m.SoundOnHit.len() - 1)], ::Const.Sound.Volume.Skill, _user.getPos());
		}

		::Legends.Effects.grant(target, ::Legends.Effect.Staggered);

		if (!_user.isHiddenToPlayer() && _targetTile.IsVisibleForPlayer) {
			::Tactical.EventLog.log(::Const.UI.getColorizedEntityName(_user) + " has staggered " + ::Const.UI.getColorizedEntityName(target) + " for one turn");
		}

		::Tactical.State.handleInvoluntaryMovement(target, _user, _targetTile, knockToTile, this, null, null);
		return true;
	}

	function onAnySkillUsed(_skill, _targetEntity, _properties) {
		if (_skill == this) {
			local bonus = 0;
			if (_targetEntity != null && !_properties.IsSpecializedInMusic && this.getContainer().getActor().getTile().getDistanceTo(_targetEntity.getTile()) == 1) {
				bonus += -15;
			}
			_properties.RangedSkill += this.addHitChanceBonus(bonus);
		}
	}
});
