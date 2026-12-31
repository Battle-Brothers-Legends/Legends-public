this.legend_basilisk_trophy_item <- this.inherit("scripts/items/accessory/accessory", {
	m = {
		HeadHitChance = 5,
		HeadDamage = 20
	},
	function create()
	{
		this.accessory.create();
		this.m.ID = "accessory.legend_basilisk_trophy";
		this.m.Name = "Basilisk Trophy Necklace";
		this.m.Description = "This trophy fashioned from an eye and feathers of a Basilisk stares blankly at those next to die on the battlefield";
		this.m.SlotType = ::Const.ItemSlot.Accessory;
		this.m.IsDroppedAsLoot = true;
		this.m.ShowOnCharacter = true;
		this.m.IconLarge = "";
		this.m.Icon = "accessory/basilisk_trophy.png";
		this.m.Sprite = "basilisk_trophy"; //pulled from XML file under entity -> details
		this.m.Value = 1500;
	}

	function getTooltip() {
		return ::Legends.Items.NamedBeast.getTrophyTooltip(this);
	}

	function getSellPriceMult()
	{
		return ::World.State.getCurrentTown().getBeastPartsPriceMult();
	}

	function getBuyPriceMult()
	{
		return ::World.State.getCurrentTown().getBeastPartsPriceMult();
	}

	function onUpdateProperties(_properties) {
		this.accessory.onUpdateProperties(_properties);
		::Legends.Items.NamedBeast.onUpdateTrophyProperties(this, _properties);
	}
});

