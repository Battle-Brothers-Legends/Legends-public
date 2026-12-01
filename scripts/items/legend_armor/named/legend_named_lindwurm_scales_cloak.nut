this.legend_named_lindwurm_scales_cloak <- this.inherit("scripts/items/legend_armor/cloak/legend_lindwurm_scales_cloak", {
	m = {
		BaseName = "",
		Potential = {
			Condition = { min = 29, max = 33 },
			StaminaModifier = { min = 2, max = 0 }
		}
	},
	function create() {
		this.legend_lindwurm_scales_cloak.create();
		::Legends.Items.NamedBeast.onCreate(this, "legend_armor.body.legend_named_lindwurm_scales_cloak", 3600);
	}

	function setName(_prefix = "") {
		::Legends.Items.NamedBeast.setName(this, _prefix);
	}

	function getTooltip() {
		return ::Legends.Items.NamedBeast.getLayerTooltip(this, this.legend_lindwurm_scales_cloak.getTooltip());
	}

	function onSerialize(_out) {
		::Legends.Items.NamedBeast.onSerializeLayer(this, _out);
		this.legend_lindwurm_scales_cloak.onSerialize(_out);
	}

	function onDeserialize(_in) {
		::Legends.Items.NamedBeast.onDeserializeLayer(this, _in);
		this.legend_lindwurm_scales_cloak.onDeserialize(_in);
	}
});
