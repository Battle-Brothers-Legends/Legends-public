this.legend_named_alp_trophy_item <- this.inherit("scripts/items/accessory/alp_trophy_item", {
	m = {
		BaseName = "",
		Bonus = null,
		Potential = {
			Bravery = { min = 4, max = 8 },
			Initiative = { min = 6, max = 12 }
		}
	},
	function create() {
		this.alp_trophy_item.create();
		this.m.Icon = "accessory/legend_named_alp_trophy.png";
		::Legends.Items.NamedBeast.onCreateTrophy(this, "accessory.legend_named_alp_trophy", 2500);
	}

	function setName(_prefix = "") {
		::Legends.Items.NamedBeast.setName(this, _prefix);
	}

	function getTooltip() {
		return ::Legends.Items.NamedBeast.getTrophyTooltip(this, this.alp_trophy_item.getTooltip());
	}

	function onUpdateProperties(_properties) {
		this.alp_trophy_item.onUpdateProperties(_properties);
		::Legends.Items.NamedBeast.onUpdateTrophyProperties(this, _properties);
	}

	function onSerialize(_out) {
		::Legends.Items.NamedBeast.onSerializeTrophy(this, _out);
		this.alp_trophy_item.onSerialize(_out);
	}

	function onDeserialize(_in) {
		::Legends.Items.NamedBeast.onDeserializeTrophy(this, _in);
		this.alp_trophy_item.onDeserialize(_in);
	}
});
