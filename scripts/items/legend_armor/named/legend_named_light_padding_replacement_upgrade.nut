this.legend_named_light_padding_replacement_upgrade <- this.inherit("scripts/items/legend_armor/armor_upgrades/legend_light_padding_replacement_upgrade", {
	m = {
		BaseName = "",
		Potential = {
			Condition = { min = 12, max = 14 },
			StaminaModifier = { min = 0, max = 0 },
			FatiguePenaltyMultiplier = { min = 32, max = 40 }
		}
	},
	function create() {
		this.legend_light_padding_replacement_upgrade.create();
		::Legends.Items.NamedBeast.onCreate(this, "legend_armor_upgrade.body.legend_named_light_padding_replacement", 5000);
	}

	function setName(_prefix = "") {
		::Legends.Items.NamedBeast.setName(this, _prefix);
	}

	function getTooltip() {
		return ::Legends.Items.NamedBeast.getLayerTooltip(this, this.legend_light_padding_replacement_upgrade.getTooltip());
	}

	function onSerialize(_out) {
		::Legends.Items.NamedBeast.onSerializeLayer(this, _out);
		this.legend_light_padding_replacement_upgrade.onSerialize(_out);
	}

	function onDeserialize(_in) {
		::Legends.Items.NamedBeast.onDeserializeLayer(this, _in);
		this.legend_light_padding_replacement_upgrade.onDeserialize(_in);
	}
});
