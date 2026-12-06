this.legend_executioner_high <- this.inherit("scripts/entity/tactical/humans/executioner", {
	m = {},
	function create() {
		this.executioner.create();
		this.m.Type = ::Const.EntityType.LegendExecutionerHigh;
		this.m.XP = ::Const.Tactical.Actor.LegendExecutionerHigh.XP;
		this.actor.create();
	}

	function onInit()
	{
		this.executioner.onInit();
		this.m.Skills.update();
	}

	function assignRandomEquipment ()
	{
		if (this.m.Items.hasEmptySlot(::Const.ItemSlot.Mainhand))
		{
			local weapons = [
				"weapons/oriental/two_handed_scimitar",
				"weapons/oriental/two_handed_scimitar",
				"weapons/two_handed_hammer",
				"weapons/two_handed_flanged_mace",
				"weapons/two_handed_flail",
				"weapons/bardiche"
			];

			this.m.Items.equip(this.new("scripts/items/" + weapons[::Math.rand(0, weapons.len() - 1)]));
		}


		if (this.m.Items.hasEmptySlot(::Const.ItemSlot.Body))
		{
			this.m.Items.equip(::Legends.Items.pickArmor([
				[1, ::Legends.Armor.Standard.heavy_lamellar_armor]
			]));
		}

		if (this.m.Items.hasEmptySlot(::Const.ItemSlot.Head))
		{
			local helm = [
				[1, ::Legends.Helmet.Southern.southern_helmet_with_coif],
				[2, ::Legends.Helmet.Southern.turban_helmet],
				[3, ::Legends.Helmet.Southern.janissary_helmet]
			];
			this.m.Items.equip(::Legends.Items.pickHelmet(helm));
		}
	}

});

