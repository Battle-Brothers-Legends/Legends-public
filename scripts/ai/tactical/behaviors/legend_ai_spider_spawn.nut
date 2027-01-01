this.legend_ai_spider_spawn <- this.inherit("scripts/ai/tactical/behavior", {
	m = {
		Skill = null
	},

	function create() {
		this.m.ID = ::Const.AI.Behavior.ID.LegendSpiderSpawn;
		this.m.Order = ::Const.AI.Behavior.Order.LegendSpiderSpawn;
		this.behavior.create();
	}

	function onEvaluate(_entity) {
		this.m.Skill = null;

		if (_entity.getMoraleState() == ::Const.MoraleState.Fleeing || !this.getAgent().hasKnownOpponent()) {
			return ::Const.AI.Behavior.Score.Zero;
		}

		local skill = ::Legends.Actives.get(_entity, ::Legends.Active.LegendSpiderQueenSpawn);

		if (skill == null || !skill.isUsable() || !skill.isAffordable()) {
			return ::Const.AI.Behavior.Score.Zero;
		}

		local free = skill.getFreeTiles().len();

		if (free < 2) {
			return ::Const.AI.Behavior.Score.Zero;
		}

		local myTile = _entity.getTile();
		local isThreatened = false;

		foreach (opponent in this.getAgent().getKnownOpponents()) {
			if (!opponent.Actor.isNull() && opponent.Actor.getTile().getDistanceTo(myTile) <= 5) {
				isThreatened = true;
				break;
			}
		}

		if (!isThreatened) {
			return ::Const.AI.Behavior.Score.Zero;
		}

		this.m.Skill = skill;
		return ::Const.AI.Behavior.Score.LegendSpiderSpawn * this.getProperties().BehaviorMult[this.m.ID] * (free / 6.0);
	}

	function onExecute(_entity) {
		this.m.Skill.use(_entity.getTile());
		this.m.Skill = null;
		this.getAgent().declareEvaluationDelay(1000);
		return true;
	}

});
