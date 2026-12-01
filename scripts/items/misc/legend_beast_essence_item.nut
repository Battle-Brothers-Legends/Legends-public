this.legend_beast_essence_item <- this.inherit("scripts/items/item", {
	m = {
		EssenceType = null,
		ChampionName = "",
		Seed = 0
	},
	function create() {
		this.item.create();
		this.m.ID = "misc.legend_beast_essence";
		this.m.SlotType = ::Const.ItemSlot.None;
		this.m.ItemType = ::Const.Items.ItemType.Usable;
		this.m.IsDroppedAsLoot = true;
		this.m.IsAllowedInBag = false;
		this.m.IsUsable = true;
		this.m.Value = 2000;
		this.m.Seed = ::Math.rand(1, 1000000000);
		this.setEssenceType("alps");
	}

	function getEssenceType() {
		return this.m.EssenceType;
	}

	function getChampionName() {
		return this.m.ChampionName;
	}

	function getSeed() {
		return this.m.Seed;
	}

	function setEssenceType(_type, _championName = "") {
		local beast = _type in ::Legends.Essence.Names ? ::Legends.Essence.Names[_type] : "Beast";
		this.m.EssenceType = _type;
		this.m.ChampionName = _championName;
		this.m.ID = "misc.legend_beast_essence_" + _type;
		this.m.Name = beast + " Essence";
		this.m.Description = "A vial holding the distilled essence of a mighty " + beast + ". Poured over gear made from such a beast, it awakens the power still lingering within.";
		this.m.Icon = "consumables/essence_vial_" + _type + ".png";
	}

	function getTooltip() {
		local result = [
			{
				id = 1,
				type = "title",
				text = this.getName()
			},
			{
				id = 2,
				type = "description",
				text = this.getDescription()
			},
			{
				id = 66,
				type = "text",
				text = this.getValueString()
			},
			{
				id = 3,
				type = "image",
				image = this.getIcon()
			}
		];

		if (this.m.ChampionName != "") {
			result.push({
				id = 6,
				type = "text",
				icon = "ui/icons/special.png",
				text = "Drawn from " + this.m.ChampionName
			});
		}

		result.extend([
			{
				id = 65,
				type = "text",
				icon = "ui/icons/special.png",
				text = "Drag onto gear made from this beast, either in the stash or on the selected character.\nRegular gear becomes named, named gear has its stats rerolled."
			},
			{
				id = 67,
				type = "text",
				icon = "ui/icons/special.png",
				text = "This item will be consumed in the process."
			}
		]);
		return result;
	}

	function playInventorySound(_eventType) {
		::Sound.play("sounds/bottle_01.wav", ::Const.Sound.Volume.Inventory);
	}

	function onUse(_actor, _item = null) {
		return ::Legends.Essence.applyToActor(this, _actor);
	}

	function onSerialize(_out) {
		this.item.onSerialize(_out);
		_out.writeString(this.m.EssenceType);
		_out.writeString(this.m.ChampionName);
		_out.writeI32(this.m.Seed);
	}

	function onDeserialize(_in) {
		this.item.onDeserialize(_in);
		local type = _in.readString();
		local championName = _in.readString();
		this.m.Seed = _in.readI32();
		this.setEssenceType(type, championName);
	}
});
