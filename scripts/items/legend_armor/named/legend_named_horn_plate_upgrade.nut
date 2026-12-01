this.legend_named_horn_plate_upgrade <- this.inherit("scripts/items/legend_armor/armor_upgrades/legend_horn_plate_upgrade", {
	m = {
		BaseName = "",
		Potential = {
			Condition = { min = 46, max = 55 },
			StaminaModifier = { min = 6, max = 4 },
			DirectDamageModifier = { min = 36, max = 45 }
		}
	},
	function create() {
		this.legend_horn_plate_upgrade.create();
		::Legends.Items.NamedBeast.onCreate(this, "legend_armor_upgrade.body.legend_named_horn_plate", 6000);
	}

	function setName(_prefix = "") {
		::Legends.Items.NamedBeast.setName(this, _prefix);
	}

	function getTooltip() {
		return ::Legends.Items.NamedBeast.getLayerTooltip(this, this.legend_horn_plate_upgrade.getTooltip());
	}

	function onSerialize(_out) {
		::Legends.Items.NamedBeast.onSerializeLayer(this, _out);
		this.legend_horn_plate_upgrade.onSerialize(_out);
	}

	function onDeserialize(_in) {
		::Legends.Items.NamedBeast.onDeserializeLayer(this, _in);
		this.legend_horn_plate_upgrade.onDeserialize(_in);
	}
});
