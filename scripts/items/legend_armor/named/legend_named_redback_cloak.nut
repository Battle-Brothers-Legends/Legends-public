this.legend_named_redback_cloak <- this.inherit("scripts/items/legend_armor/cloak/legend_redback_cloak", {
	m = {
		BaseName = "",
		Potential = {
			Condition = { min = 12, max = 15 },
			StaminaModifier = { min = 1, max = 0 }
		}
	},
	function create() {
		this.legend_redback_cloak.create();
		::Legends.Items.NamedBeast.onCreate(this, "legend_armor.body.legend_named_redback_cloak", 9000);
	}

	function setName(_prefix = "") {
		::Legends.Items.NamedBeast.setName(this, _prefix);
	}

	function getTooltip() {
		return ::Legends.Items.NamedBeast.getLayerTooltip(this, this.legend_redback_cloak.getTooltip());
	}

	function onSerialize(_out) {
		::Legends.Items.NamedBeast.onSerializeLayer(this, _out);
		this.legend_redback_cloak.onSerialize(_out);
	}

	function onDeserialize(_in) {
		::Legends.Items.NamedBeast.onDeserializeLayer(this, _in);
		this.legend_redback_cloak.onDeserialize(_in);
	}
});
