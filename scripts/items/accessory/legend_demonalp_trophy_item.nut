this.legend_demonalp_trophy_item <- this.inherit("scripts/items/accessory/accessory", {
	m = {
		XPGain = 10,
		Vision = 1,
		NightMitigation = 50
	},

	function create() {
		this.accessory.create();
		this.m.ID = "accessory.legend_demonalp_trophy";
		this.m.Name = "Demon Alp Trophy Necklace";
		this.m.Description = "This necklace fashioned from trophies taken of various demon alps declares the one wearing it a veteran of battle against supernatural nocturnal predators, and not easily daunted.";
		this.m.SlotType = ::Const.ItemSlot.Accessory;
		this.m.IsDroppedAsLoot = true;
		this.m.ShowOnCharacter = true;
		this.m.IconLarge = "";
		this.m.Icon = "accessory/demonalp_trophy.png";
		this.m.Sprite = "alp_trophy";
		this.m.Value = 2500;
	}

	function getTooltip() {
		return ::Legends.Items.NamedBeast.getTrophyTooltip(this);
	}

	function onUpdateProperties(_properties) {
		this.accessory.onUpdateProperties(_properties);
		::Legends.Items.NamedBeast.onUpdateTrophyProperties(this, _properties);
	}
});
