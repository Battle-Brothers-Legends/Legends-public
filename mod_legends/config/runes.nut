::Legends.Rune <- {}

::Legends.Runes <- {
	Target = {
		Shield = ::Const.Items.ItemType.Shield,
		Weapon = ::Const.Items.ItemType.Weapon,
		Helmet = ::Const.Items.ItemType.Helmet,
		Armor = ::Const.Items.ItemType.Armor
	}
	Defs = {},
	add = function (_def) {
		local id = ::Legends.Rune.len() + 1;
		::Legends.Runes.Defs[id] <- _def;
		return id;
	}
	get = function (_const) {
		if (_const in ::Legends.Runes.Defs) {
			return ::Legends.Runes.Defs[_const];
		}
		return null;
	}
};

::Legends.Runes.getMinBonus <- function (_minValue, _maxValue) {
	return (_maxValue - _minValue) * ::World.Assets.m.ProfessionEffect.LegendAncientKnowledge + _minValue;
}

::Legends.Runes.getMaxBonus <- function (_value, _upgraded) {
	return _upgraded ? ::Math.round(_value * 1.5) : _value;
}

::Legends.Runes.getTooltip <- function (_item, _def, _isShort = false) {
	local ret = [];
	foreach (i, value in _def.EffectValues) {
		if (i == 0) {
			ret.extend([
				["bonus" + (i + 1), _item.getRuneBonus1()]
			]);
		} else if (i == 1) {
			ret.extend([
				["bonus" + (i + 1), _item.getRuneBonus2()]
			]);
		}
	}
	return _isShort ? ::Legends.tooltip(_def.ShortTooltip, ret) : ::Legends.tooltip(_def.Tooltip, ret);
}

::Legends.Runes.getRuneTooltip <- function (_def, _upgraded) {
	local ret = [];
	foreach (i, value in _def.EffectValues) {
		local maxValue = this.getMaxBonus(value[1], _upgraded);
		local minValue = ::Math.floor(this.getMinBonus(value[0], maxValue));

		ret.extend([
			["min" + (i + 1), minValue],
			["max" + (i + 1), maxValue]
		]);
	}
	return ::Legends.tooltip(_def.RuneTooltip, ret);
}

::Legends.Runes.setRuneBonuses <- function (_item, _def, _upgraded, _crafted) {
	foreach (i, value in _def.EffectValues) {
		local maxValue = this.getMaxBonus(value[1], _upgraded);
		local minValue = this.getMinBonus(value[0], maxValue);
		local result = ::Math.rand(_crafted ? ::Legends.S.randomizeFractionToInt(minValue) : value[0], maxValue);

		if (i == 0) {
			_item.setRuneBonus1(result);
		} else if (i == 1) {
			_item.setRuneBonus2(result);
		}
	}
}

::Legends.Runes.applyCompareHints <- function (_tooltipList, _selectedItem, _equippedItem) {
	if (_selectedItem == null && _equippedItem == null) {
		return;
	}
	local selectedDef = _selectedItem == null ? null : ::Legends.Runes.get(_selectedItem.getRuneVariant());
	local equippedDef = _equippedItem == null ? null : ::Legends.Runes.get(_equippedItem.getRuneVariant());
	local isTwoRunes = selectedDef != null && equippedDef != null;
	local isSameRuneType = isTwoRunes && selectedDef.Name == equippedDef.Name;

	local selectedBonus1 = _selectedItem == null ? 0 : _selectedItem.getRuneBonus1();
	local selectedBonus2 = _selectedItem == null ? 0 : _selectedItem.getRuneBonus2();
	local equippedBonus1 = _equippedItem == null ? 0 : _equippedItem.getRuneBonus1();
	local equippedBonus2 = _equippedItem == null ? 0 : _equippedItem.getRuneBonus2();

	local runeIcon = "ui/icons/special.png";
	local prefix = "ui/items/";
	if (selectedDef != null) {
		runeIcon = prefix + selectedDef.Icon;
	} else if (equippedDef != null) {
		runeIcon = prefix + equippedDef.Icon;
	}

	if (isTwoRunes && !isSameRuneType) {
		// There are 2 runes and they have different bonus types, so we gain the stats of selected and lose the stats of equipped
		
		// Gain selected bonus
		if (selectedBonus1 != 0) {
			_tooltipList.push({
				id = 20,
				type = "hint",
				icon = runeIcon,
				text = selectedDef.CompareTooltip[0],
				param = [
					["bonus1Diff", ::Legends.Text.addSignAndColorize(selectedBonus1)],
					["new", selectedBonus1],
					["old", 0]
				]
			});
		}
		if (selectedBonus2 != 0) {
			_tooltipList.push({
				id = 20,
				type = "hint",
				icon = runeIcon,
				text = selectedDef.CompareTooltip[1],
				param = [
					["bonus2Diff", ::Legends.Text.addSignAndColorize(selectedBonus2)],
					["new", selectedBonus2],
					["old", 0]
				]
			});
		}

		// Lose equipped bonus
		if (equippedBonus1 != 0) {
			_tooltipList.push({
				id = 20,
				type = "hint",
				icon = runeIcon,
				text = equippedDef.CompareTooltip[0],
				param = [
					["bonus1Diff", ::Legends.Text.addSignAndColorize(0 - equippedBonus1)],
					["new", 0],
					["old", equippedBonus1]
				]
			});
		}
		if (equippedBonus2 != 0) {
			_tooltipList.push({
				id = 20,
				type = "hint",
				icon = runeIcon,
				text = equippedDef.CompareTooltip[1],
				param = [
					["bonus2Diff", ::Legends.Text.addSignAndColorize(0 - equippedBonus2)],
					["new", 0],
					["old", equippedBonus2]
				]
			});
		}
	} else {
		// There are 2 runes and they have the same bonus type, so we compare the diff between selected and equipped
		// OR 1 of the runes is null, so we compare the diff by letting the bonus values of the null rune be 0
		local bonusDiff1 = selectedBonus1 - equippedBonus1;
		local bonusDiff2 = selectedBonus2 - equippedBonus2;

		if (bonusDiff1 == 0 && bonusDiff2 == 0) {
			_tooltipList.push({
				id = 20,
				type = "hint",
				icon = "ui/tooltips/money_sw.png",
				text = "No rune effect difference"
			});

			return;
		}

		if (bonusDiff1 != 0) {
			_tooltipList.push({
				id = 20,
				type = "hint",
				icon = runeIcon,
				text = selectedDef != null ? selectedDef.CompareTooltip[0] : equippedDef.CompareTooltip[0],
				param = [
					["bonus1Diff", ::Legends.Text.addSignAndColorize(bonusDiff1)],
					["new", selectedBonus1],
					["old", equippedBonus2]
				]
			});
		}
		
		if (bonusDiff2 != 0) {
			_tooltipList.push({
				id = 20,
				type = "hint",
				icon = runeIcon,
				text = selectedDef != null ? selectedDef.CompareTooltip[1] : equippedDef.CompareTooltip[1],
				param = [
					["bonus2Diff", ::Legends.Text.addSignAndColorize(bonusDiff2)],
					["new", selectedBonus2],
					["old", equippedBonus2]
				]
			});
		}
	}
}

::Legends.Runes.applySetCompareHints <- function (_tooltipList, _selectedSet, _equippedSet) {
	// Meant for armor and helmet sets only
	local selectedRune = _selectedSet.getRune();
	local equippedRune = _equippedSet.getRune();

	::Legends.Runes.applyCompareHints(_tooltipList, selectedRune, equippedRune);
}
