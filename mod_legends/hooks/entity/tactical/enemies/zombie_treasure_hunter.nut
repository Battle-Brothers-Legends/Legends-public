::mods_hookExactClass("entity/tactical/enemies/zombie_treasure_hunter", function (o) {
	local onInit = o.onInit;
	o.onInit = function () {
		onInit();
		local b = this.m.BaseProperties;
		b.SurroundedBonus = 5; // resetting from vanilla
		b.IsImmuneToTaunt = true;
		b.IsImmuneToInsects = true;
		::Legends.Perks.grant(this, ::Legends.Perk.Backstabber);
		this.m.Skills.update();
	};

	o.assignRandomEquipment = function () {
		if (this.m.Items.getItemAtSlot(::Const.ItemSlot.Mainhand) == null) {
			local weapons = [
				"weapons/shamshir",
				"weapons/oriental/heavy_southern_mace"
			];

			if (this.m.Items.hasEmptySlot(::Const.ItemSlot.Offhand)) {
				weapons.extend([
					"weapons/oriental/two_handed_scimitar"
				]);
			}

			this.m.Items.equip(this.new("scripts/items/" + weapons[::Math.rand(0, weapons.len() - 1)]));
		}
		local aList = [
			[1, ::Legends.Armor.Southern.stitched_nomad_armor],
			[1, ::Legends.Armor.Southern.leather_nomad_robe],
			[1, ::Legends.Armor.Southern.nomad_robe],
			[1, ::Legends.Armor.Southern.thick_nomad_robe]
		];
		local armor = ::Legends.Items.pickArmor(aList);
		this.m.Items.equip(armor);
		local helmet = [
			[1, ::Legends.Helmet.Southern.nomad_head_wrap]
		];
		this.m.Items.equip(::Legends.Items.pickHelmet(helmet));
	};
});
