::mods_hookExactClass("skills/actives/hex_skill", function (o) {
	o.m.Cooldown = ::Math.rand(2, 3);

	local onUse = o.onUse;
	function onUse( _user, _targetTile ) {
		local ret = onUse( _user, _targetTile );
		this.m.Cooldown = ::Math.rand(2, 3);
		return ret;
	}
});