this.legend_named_demon_alp_helmet <- this.inherit("scripts/items/legend_helmets/helm/legend_helmet_demon_alp_helmet", {
	m = {
		BaseName = "",
		Potential = {
			Condition = { min = 150, max = 175 },
			StaminaModifier = { min = 4, max = 2 },
			Vision = { min = 1, max = 0 }
		}
	},
	function create() {
		this.legend_helmet_demon_alp_helmet.create();
		::Legends.Items.NamedBeast.onCreate(this, "armor.head.legend_named_demon_alp_helmet", 7000);
	}

	function setName(_prefix = "") {
		::Legends.Items.NamedBeast.setName(this, _prefix);
	}

	function getTooltip() {
		return ::Legends.Items.NamedBeast.getLayerTooltip(this, this.legend_helmet_demon_alp_helmet.getTooltip());
	}

	function onSerialize(_out) {
		::Legends.Items.NamedBeast.onSerializeLayer(this, _out);
		this.legend_helmet_demon_alp_helmet.onSerialize(_out);
	}

	function onDeserialize(_in) {
		::Legends.Items.NamedBeast.onDeserializeLayer(this, _in);
		this.legend_helmet_demon_alp_helmet.onDeserialize(_in);
	}
});
