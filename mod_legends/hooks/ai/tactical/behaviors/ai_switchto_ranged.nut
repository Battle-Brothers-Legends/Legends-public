::mods_hookExactClass("ai/tactical/behaviors/ai_switchto_ranged", function (o) {
	o.onExecute = function (_entity) {
		if (::Const.AI.VerboseMode) {
			this.logInfo("* " + _entity.getName() + ": Switching to ranged weapon \'" + this.m.WeaponToEquip.getName() + "\'!");
		}

		local oldWeapon = _entity.getItems().getItemAtSlot(::Const.ItemSlot.Mainhand);
		local offhand = _entity.getItems().getItemAtSlot(::Const.ItemSlot.Offhand);
		local itemsToSwap = [];
		local isThrowingSpear = this.m.WeaponToEquip.getID() == "weapon.throwing_spear";

		if (isThrowingSpear) {
			if (offhand != null) {
				itemsToSwap.push(offhand);
				_entity.getItems().unequip(offhand);
			}
		} else if (oldWeapon != null) {
			itemsToSwap.push(oldWeapon);
			_entity.getItems().unequip(oldWeapon);
		}

		itemsToSwap.push(this.m.WeaponToEquip);
		_entity.getItems().removeFromBag(this.m.WeaponToEquip);

		if (this.m.WeaponToEquip.getBlockedSlotType() != null && offhand != null) {
			local slotsRequired = 1;
			itemsToSwap.push(offhand);

			if (oldWeapon != null) {
				slotsRequired = ++slotsRequired;
			}

			if (_entity.getItems().getNumberOfEmptySlots(::Const.ItemSlot.Bag) >= slotsRequired) {
				_entity.getItems().unequip(offhand);
				_entity.getItems().addToBag(offhand);
			} else {
				offhand.drop(_entity.getTile());
			}
		}

		_entity.getItems().equip(this.m.WeaponToEquip);

		if (isThrowingSpear) {
			if (offhand != null) {
				_entity.getItems().addToBag(offhand);
			}
		} else if (oldWeapon != null) {
			_entity.getItems().addToBag(oldWeapon);
		}

		_entity.getItems().payForAction(itemsToSwap);
		this.m.WeaponToEquip = null;
		this.getAgent().getIntentions().IsChangingWeapons = true;
		return true;
	}
});
