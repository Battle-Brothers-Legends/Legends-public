this.legend_named_hyena_helm <- this.inherit("scripts/items/legend_helmets/vanity/legend_helmet_hyena_helm", {
	m = {
		BaseName = "",
		Potential = {
			Condition = { min = 15, max = 25 },
			StaminaModifier = { min = 0, max = 0 },
			Vision = { min = 0, max = 0 },
			InitiativeModifier = { min = 9, max = 14 }
		}
	},
	function create() {
		this.legend_helmet_hyena_helm.create();
		::Legends.Items.NamedBeast.onCreate(this, "armor.head.legend_named_hyena_helm", 300);
	}

	function setName(_prefix = "") {
		::Legends.Items.NamedBeast.setName(this, _prefix);
	}

	function getTooltip() {
		return ::Legends.Items.NamedBeast.getLayerTooltip(this, this.legend_helmet_hyena_helm.getTooltip());
	}

	function onSerialize(_out) {
		::Legends.Items.NamedBeast.onSerializeLayer(this, _out);
		this.legend_helmet_hyena_helm.onSerialize(_out);
	}

	function onDeserialize(_in) {
		::Legends.Items.NamedBeast.onDeserializeLayer(this, _in);
		this.legend_helmet_hyena_helm.onDeserialize(_in);
	}
});
