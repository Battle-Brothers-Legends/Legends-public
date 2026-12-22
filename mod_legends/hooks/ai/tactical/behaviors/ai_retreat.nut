::mods_hookExactClass("ai/tactical/behaviors/ai_retreat", function (o) {
	o.onEvaluate = function (_entity) {
		// Function is a generator.
		this.m.TargetTile = null;

		if ((::Const.AI.NoRetreatMode || ::Tactical.State.getStrategicProperties() != null && ::Tactical.State.getStrategicProperties().IsArenaMode) && _entity.getFaction() != ::Const.Faction.Player) {
			return ::Const.AI.Behavior.Score.Zero;
		}

		if (_entity.getActionPoints() < ::Const.Movement.AutoEndTurnBelowAP || _entity.getCurrentProperties().IsRooted || this.m.IsDone) {
			return ::Const.AI.Behavior.Score.Zero;
		}

		if (_entity.getTile().hasZoneOfControlOtherThan(_entity.getAlliedFactions()) && _entity.getFaction() != ::Const.Faction.Player) {
			return ::Const.AI.Behavior.Score.Zero;
		}
		if (("Tail" in _entity.m) && !::Legends.S.isEntityNullOrDead(_entity.m.Tail) && _entity.getTile().getDistanceTo(_entity.getTail().getTile()) > 1) {
			return ::Const.AI.Behavior.Score.Zero;
		}

		local score = this.getProperties().BehaviorMult[this.m.ID];

		if (_entity.getFaction() != ::Const.Faction.Player) {
			local allyInstances = 0.0;
			local allyInstancesMax = 0.0;
			local hostileInstances = 0.0;

			foreach (i, faction in ::Tactical.Entities.getAllInstances()) {
				if (faction.len() == 0) {
					continue;
				}

				if (i == _entity.getFaction() || _entity.isAlliedWith(i)) {
					allyInstances += faction.filter(@(_, _ally)(_ally.getXPValue() > 0)).len() * 1.0;
				} else {
					hostileInstances += faction.len() * 1.0;
				}
			}

			foreach (i, numPerFaction in ::Tactical.Entities.getAllInstancesMax()) {
				if (i == _entity.getFaction() || _entity.isAlliedWith(i)) {
					allyInstancesMax += numPerFaction;
				}
			}

			if (_entity.getBaseProperties().Bravery != 0 && allyInstances / allyInstancesMax >= ::Const.AI.Behavior.RetreatMinAllyRatio) {
				return ::Const.AI.Behavior.Score.Zero;
			}

			if (_entity.getBaseProperties().Bravery != 0 && allyInstances >= hostileInstances) {
				return ::Const.AI.Behavior.Score.Zero;
			}

			score *= (1.0 + ::Const.AI.Behavior.RetreatMinAllyRatio - allyInstances / allyInstancesMax);
		}

		if (this.isAtMapBorder(_entity)) {
			score *= ::Const.AI.Behavior.RetreatAtMapBorderMult;
		} else {
			local func = this.findRetreatToPosition(_entity);

			while (resume func == null) {
				yield null;
			}

			if (this.m.TargetTile == null) {
				return ::Const.AI.Behavior.Score.Zero;
			}
		}

		if (_entity.getMoraleState() == ::Const.MoraleState.Fleeing) {
			score *= ::Const.AI.Behavior.RetreatFleeingMult;
		}

		if (_entity.getBaseProperties().Bravery == 0) {
			score *= 10.0;
		}

		return ::Const.AI.Behavior.Score.Retreat * score;
	}

	o.onExecute = function (_entity) {
		if (this.m.TargetTile == null && this.isAtMapBorder(_entity)) {
			if (::Const.AI.VerboseMode) {
				this.logInfo("* " + this.getAgent().getActor().getName() + ": Retreated!");
			}

			this.getAgent().setFinished(true);
			_entity.retreat();
			return true;
		}

		if (this.m.TargetTile != null) {
			local navigator = ::Tactical.getNavigator();

			if (this.m.IsFirstExecuted) {
				this.getAgent().getOrders().IsRetreating = true;
				if (("Tail" in _entity.m) && !::Legends.S.isEntityNullOrDead(_entity.m.Tail)) {
					_entity.m.Tail.getAIAgent().getOrders().IsRetreating = true;
				}
				local settings = navigator.createSettings();
				settings.ActionPointCosts = _entity.getActionPointCosts();
				settings.FatigueCosts = _entity.getFatigueCosts();
				settings.FatigueCostFactor = ::Const.Movement.FatigueCostFactor;
				settings.ActionPointCostPerLevel = _entity.getLevelActionPointCost();
				settings.FatigueCostPerLevel = _entity.getLevelFatigueCost();
				settings.AllowZoneOfControlPassing = true;
				settings.ZoneOfControlCost = ::Const.AI.Behavior.ZoneOfControlAPPenalty * 4;
				settings.AlliedFactions = _entity.getAlliedFactions();
				settings.Faction = _entity.getFaction();

				if (::Const.AI.VerboseMode) {
					this.logInfo("* " + this.getAgent().getActor().getName() + ": Retreating.");
				}

				navigator.findPath(_entity.getTile(), this.m.TargetTile, settings, 0);

				if (::Const.AI.PathfindingDebugMode) {
					navigator.buildVisualisation(_entity, settings, _entity.getActionPoints(), _entity.getFatigueMax() - _entity.getFatigue());
				}

				local movement = navigator.getCostForPath(_entity, settings, _entity.getActionPoints(), _entity.getFatigueMax() - _entity.getFatigue());
				this.m.Agent.adjustCameraToDestination(movement.End);
				this.m.IsFirstExecuted = false;
			}

			if (!navigator.travel(_entity, _entity.getActionPoints(), _entity.getFatigueMax() - _entity.getFatigue())) {
				if (_entity.isAlive()) {
					if (this.isAtMapBorder(_entity)) {
						if (::Const.AI.VerboseMode) {
							::logInfo("* " + this.getAgent().getActor().getName() + ": Retreated!");
						}

						this.getAgent().setFinished(true);
						_entity.retreat();
					} else if (!_entity.isHiddenToPlayer()) {
						this.getAgent().declareAction();
					}
				}

				this.m.TargetTile = null;
				this.m.IsDone = true;
			} else {
				return false;
			}
		}

		if (_entity.getActionPoints() < ::Const.Movement.AutoEndTurnBelowAP) {
			this.getAgent().setFinished(true);
		}

		return true;
	}
});
