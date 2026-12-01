this.legend_named_hexen_leader_cloak <- this.inherit("scripts/items/legend_armor/cloak/legend_hexen_leader_cloak", {
	m = {
		BaseName = "",
		Potential = {
			Condition = { min = 29, max = 33 },
			StaminaModifier = { min = 2, max = 0 },
			BraveryMult = { min = 112, max = 120 }
		}
	},
	function create() {
		this.legend_hexen_leader_cloak.create();
		::Legends.Items.NamedBeast.onCreate(this, "legend_armor.body.legend_named_hexen_leader_cloak", 10000);
	}

	function setName(_prefix = "") {
		::Legends.Items.NamedBeast.setName(this, _prefix);
	}

	function getTooltip() {
		return ::Legends.Items.NamedBeast.getLayerTooltip(this, this.legend_hexen_leader_cloak.getTooltip());
	}

	function onSerialize(_out) {
		::Legends.Items.NamedBeast.onSerializeLayer(this, _out);
		this.legend_hexen_leader_cloak.onSerialize(_out);
	}

	function onDeserialize(_in) {
		::Legends.Items.NamedBeast.onDeserializeLayer(this, _in);
		this.legend_hexen_leader_cloak.onDeserialize(_in);
	}
});
