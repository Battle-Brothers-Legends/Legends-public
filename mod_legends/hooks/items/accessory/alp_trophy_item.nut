::mods_hookExactClass("items/accessory/alp_trophy_item", function (o) {
	o.m.XPGain <- 5;
	o.m.NightMitigation <- 25;

	o.getTooltip = function () {
		return ::Legends.Items.NamedBeast.getTrophyTooltip(this);
	}

	o.onUpdateProperties = function (_properties) {
		this.accessory.onUpdateProperties(_properties);
		::Legends.Items.NamedBeast.onUpdateTrophyProperties(this, _properties);
	}
});
