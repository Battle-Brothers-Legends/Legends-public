this.legend_named_demonalp_trophy_item <- this.inherit("scripts/items/accessory/legend_demonalp_trophy_item", {
	m = {
		BaseName = "",
		Potential = {
			XPGain = { min = 12, max = 18 },
			NightMitigation = { min = 55, max = 75 }
		}
	},
	function create() {
		this.legend_demonalp_trophy_item.create();
		::Legends.Items.NamedBeast.onCreateTrophy(this, "accessory.legend_named_demonalp_trophy", 4000);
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
		this.legend_demonalp_trophy_item.onSerialize(_out);
	}

	function onDeserialize(_in) {
		::Legends.Items.NamedBeast.onDeserializeTrophy(this, _in);
		this.legend_demonalp_trophy_item.onDeserialize(_in);
	}
});
