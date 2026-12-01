this.legend_named_pauldrons_kraken <- this.inherit("scripts/items/legend_armor/armor_upgrades/legend_armor_pauldrons_kraken", {
	m = {
		BaseName = "",
		Potential = {
			Condition = { min = 50, max = 60 },
			StaminaModifier = { min = 4, max = 2 },
			DirectDamageModifier = { min = 36, max = 45 }
		}
	},
	function create() {
		this.legend_armor_pauldrons_kraken.create();
		::Legends.Items.NamedBeast.onCreate(this, "legend_armor_upgrade.body.legend_named_pauldrons_kraken", 6000);
	}

	function setName(_prefix = "") {
		::Legends.Items.NamedBeast.setName(this, _prefix);
	}

	function getTooltip() {
		return ::Legends.Items.NamedBeast.getLayerTooltip(this, this.legend_armor_pauldrons_kraken.getTooltip());
	}

	function onSerialize(_out) {
		::Legends.Items.NamedBeast.onSerializeLayer(this, _out);
		this.legend_armor_pauldrons_kraken.onSerialize(_out);
	}

	function onDeserialize(_in) {
		::Legends.Items.NamedBeast.onDeserializeLayer(this, _in);
		this.legend_armor_pauldrons_kraken.onDeserialize(_in);
	}
});
