this.legend_named_white_wolf_pelt_cloak <- this.inherit("scripts/items/legend_armor/cloak/legend_armor_white_wolf_pelt_cloak", {
	m = {
		BaseName = "",
		Potential = {
			Condition = { min = 34, max = 40 },
			StaminaModifier = { min = 2, max = 0 },
			ThreatModifier = { min = 18, max = 22 }
		}
	},
	function create() {
		this.legend_armor_white_wolf_pelt_cloak.create();
		::Legends.Items.NamedBeast.onCreate(this, "legend_armor.body.legend_named_white_wolf_pelt_cloak", 9000);
	}

	function setName(_prefix = "") {
		::Legends.Items.NamedBeast.setName(this, _prefix);
	}

	function getTooltip() {
		return ::Legends.Items.NamedBeast.getLayerTooltip(this, this.legend_armor_white_wolf_pelt_cloak.getTooltip());
	}

	function onSerialize(_out) {
		::Legends.Items.NamedBeast.onSerializeLayer(this, _out);
		this.legend_armor_white_wolf_pelt_cloak.onSerialize(_out);
	}

	function onDeserialize(_in) {
		::Legends.Items.NamedBeast.onDeserializeLayer(this, _in);
		this.legend_armor_white_wolf_pelt_cloak.onDeserialize(_in);
	}
});
