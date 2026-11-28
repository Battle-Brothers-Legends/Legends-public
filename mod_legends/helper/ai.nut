if (!("AI" in ::Legends)) {
	::Legends.AI <- {};
}

::Legends.AI.isTaunter <- function (_entity, _target) {
	return _entity.getAgent().getForcedOpponent() != null && _entity.getAgent().getForcedOpponent().getID() == _target.getID();
};