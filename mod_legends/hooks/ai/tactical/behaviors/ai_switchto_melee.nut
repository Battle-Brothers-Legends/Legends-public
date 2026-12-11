::mods_hookExactClass("ai/tactical/behaviors/ai_switchto_melee", function (o) {
	local onEvaluate = o.onEvaluate;
	o.onEvaluate = function (_entity) {
		// a throwing spear sits in the offhand and leaves the main hand empty, which reads as unarmed and would switch straight back before the spear is thrown
		if (this.getAgent().getIntentions().IsChangingWeapons && _entity.getItems().getItemAtSlot(::Const.ItemSlot.Mainhand) == null) {
			local offhand = _entity.getItems().getItemAtSlot(::Const.ItemSlot.Offhand);

			if (offhand != null && offhand.getID() == "weapon.throwing_spear" && offhand.getAmmo() > 0) {
				this.m.WeaponToEquip = null;
				return ::Const.AI.Behavior.Score.Zero;
			}
		}

		return onEvaluate(_entity);
	}
});
