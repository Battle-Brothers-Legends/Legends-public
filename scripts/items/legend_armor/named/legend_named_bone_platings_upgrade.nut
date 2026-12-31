this.legend_named_bone_platings_upgrade <- this.inherit("scripts/items/legend_armor/armor_upgrades/legend_bone_platings_upgrade", {
	m = {
		BaseName = "",
		Potential = {
			Condition = { min = 1, max = 1 },
			StaminaModifier = { min = 2, max = 1 }
		}
	},
	function create() {
		this.legend_bone_platings_upgrade.create();
		this.m.Hits = 2;
		::Legends.Items.NamedBeast.onCreate(this, "legend_armor_upgrade.body.legend_named_bone_platings", 2500);
	}

	function setName(_prefix = "") {
		::Legends.Items.NamedBeast.setName(this, _prefix);
	}

	function getTooltip() {
		return ::Legends.Items.NamedBeast.getLayerTooltip(this, this.legend_bone_platings_upgrade.getTooltip());
	}

	function onSerialize(_out) {
		::Legends.Items.NamedBeast.onSerializeLayer(this, _out);
		this.legend_bone_platings_upgrade.onSerialize(_out);
	}

	function onDeserialize(_in) {
		::Legends.Items.NamedBeast.onDeserializeLayer(this, _in);
		this.legend_bone_platings_upgrade.onDeserialize(_in);
	}
});
