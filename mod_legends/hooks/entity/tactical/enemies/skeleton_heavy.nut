::mods_hookExactClass("entity/tactical/enemies/skeleton_heavy", function (o) {
	// o.onFactionChanged <- function ()
	// {
	// 	this.actor.onFactionChanged();
	// 	local flip = this.isAlliedWithPlayer()
	// 	flip = !flip
	// 	foreach (a in ::Const.CharacterSprites.Helmets)
	// 	{
	// 		if (!this.hasSprite(a))
	// 		{
	// 			continue;
	// 		}
	// 		this.getSprite(a).setHorizontalFlipping(flip);
	// 	}
	// }

	local onInit = o.onInit;
	o.onInit = function () {
		onInit();
		if (::Legends.isLegendaryDifficulty()) {
			::Legends.Perks.grant(this, ::Legends.Perk.ShieldExpert);
			::Legends.Perks.grant(this, ::Legends.Perk.BattleForged);
			::Legends.Perks.grant(this, ::Legends.Perk.CripplingStrikes);
			::Legends.Perks.grant(this, ::Legends.Perk.CoupDeGrace);
		}
		if (!::Tactical.State.isScenarioMode() && ::World.getTime().Days >= ::Const.World.Scaling.AncientDead.LegendsSkeletonShieldSpecDay) {
			::Legends.Perks.grant(this, ::Legends.Perk.ShieldExpert);
		}
	};

	o.assignRandomEquipment = function () {
		if (this.m.Items.hasEmptySlot(::Const.ItemSlot.Mainhand)) {
			local weapons = [
				"weapons/ancient/ancient_sword",
				"weapons/ancient/legend_gladius",
				"weapons/ancient/khopesh"
			];

			if (this.m.Items.hasEmptySlot(::Const.ItemSlot.Offhand)) {
				weapons.extend([
					"weapons/ancient/warscythe",
					"weapons/ancient/crypt_cleaver",
					"weapons/ancient/rhomphaia"
				]);
			}

			this.m.Items.equip(this.new("scripts/items/" + weapons[::Math.rand(0, weapons.len() - 1)]));
		}

		if (this.m.Items.hasEmptySlot(::Const.ItemSlot.Offhand)) {
			this.m.Items.equip(this.new("scripts/items/shields/ancient/tower_shield"));
		}

		if (this.m.Items.hasEmptySlot(::Const.ItemSlot.Body)) {
			local armor = [
				[1, ::Legends.Armor.Ancient.ancient_plated_scale_hauberk],
				[1, ::Legends.Armor.Ancient.ancient_scale_coat],
				[1, ::Legends.Armor.Ancient.ancient_plate_harness],
				[1, ::Legends.Armor.Ancient.ancient_plated_mail_hauberk]
			];
			local item = ::Legends.Items.pickArmor(armor);
			this.m.Items.equip(item);
		}

		if (this.m.Items.hasEmptySlot(::Const.ItemSlot.Head)) {
			local item = ::Legends.Items.pickHelmet([
				[66, ::Legends.Helmet.Ancient.ancient_honorguard_helmet]
			]);
			if (item != null) {
				this.m.Items.equip(item);
			}
		}
	};

	o.makeMiniboss = function () {
		if (!this.actor.makeMiniboss()) {
			return false;
		}

		this.getSprite("miniboss").setBrush("bust_miniboss");
		local weapons = [
			"named_khopesh",
			"named_crypt_cleaver",
			"named_warscythe",
			"legend_named_gladius"
		];
		this.m.Items.equip(this.new("scripts/items/weapons/named/" + weapons[::Math.rand(0, weapons.len() - 1)]));

		if (this.m.Items.hasEmptySlot(::Const.ItemSlot.Offhand)) {
			this.m.Items.equip(this.new("scripts/items/shields/ancient/tower_shield"));
		}

		this.m.Items.equip(::Legends.Items.pickArmor([
			[1, ::Legends.Armor.Ancient.ancient_heavy_restored_armor]
		]));

		this.m.Items.equip(::Legends.Items.pickHelmet([
			[1, ::Legends.Helmet.Ancient.ancient_heavy_restored_helmet]
		]));

		::Legends.Perks.grant(this, ::Legends.Perk.DevastatingStrikes);
		::Legends.Perks.grant(this, ::Legends.Perk.NineLives);
		::Legends.Perks.grant(this, ::Legends.Perk.LegendTerrifyingVisage);
		::Legends.Perks.grant(this, ::Legends.Perk.LegendBackswing);
		::Legends.Perks.grant(this, ::Legends.Perk.SteelBrow);
		return true;
	};
});
