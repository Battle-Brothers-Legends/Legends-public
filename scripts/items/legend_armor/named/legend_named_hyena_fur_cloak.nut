this.legend_named_hyena_fur_cloak <- this.inherit("scripts/items/legend_armor/cloak/legend_hyena_fur_cloak", {
	m = {
		BaseName = "",
		Potential = {
			Condition = { min = 12, max = 14 },
			StaminaModifier = { min = 0, max = 0 },
			InitiativeModifier = { min = 18, max = 26 }
		}
	},
	function create() {
		this.legend_hyena_fur_cloak.create();
		::Legends.Items.NamedBeast.onCreate(this, "legend_armor.body.legend_named_hyena_fur_cloak", 1800);
	}

	function setName(_prefix = "") {
		::Legends.Items.NamedBeast.setName(this, _prefix);
	}

	function getTooltip() {
		return ::Legends.Items.NamedBeast.getLayerTooltip(this, this.legend_hyena_fur_cloak.getTooltip());
	}

	function onSerialize(_out) {
		::Legends.Items.NamedBeast.onSerializeLayer(this, _out);
		this.legend_hyena_fur_cloak.onSerialize(_out);
	}

	function onDeserialize(_in) {
		::Legends.Items.NamedBeast.onDeserializeLayer(this, _in);
		this.legend_hyena_fur_cloak.onDeserialize(_in);
	}
});
