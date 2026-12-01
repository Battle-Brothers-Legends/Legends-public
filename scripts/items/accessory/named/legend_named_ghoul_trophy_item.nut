this.legend_named_ghoul_trophy_item <- this.inherit("scripts/items/accessory/ghoul_trophy_item", {
	m = {
		BaseName = "",
		Bonus = null,
		Potential = {
			Bravery = { min = 2, max = 5 },
			Threat = { min = 1, max = 3 }
		}
	},
	function create() {
		this.ghoul_trophy_item.create();
		this.m.Icon = "accessory/legend_named_ghoul_trophy.png";
		::Legends.Items.NamedBeast.onCreateTrophy(this, "accessory.legend_named_ghoul_trophy", 2500);
	}

	function setName(_prefix = "") {
		::Legends.Items.NamedBeast.setName(this, _prefix);
	}

	function getTooltip() {
		return ::Legends.Items.NamedBeast.getTrophyTooltip(this, this.ghoul_trophy_item.getTooltip());
	}

	function onUpdateProperties(_properties) {
		this.ghoul_trophy_item.onUpdateProperties(_properties);
		::Legends.Items.NamedBeast.onUpdateTrophyProperties(this, _properties);
	}

	function onSerialize(_out) {
		::Legends.Items.NamedBeast.onSerializeTrophy(this, _out);
		this.ghoul_trophy_item.onSerialize(_out);
	}

	function onDeserialize(_in) {
		::Legends.Items.NamedBeast.onDeserializeTrophy(this, _in);
		this.ghoul_trophy_item.onDeserialize(_in);
	}
});
