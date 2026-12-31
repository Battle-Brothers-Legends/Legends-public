this.legend_named_hexen_leader_trophy_item <- this.inherit("scripts/items/accessory/legend_hexen_leader_trophy_item", {
	m = {
		BaseName = "",
		Potential = {
			Resolve = { min = 12, max = 18 }
		}
	},
	function create() {
		this.legend_hexen_leader_trophy_item.create();
		::Legends.Items.NamedBeast.onCreateTrophy(this, "accessory.legend_named_hexen_leader_trophy", 5000);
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
		this.legend_hexen_leader_trophy_item.onSerialize(_out);
	}

	function onDeserialize(_in) {
		::Legends.Items.NamedBeast.onDeserializeTrophy(this, _in);
		this.legend_hexen_leader_trophy_item.onDeserialize(_in);
	}
});
