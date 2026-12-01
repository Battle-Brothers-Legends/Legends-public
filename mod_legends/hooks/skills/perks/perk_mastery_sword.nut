::mods_hookExactClass("skills/perks/perk_mastery_sword", function (o) {
	o.onBeingAttacked <- function (_attacker, _skill, _properties) {
		if (_skill == null) {
			return;
		}

		if (_skill.isRanged()) {
			return;
		}
		local actor = this.getContainer().getActor();
		local items = actor.getItems();
		local mh = items.getItemAtSlot(::Const.ItemSlot.Mainhand);
		local oh = items.getItemAtSlot(::Const.ItemSlot.Offhand);
		if (mh != null && mh.isWeaponType(::Const.Items.WeaponType.Sword)) {
			_properties.Block += mh.isItemType(::Const.Items.ItemType.TwoHanded) ? 15 : 5;
		}
		if (oh != null && ::isKindOf(oh, "weapon") && oh.isWeaponType(::Const.Items.WeaponType.Sword)) {
			_properties.Block += 5;
		}
	}
});
