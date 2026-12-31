this.legend_named_unhold_fur_cloak <- this.inherit("scripts/items/legend_armor/cloak/legend_unhold_fur_cloak", {
	m = {
		BaseName = "",
		Potential = {
			Condition = { min = 29, max = 37 },
			StaminaModifier = { min = 2, max = 0 },
			Reduction = { min = 24, max = 32 }
		}
	},
	function create() {
		this.legend_unhold_fur_cloak.create();
		::Legends.Items.NamedBeast.onCreate(this, "legend_armor.body.legend_named_unhold_fur_cloak", 3000);
	}

	function setName(_prefix = "") {
		::Legends.Items.NamedBeast.setName(this, _prefix);
	}

	function getTooltip() {
		return ::Legends.Items.NamedBeast.getLayerTooltip(this, this.legend_unhold_fur_cloak.getTooltip());
	}

	function onSerialize(_out) {
		::Legends.Items.NamedBeast.onSerializeLayer(this, _out);
		this.legend_unhold_fur_cloak.onSerialize(_out);
	}

	function onDeserialize(_in) {
		::Legends.Items.NamedBeast.onDeserializeLayer(this, _in);
		this.legend_unhold_fur_cloak.onDeserialize(_in);
	}
});
