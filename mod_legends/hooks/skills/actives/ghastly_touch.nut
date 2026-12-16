::mods_hookExactClass("skills/actives/ghastly_touch", function(o) {
	local create = o.create;
	o.create = function () {
		create();
		this.m.BlockBypass = 1.0;
	}
});