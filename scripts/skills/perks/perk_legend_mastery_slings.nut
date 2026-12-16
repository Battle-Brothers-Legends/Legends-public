this.perk_legend_mastery_slings <- this.inherit("scripts/skills/skill", {
	m = {},
	function create()
	{
		::Legends.Perks.onCreate(this, ::Legends.Perk.LegendMasterySlings);
	}

	function onUpdate( _properties )
	{
		_properties.IsSpecializedInSlings = true;
		_properties.Vision += 1;
	}

	function onWaitTurn()
	{
		local actor = this.getContainer().getActor();
		local item = actor.getItems().getItemAtSlot(::Const.ItemSlot.Mainhand);
		if (item != null && item.isWeaponType(::Const.Items.WeaponType.Sling) && item.isItemType(::Const.Items.ItemType.OneHanded))
			::Legends.Effects.grant(actor, ::Legends.Effect.LegendPrepareBullet);
	}

});
