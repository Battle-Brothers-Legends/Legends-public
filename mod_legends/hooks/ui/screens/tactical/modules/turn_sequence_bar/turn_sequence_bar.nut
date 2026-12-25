::mods_hookExactClass("ui/screens/tactical/modules/turn_sequence_bar/turn_sequence_bar", function (o) {
	local _convertEntitySkillsToUIData = o.convertEntitySkillsToUIData;
	o.convertEntitySkillsToUIData = function (_entity) {
		if (!_entity.isPlayerControlled()) {
			return null;
		}

		local result = _convertEntitySkillsToUIData(_entity);

		foreach (item in _entity.querySwitchableItems()) {
			result.push({
				id = item.getInstanceID(),
				imagePath = "ui/items/" + item.getIcon(),
				isUsable = true,
				isAffordable = true
			});
		}

		return result;
	}

	o.initNextTurn = function (_force = false) {
		if (this.m.IsBattleEnded || this.m.IsLocked || !_force && (::Time.hasEventScheduled(::TimeUnit.Virtual) || ::Tactical.State.isPaused())) {
			return;
		}

		if (this.m.OnNextTurnListener != null) {
			if (!this.m.OnNextTurnListener()) {
				return;
			}
		}

		if (this.m.CurrentEntities.len() <= 1) {
			if (!this.m.IsInitNextRound) {
				this.m.IsInitNextRound = true;
				this.m.CheckEnemyRetreat = true;
			}
			return;
		}

		local activeEntity = this.m.CurrentEntities[0];

		if (this.m.CurrentEntities.len() > 1) {
			this.m.CurrentEntities[1].onBeforeActivation();
		}

		this.m.IsLocked = true;
		this.m.JSHandle.asyncCall("removeEntity", activeEntity.getID());
		activeEntity.onTurnEnd();
		this.m.CurrentEntities.remove(this.m.CurrentEntities.find(activeEntity));
		++this.m.TurnPosition;
		this.m.IsLastEntityPlayerControlled = activeEntity.isPlayerControlled();

		if (this.m.CurrentEntities.len() >= this.m.MaxVisibleEntities) {
			local entityToAddIndex = this.Math.min(this.m.CurrentEntities.len() - 1, this.m.MaxVisibleEntities - 1);
			this.m.JSHandle.asyncCall("addEntity", this.convertEntityToUIData(this.m.CurrentEntities[entityToAddIndex], entityToAddIndex == this.m.CurrentEntities.len() - 1));
		}
	}

	o.updateEntity = function (_entityId) {
		if (this.m.CurrentEntities.len() == 0) {
			return;
		}

		local result = this.findEntityByID(this.m.AllEntities, _entityId);

		if (result != null && !::Legends.S.isEntityNullOrDead(result.entity) && result.entity.isPlacedOnMap()) {
			::Tooltip.reloadDataIfEqual(_entityId);
			::Time.scheduleEvent(::TimeUnit.Real, 10, function (_tag) {

				if (_tag.bar == null || _tag.bar.m.JSHandle == null || _tag.bar.m.CurrentEntities.len() == 0) {
					return;
				}

				local resultUpdated = _tag.bar.findEntityByID(_tag.bar.m.CurrentEntities, _tag.EntityID);

				if (resultUpdated != null && !::Legends.S.isEntityNullOrDead(resultUpdated.entity) && resultUpdated.index < this.m.MaxVisibleEntities) {
					_tag.bar.m.JSHandle.asyncCall("updateEntity", _tag.bar.convertEntityToUIData(resultUpdated.entity));
				}

			}.bindenv(this), { bar = this, EntityID = _entityId });
		}
	}

	// this should clean up an invalid entity and allow the game flow to continue if JS is stuck on a null entity; called by js through selectFirstEntity
	o.onForceRemoveInvalidEntity <- function (_entityID) {
		for (local i = 0; i < this.m.CurrentEntities.len(); i++) {
			local entity = this.m.CurrentEntities[i];
			if (::Legends.S.isEntityNullOrDead(entity) && entity.getID() == _entityID) {
				this.m.IsLocked = false;
				this.removeEntity(entity);
				return;
			}
		}
	}

	// normally TSB checks on the entity's turn if that entity is the last one on the bar but the tail is behind the head
	// slight delay to allow the tsb to clean up and recheck the next round init
	o.ForceRecheckNextTurnCondition <- function () {
		if (this.m.IsBattleEnded) {
			return;
		}

		if (this.m.OnNextTurnListener != null) {
			if (!this.m.OnNextTurnListener()) {
				return;
			}
		}
		::Time.scheduleEvent(::TimeUnit.Virtual, 10, function (_tag) {
			if (this.getCurrentEntities().len() == 0 && !this.m.IsInitNextRound) {
				this.m.IsLocked = false;
				//this.m.IsInitNextRound = true; //alternative fix, but setting isLocked to false allows the check to go on naturally
				//this.m.CheckEnemyRetreat = true;
			}
		}.bindenv(this), null);
	}

	o.m.IsWaitingRound <- false;

	o.setWaitingRound <- function (_f) {
		this.m.IsWaitingRound = _f;
		this.m.JSHandle.call("setWaitTurnAllButtonVisible", !_f);
	}

	o.onWaitTurnAllButtonPressed <- function () {
		if (this.m.IsWaitingRound || this.m.IsSkippingRound || this.getActiveEntity() == null || !this.getActiveEntity().isPlayerControlled()) {
			return;
		}

		::Tactical.State.showDialogPopup("Wait Round", "Have all your characters wait until their turn comes up again later this round?", function () {
			this.setWaitingRound(true);
		}.bindenv(this), null);
	}

	// every player character waits as their turn comes up, until one comes up that can not wait anymore
	o.updateWaitRound <- function () {
		if (this.m.IsSkippingRound || this.m.IsBattleEnded) {
			this.setWaitingRound(false);
			return;
		}

		local active = this.getActiveEntity();

		if (active == null || this.m.IsInitNextRound || !active.isPlayerControlled() || !active.isTurnStarted()) {
			return;
		}

		if (!this.canEntityWait(active)) {
			this.setWaitingRound(false);
			return;
		}

		this.entityWaitTurn(active);
	}

	local update = o.update;
	o.update = function () {
		update();

		if (this.m.IsWaitingRound) {
			this.updateWaitRound();
		}
	}

	local initNextRound = o.initNextRound;
	o.initNextRound = function () {
		initNextRound();
		this.setWaitingRound(false);
	}

	o.insertEntity = function (_entity) {
		if (this.m.InShutdown == true) {
			return false;
		}

		if ((!this.isRemovingEntity() || _entity.getIsActingImmediately()) && this.m.CurrentEntities.len() >= 1) {
			this.m.AllEntities.push(_entity);
			// changing timeout to isTurnStarted from the vanilla check, normally dogs freeze on death if spawning with 1 and if LastCurrentRemoveTime was equal at this point, it would spawn with 1 and freeze as the UI and SQ have the entities mismatched
			this.m.CurrentEntities.insert(_entity.getIsActingImmediately() && !this.m.CurrentEntities[0].isTurnStarted() ? 0 : 1, _entity);

			this.m.JSHandle.call("insertEntity", {
				id = _entity.getID(),
				index = 1
			});

			if (this.m.CurrentEntities.len() > this.m.MaxVisibleEntities) {
				local indexToRemove = ::Math.min(this.m.CurrentEntities.len(), this.m.MaxVisibleEntities);
				this.m.JSHandle.asyncCall("removeEntity", this.m.CurrentEntities[indexToRemove].getID());
				this.m.LastRemoveTime = ::Time.getRealTimeF();

				if (indexToRemove == 0) {
					this.m.LastCurrentRemoveTime = ::Time.getRealTimeF();
				}
			}
			_entity.onRoundStart();
		} else {
			this.addEntity(_entity);
		}
	}
});
