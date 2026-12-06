if (!("AI" in ::Legends)) {
	::Legends.AI <- {};
}

::Legends.AI.isTaunter <- function (_behavior, _target) {
	return _behavior.getAgent().getForcedOpponent() != null && _behavior.getAgent().getForcedOpponent().getID() == _target.getID();
};