::mods_hookExactClass("entity/tactical/enemies/kraken_tentacle", function (o) {
	local onInit = o.onInit;
	o.onInit = function () {
		onInit();
		this.m.BaseProperties.IsAffectedByRain = false;
	}

	// tentacles grown by a champion kraken are champions too
	local setParent = o.setParent;
	o.setParent = function (_p) {
		setParent(_p);
		if (_p != null && _p.m.IsMiniboss && !this.m.IsMiniboss) {
			this.makeMiniboss();
		}
	}
});
