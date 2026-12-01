this.legend_named_white_wolf_helm <- this.inherit("scripts/items/legend_helmets/vanity/legend_helmet_white_wolf_helm", {
	m = {
		BaseName = "",
		Potential = {
			Condition = { min = 15, max = 25 },
			StaminaModifier = { min = 1, max = 0 },
			Vision = { min = 0, max = 0 }
		}
	},
	function create() {
		this.legend_helmet_white_wolf_helm.create();
		::Legends.Items.NamedBeast.onCreate(this, "armor.head.legend_named_white_wolf_helm", 600);
	}

	function setName(_prefix = "") {
		::Legends.Items.NamedBeast.setName(this, _prefix);
	}

	function getTooltip() {
		return ::Legends.Items.NamedBeast.getLayerTooltip(this, this.legend_helmet_white_wolf_helm.getTooltip());
	}

	function onSerialize(_out) {
		::Legends.Items.NamedBeast.onSerializeLayer(this, _out);
		this.legend_helmet_white_wolf_helm.onSerialize(_out);
	}

	function onDeserialize(_in) {
		::Legends.Items.NamedBeast.onDeserializeLayer(this, _in);
		this.legend_helmet_white_wolf_helm.onDeserialize(_in);
	}
});
