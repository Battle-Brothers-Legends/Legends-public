::mods_hookExactClass("items/accessory/hexen_trophy_item", function (o) {
	o.m.Resolve <- 6;

	o.getTooltip = function () {
		return ::Legends.Items.NamedBeast.getTrophyTooltip(this);
	}

	o.onUpdateProperties = function (_properties) {
		this.accessory.onUpdateProperties(_properties);
		::Legends.Items.NamedBeast.onUpdateTrophyProperties(this, _properties);
	}
});
