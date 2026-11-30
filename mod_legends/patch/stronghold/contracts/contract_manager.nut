::mods_hookNewObject("contracts/contract_manager", function (o) {
	// with "control allies during base attacks", Stronghold refills the gear of its guards with setCondition(getConditionMax())
	// on Legends armor and helmets that is the base piece only and strips the armor of every layer, so refill them to their full armor afterwards
	local startScriptedCombat = o.startScriptedCombat;
	o.startScriptedCombat = function (_properties = null, _isPlayerInitiated = true, _isCombatantsVisible = true, _allowFormationPicking = true) {
		if (_properties != null && _properties.CombatID == "Stronghold") {
			foreach (e in _properties.Entities) {
				if (!("Callback" in e) || e.Callback == null) {
					continue;
				}

				local callback = e.Callback;
				e.Callback = function (_entity, _tag) {
					callback(_entity, _tag);
					local assignRandomEquipment = _entity.assignRandomEquipment;
					_entity.assignRandomEquipment = function () {
						assignRandomEquipment();
						foreach (item in this.getItems().getAllItems()) {
							if (::MSU.isKindOf(item, "legend_armor") || ::MSU.isKindOf(item, "legend_helmet")) {
								item.setCondition(item.getArmorMax());
							}
						}
					}
				}
			}
		}

		return startScriptedCombat(_properties, _isPlayerInitiated, _isCombatantsVisible, _allowFormationPicking);
	}
});
