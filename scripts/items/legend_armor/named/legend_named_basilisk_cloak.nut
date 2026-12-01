this.legend_named_basilisk_cloak <- this.inherit("scripts/items/legend_armor/cloak/legend_basilisk_cloak", {
	m = {
		BaseName = "",
		Potential = {
			Condition = { min = 34, max = 40 },
			StaminaModifier = { min = 3, max = 1 }
		}
	},
	function create() {
		this.legend_basilisk_cloak.create();
		::Legends.Items.NamedBeast.onCreate(this, "legend_armor.body.legend_named_basilisk_cloak", 2400);
	}

	function setName(_prefix = "") {
		::Legends.Items.NamedBeast.setName(this, _prefix);
	}

	function getTooltip() {
		return ::Legends.Items.NamedBeast.getLayerTooltip(this, this.legend_basilisk_cloak.getTooltip());
	}

	function onSerialize(_out) {
		::Legends.Items.NamedBeast.onSerializeLayer(this, _out);
		this.legend_basilisk_cloak.onSerialize(_out);
	}

	function onDeserialize(_in) {
		::Legends.Items.NamedBeast.onDeserializeLayer(this, _in);
		this.legend_basilisk_cloak.onDeserialize(_in);
	}
});
