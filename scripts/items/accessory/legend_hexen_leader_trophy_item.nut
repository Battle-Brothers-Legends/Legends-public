this.legend_hexen_leader_trophy_item <- this.inherit("scripts/items/accessory/accessory", {
	m = {
		Resolve = 10
	},
	function create()
	{
		this.accessory.create();
		this.m.ID = "accessory.legend_hexen_leader_trophy";
		this.m.Name = "Hexen Coven Leader Trophy Necklace";
		this.m.Description = "This necklace fashioned from trophies taken of slain Hexe Coven Leaders declares the one wearing it a veteran of battle against vile sorcery, and not easily daunted.";
		this.m.SlotType = ::Const.ItemSlot.Accessory;
		this.m.IsDroppedAsLoot = true;
		this.m.ShowOnCharacter = true;
		this.m.IconLarge = "";
		this.m.Icon = "accessory/hexe_leader_trophy.png";
		this.m.Sprite = "hexe_leader_trophy";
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

