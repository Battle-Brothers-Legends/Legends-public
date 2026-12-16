::mods_hookExactClass("ai/tactical/agents/wardog_agent", function (o) {
	local onAddBehaviors = o.onAddBehaviors;
	o.onAddBehaviors = function () {
		onAddBehaviors();

		local retreat = this.new("scripts/ai/tactical/behaviors/ai_retreat");
		local onEvaluate = retreat.onEvaluate;
		retreat.onEvaluate <- function ( _entity ) {
			if (_entity.getMoraleState() != ::Const.MoraleState.Fleeing) {
				local zero = function () {
					if (false) yield null; // makes this a generator, as the threaded evaluation expects one
					return ::Const.AI.Behavior.Score.Zero;
				};
				return zero();
			}

			return onEvaluate.call(this, _entity);
		}
		this.addBehavior(retreat);
	}
});
