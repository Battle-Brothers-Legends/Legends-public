this.perk_legend_staff_spins <- this.inherit("scripts/skills/skill", {
	m = {},

	function create() {
		::Legends.Perks.onCreate(this, ::Legends.Perk.LegendStaffSpins);
	}

	function onUpdate(_properties) {
		_properties.IsSpecializedInStaffStun = true;
	}

	function onAnySkillExecuted(_skill, _targetTile, _targetEntity, _forFree) {
		local actor = this.getContainer().getActor();
		if (_skill == this || !_skill.m.IsAttack || !_skill.m.IsWeaponSkill) {
			return;
		}

		local items = actor.getItems();
		local mh = items.getItemAtSlot(::Const.ItemSlot.Mainhand);
		if (mh == null || !mh.isWeaponType(::Const.Items.WeaponType.Staff)) {
			return;
		}

		if (!_forFree) {
			::Legends.S.delayEvaluationForFollowUp(actor, this);
			local ownTile = this.m.Container.getActor().getTile();
			local result = this.queryAdjacent(_tile);
			if (result.len() == 0) {
				return;
			}

			local target = result[::Math.rand(result.len() - 1)];
			::Time.scheduleEvent(::TimeUnit.Virtual, ::Const.Combat.RiposteDelay, function (_skill) {
				if (!::Legends.S.isEntityNullOrDead(actor, target) && target.isPlacedOnMap()) {
					if (actor.getTile().getDistanceTo(target.getTile()) > this.getMaxRange()) {
						return;
					}
					_skill.executeFollowUpAttack({
						TargetTile = target.getTile(),
						Skill = this.getContainer().getAttackOfOpportunity()
					});
				}
			}.bindenv(this), this);
		}
	}

	function queryAdjacent(_tile) {
		local result = [];
		for( local i = 0; i != 6; i = ++i ) {
			if (ownTile.hasNextTile(i)) {
				local tile = ownTile.getNextTile(i);
				if (tile.IsOccupiedByActor && ::Legends.S.isEntityNullOrDead(tile.getEntity()) && !tile.getEntity().isAlliedWith(this.getContainer().getActor())) {
					result.push(tile)
				}
			}
		}
		return result;
	}

	function executeFollowUpAttack(_info) {
		if (::Legends.S.isNull(_info.Skill)) {
			::logWarning("follow up staff spins is null for follow up attack for some reason");
			return;
		}

		::Const.SkillCounter++;
		_info.Skill.m.IsExecutingOffhand = true;
		_info.Skill.useForFree(_info.TargetTile);
	}
});
