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
		if (_skill == null || !_skill.m.IsAttack || !_skill.m.IsWeaponSkill) {
			return;
		}

		local items = actor.getItems();
		local mh = items.getItemAtSlot(::Const.ItemSlot.Mainhand);
		if (mh == null || !mh.isItemType(::Const.Items.ItemType.Weapon) || !mh.isWeaponType(::Const.Items.WeaponType.Staff)) {
			return;
		}

		if (!_forFree) {
			::Legends.S.delayEvaluationForFollowUp(actor, this);
			local ownTile = this.getContainer().getActor().getTile();
			local result = this.queryAdjacent(ownTile);
			if (result.len() == 0) {
				if (!::Legends.S.isEntityNullOrDead(actor, _targetEntity) && ownTile.getDistanceTo(_targetEntity.getTile()) == 1) {
					result.push(_targetEntity);
				}
				else {
					return;
				}
			}

			local target = result[::Math.rand(0, result.len() - 1)];
			::Time.scheduleEvent(::TimeUnit.Virtual, ::Const.Combat.RiposteDelay, function (_skill) {
				if (!::Legends.S.isEntityNullOrDead(actor, target) && actor.isPlacedOnMap() && target.isPlacedOnMap() && !target.isAlliedWith(actor)) {
					// the range of the attack that follows up, the perk itself has none
					local skillToUse = this.getContainer().getAttackOfOpportunity();
					if (skillToUse == null || actor.getTile().getDistanceTo(target.getTile()) > 1) {
						return;
					}
					_skill.executeFollowUpAttack({
						TargetTile = target.getTile(),
						Skill = skillToUse
					});
				}
			}.bindenv(this), this);
		}
	}

	function queryAdjacent(_tile) {
		local result = [];
		for( local i = 0; i != 6; i = ++i ) {
			if (_tile.hasNextTile(i)) {
				local tile = _tile.getNextTile(i);
				if (tile.IsOccupiedByActor && !::Legends.S.isEntityNullOrDead(tile.getEntity()) && !tile.getEntity().isAlliedWith(this.getContainer().getActor())) {
					result.push(tile.getEntity())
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
