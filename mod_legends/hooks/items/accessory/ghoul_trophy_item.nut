::mods_hookExactClass("items/accessory/ghoul_trophy_item", function (o) {
	o.m.Resolve <- 4;
	o.m.Threat <- 3;

	o.getTooltip = function () {
		return ::Legends.Items.NamedBeast.getTrophyTooltip(this);
	}

	o.onUpdateProperties = function (_properties) {
		this.accessory.onUpdateProperties(_properties);
		::Legends.Items.NamedBeast.onUpdateTrophyProperties(this, _properties);
	}
});
