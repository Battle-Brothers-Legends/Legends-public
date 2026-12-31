this.legend_named_ghoul_trophy_item <- this.inherit("scripts/items/accessory/ghoul_trophy_item", {
	m = {
		BaseName = "",
		Potential = {
			Resolve = { min = 5, max = 8 },
			Threat = { min = 4, max = 6 }
		}
	},
	function create() {
		this.ghoul_trophy_item.create();
		::Legends.Items.NamedBeast.onCreateTrophy(this, "accessory.legend_named_ghoul_trophy", 2500);
	}

	function setName(_prefix = "") {
		::Legends.Items.NamedBeast.setName(this, _prefix);
	}

	function getIconOverlay() {
		return ::Legends.Items.NamedBeast.getIconOverlay(this);
	}

	function getTooltip() {
		return ::Legends.Items.NamedBeast.getTrophyTooltip(this);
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
