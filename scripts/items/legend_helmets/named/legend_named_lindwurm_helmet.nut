this.legend_named_lindwurm_helmet <- this.inherit("scripts/items/legend_helmets/helm/legend_helmet_lindwurm_helmet", {
	m = {
		NameList = ["Lindwurm\'s Head", "Lizard Headpiece", "Dragon\'s Dome", "Lindwurm Ward", "Wurmscale Helmet", "Lindwurm Mask"],
		Potential = {
			Condition = { min = 120, max = 140 },
			StaminaModifier = { min = 5, max = 3 },
			Vision = { min = 0, max = 0 }
		}
	},
	function create() {
		this.legend_helmet_lindwurm_helmet.create();
		this.m.ID = "armor.head.legend_named_lindwurm_helmet";
		this.m.ItemType = this.m.ItemType | ::Const.Items.ItemType.Named;
		this.m.Value = 3000;
		this.randomizeValues();
	}

	function randomizeValues() {
		this.m.Vision = -::Legends.Items.NamedBeast.rand(this.m.Potential.Vision);
		this.m.StaminaModifier = -::Legends.Items.NamedBeast.rand(this.m.Potential.StaminaModifier);
		this.m.Condition = ::Legends.Items.NamedBeast.rand(this.m.Potential.Condition) * 1.0;
		this.m.ConditionMax = this.m.Condition;
	}

	function setName(_prefix = "") {
		this.m.Name = _prefix + this.m.NameList[::Math.rand(0, this.m.NameList.len() - 1)];
	}

	function getTooltip() {
		return ::Legends.Items.NamedBeast.getLayerTooltip(this, this.legend_helmet_lindwurm_helmet.getTooltip());
	}

	function onSerialize(_out) {
		this.legend_helmet_lindwurm_helmet.onSerialize(_out);
		_out.writeString(this.m.Name);
		_out.writeF32(this.m.ConditionMax);
		_out.writeI8(this.m.StaminaModifier);
		_out.writeI8(this.m.Vision);
	}

	function onDeserialize(_in) {
		this.legend_helmet_lindwurm_helmet.onDeserialize(_in);
		this.m.Name = _in.readString();
		this.m.ConditionMax = _in.readF32();
		this.m.StaminaModifier = _in.readI8();
		this.m.Vision = _in.readI8();
	}
});
