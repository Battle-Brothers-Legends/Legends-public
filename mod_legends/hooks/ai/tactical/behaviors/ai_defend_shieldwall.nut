::mods_hookExactClass("ai/tactical/behaviors/ai_defend_shieldwall", function (o) {
	local onEvaluate = o.onEvaluate;
	o.onEvaluate = function (_entity) {
		local score = onEvaluate(_entity);
		return ::Legends.Effects.has(_entity, ::Legends.Effect.Shieldwall) ? (score * 0.1) : score;
	}
})
