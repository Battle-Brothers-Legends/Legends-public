this.legend_named_demonalp_trophy_item <- this.inherit("scripts/items/accessory/legend_demonalp_trophy_item", {
	m = {
		BaseName = "",
		Bonus = null,
		Potential = {
			Bravery = { min = 6, max = 10 },
			Initiative = { min = 8, max = 15 }
		}
	},
	function create() {
		this.legend_demonalp_trophy_item.create();
		::Legends.Items.NamedBeast.onCreateTrophy(this, "accessory.legend_named_demonalp_trophy", 4000);
	}

	function setName(_prefix = "") {
		::Legends.Items.NamedBeast.setName(this, _prefix);
	}

	function getTooltip() {
		return ::Legends.Items.NamedBeast.getTrophyTooltip(this, this.legend_demonalp_trophy_item.getTooltip());
	}

	function onUpdateProperties(_properties) {
		this.legend_demonalp_trophy_item.onUpdateProperties(_properties);
		::Legends.Items.NamedBeast.onUpdateTrophyProperties(this, _properties);
	}

	function onSerialize(_out) {
		::Legends.Items.NamedBeast.onSerializeTrophy(this, _out);
		this.legend_demonalp_trophy_item.onSerialize(_out);
	}

	function onDeserialize(_in) {
		::Legends.Items.NamedBeast.onDeserializeTrophy(this, _in);
		this.legend_demonalp_trophy_item.onDeserialize(_in);
	}
});
