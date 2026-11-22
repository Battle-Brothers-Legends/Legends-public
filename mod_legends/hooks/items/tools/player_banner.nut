::mods_hookExactClass("items/tools/player_banner", function (o) {
	o.onEquip = function () {
		this.weapon.onEquip();
		::Legends.Actives.grant(this, ::Legends.Active.LegendWithdraw);
	}
});