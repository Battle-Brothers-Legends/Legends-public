::mods_hookExactClass("entity/tactical/humans/standard_bearer", function(o)
{
	local create = o.create;
	o.create = function () {
		create();
		this.setGender(this.m.Gender, false);
	}

	local onInit = o.onInit;
	o.onInit = function ()
	{
		onInit();
		::Legends.Perks.grant(this, ::Legends.Perk.Rotation);
		::Legends.Perks.grant(this, ::Legends.Perk.Recover);
		::Legends.Perks.grant(this, ::Legends.Perk.InspiringPresence); // granted again after msu removal bs
		if (::Legends.isLegendaryDifficulty())
		{
			::Legends.Perks.grant(this, ::Legends.Perk.BattleForged);
			::Legends.Perks.grant(this, ::Legends.Perk.FortifiedMind);
			::Legends.Perks.grant(this, ::Legends.Perk.LegendPushForward);
			::Legends.Perks.grant(this, ::Legends.Perk.LegendHoldTheLine);
			::Legends.Traits.grant(this, ::Legends.Trait.Fearless);
		}
	}

	o.assignRandomEquipment = function () {
		local banner = 4;

		if (("State" in ::Tactical) && ::Tactical.State != null && !::Tactical.State.isScenarioMode())
		{
			banner = ::World.FactionManager.getFaction(this.getFaction()).getBanner();
		}
		else
		{
			banner = this.getFaction();
		}

		this.m.Surcoat = banner;
		this.getSprite("surcoat").setBrush("surcoat_" + (banner < 10 ? "0" + banner : banner));
		local weapon = this.new("scripts/items/tools/faction_banner");
		weapon.setVariant(banner);
		this.m.Items.equip(weapon);

		this.m.Items.equip(::Legends.Items.pickArmor([
			[1, ::Legends.Armor.Standard.mail_hauberk, 28],
			[1, ::Legends.Armor.Standard.mail_shirt],
			[2, ::Legends.Armor.Standard.basic_mail_shirt]
		]));

		if (::Math.rand(1, 100) <= 75)
		{
			local helmet;

			if (banner <= 4)
			{
				helmet = ::Legends.Items.pickHelmet([
					[1, ::Legends.Helmet.Standard.kettle_hat],
					[1, ::Legends.Helmet.Standard.padded_kettle_hat],
					[1, ::Legends.Helmet.Standard.kettle_hat_with_mail]
				]);
			}
			else if (banner <= 7)
			{
				helmet = ::Legends.Items.pickHelmet([
					[1, ::Legends.Helmet.Standard.flat_top_helmet],
					[1, ::Legends.Helmet.Standard.padded_flat_top_helmet],
					[1, ::Legends.Helmet.Standard.flat_top_with_mail]
				]);
			}
			else
			{
				helmet = ::Legends.Items.pickHelmet([
					[1, ::Legends.Helmet.Standard.nasal_helmet],
					[1, ::Legends.Helmet.Standard.padded_nasal_helmet],
					[1, ::Legends.Helmet.Standard.nasal_helmet_with_mail]
				]);
			}

			if (helmet != null)
			{
				if ("setPlainVariant" in helmet) { helmet.setPlainVariant(); }
				this.m.Items.equip(helmet);
			}
		}
	}
});
