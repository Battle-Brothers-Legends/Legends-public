this.legend_named_hexen_trophy_item <- this.inherit("scripts/items/accessory/hexen_trophy_item", {
	m = {
		BaseName = "",
		Bonus = null,
		Potential = {
			Bravery = { min = 3, max = 7 },
			Initiative = { min = 4, max = 8 }
		}
	},
	function create() {
		this.hexen_trophy_item.create();
		::Legends.Items.NamedBeast.onCreateTrophy(this, "accessory.legend_named_hexen_trophy", 2500);
	}

	function setName(_prefix = "") {
		::Legends.Items.NamedBeast.setName(this, _prefix);
	}

	function getTooltip() {
		return ::Legends.Items.NamedBeast.getTrophyTooltip(this, this.hexen_trophy_item.getTooltip());
	}

	function onUpdateProperties(_properties) {
		this.hexen_trophy_item.onUpdateProperties(_properties);
		::Legends.Items.NamedBeast.onUpdateTrophyProperties(this, _properties);
	}

	function onSerialize(_out) {
		::Legends.Items.NamedBeast.onSerializeTrophy(this, _out);
		this.hexen_trophy_item.onSerialize(_out);
	}

	function onDeserialize(_in) {
		::Legends.Items.NamedBeast.onDeserializeTrophy(this, _in);
		this.hexen_trophy_item.onDeserialize(_in);
	}
});
