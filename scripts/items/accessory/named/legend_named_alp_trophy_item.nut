this.legend_named_alp_trophy_item <- this.inherit("scripts/items/accessory/alp_trophy_item", {
	m = {
		BaseName = "",
		Potential = {
			XPGain = { min = 6, max = 9 },
			NightMitigation = { min = 30, max = 45 }
		}
	},
	function create() {
		this.alp_trophy_item.create();
		::Legends.Items.NamedBeast.onCreateTrophy(this, "accessory.legend_named_alp_trophy", 2500);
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
		this.alp_trophy_item.onSerialize(_out);
	}

	function onDeserialize(_in) {
		::Legends.Items.NamedBeast.onDeserializeTrophy(this, _in);
		this.alp_trophy_item.onDeserialize(_in);
	}
});
