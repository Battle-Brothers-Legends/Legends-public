::mods_hookExactClass("skills/perks/perk_mastery_sword", function (o) {
	o.onUpdate = function (_properties) {
		_properties.IsSpecializedInSwords = true;

		local items = this.getContainer().getActor().getItems();
		local mh = items.getItemAtSlot(::Const.ItemSlot.Mainhand);
		local oh = items.getItemAtSlot(::Const.ItemSlot.Offhand);
		if (mh != null && mh.isWeaponType(::Const.Items.WeaponType.Sword)) {
			_properties.BlockMelee += mh.isItemType(::Const.Items.ItemType.TwoHanded) ? 8 : 3;
		}
		if (oh != null && ::isKindOf(oh, "weapon") && oh.isWeaponType(::Const.Items.WeaponType.Sword)) {
			_properties.BlockMelee += 3;
		}
	};
});
