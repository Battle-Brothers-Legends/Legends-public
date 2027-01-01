this.legend_ai_spider_drag_web <- this.inherit("scripts/ai/tactical/behavior", {
	m = {
		Skill = null,
		TargetTile = null
	},

	function create() {
		this.m.ID = ::Const.AI.Behavior.ID.LegendSpiderDragWeb;
		this.m.Order = ::Const.AI.Behavior.Order.LegendSpiderDragWeb;
		this.behavior.create();
	}

	function onEvaluate(_entity) {
		this.m.Skill = null;
		this.m.TargetTile = null;

		if (_entity.getMoraleState() == ::Const.MoraleState.Fleeing) {
			return ::Const.AI.Behavior.Score.Zero;
		}

		local skill = ::Legends.Actives.get(_entity, ::Legends.Active.LegendSpiderWeaverDragWeb);

		if (skill == null || !skill.isUsable() || !skill.isAffordable()) {
			return ::Const.AI.Behavior.Score.Zero;
		}

		local myTile = _entity.getTile();
		local bestValue = 0.0;

		foreach (opponent in this.getAgent().getKnownOpponents()) {
			if (opponent.Actor.isNull()) {
				continue;
			}

			local tile = opponent.Actor.getTile();

			if (tile.getDistanceTo(myTile) < skill.m.Distance + 2 || !skill.isUsableOn(tile)) {
				continue;
			}

			local value = this.queryTargetValue(_entity, opponent.Actor);

			if (value > bestValue) {
				bestValue = value;
				this.m.TargetTile = tile;
			}
		}

		if (this.m.TargetTile == null) {
			return ::Const.AI.Behavior.Score.Zero;
		}

		this.m.Skill = skill;
		return ::Const.AI.Behavior.Score.LegendSpiderDragWeb * this.getProperties().BehaviorMult[this.m.ID];
	}

	function onExecute(_entity) {
		this.getAgent().adjustCameraToTarget(this.m.TargetTile);
		this.m.Skill.use(this.m.TargetTile);
		this.m.Skill = null;
		this.m.TargetTile = null;
		this.getAgent().declareEvaluationDelay(800);
		return true;
	}

});
