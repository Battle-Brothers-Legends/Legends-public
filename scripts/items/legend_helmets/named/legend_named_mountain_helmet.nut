this.legend_named_mountain_helmet <- this.inherit("scripts/items/legend_helmets/helm/legend_helmet_mountain_helmet", {
	m = {
		BaseName = "",
		Potential = {
			Condition = { min = 265, max = 300 },
			StaminaModifier = { min = 17, max = 14 },
			Vision = { min = 2, max = 1 }
		}
	},
	function create() {
		this.legend_helmet_mountain_helmet.create();
		::Legends.Items.NamedBeast.onCreate(this, "armor.head.legend_named_mountain_helmet", 7500);
	}

	function setName(_prefix = "") {
		::Legends.Items.NamedBeast.setName(this, _prefix);
	}

	function getTooltip() {
		return ::Legends.Items.NamedBeast.getLayerTooltip(this, this.legend_helmet_mountain_helmet.getTooltip());
	}

	function onSerialize(_out) {
		::Legends.Items.NamedBeast.onSerializeLayer(this, _out);
		this.legend_helmet_mountain_helmet.onSerialize(_out);
	}

	function onDeserialize(_in) {
		::Legends.Items.NamedBeast.onDeserializeLayer(this, _in);
		this.legend_helmet_mountain_helmet.onDeserialize(_in);
	}
});
