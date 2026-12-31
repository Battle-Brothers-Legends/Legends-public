if (!("Items" in ::Legends)) {
	::Legends.Items <- {};
}

// Named beast gear inherits from its regular item and only rolls the ranges listed in its m.Potential
// DO NOT add or remove Potential keys on an existing item, they decide what is saved. Found that one out the hard way
::Legends.Items.NamedBeast <- {
	LayerFields = ["StaminaModifier", "Vision", "DirectDamageModifier", "FatiguePenaltyMultiplier", "BraveryMult", "InitiativeModifier", "ThreatModifier", "ResolveModifier", "Reduction"],
	TrophyFields = [
		["Bravery", "Resolve", "ui/icons/bravery.png"],
		["Initiative", "Initiative", "ui/icons/initiative.png"],
		["Threat", "Threat", "ui/icons/kills.png"],
		["MeleeDefense", "Melee Defense", "ui/icons/melee_defense.png"],
		["RangedDefense", "Ranged Defense", "ui/icons/ranged_defense.png"]
	],

	function rand(_range) {
		return ::Math.rand(::Math.min(_range.min, _range.max), ::Math.max(_range.min, _range.max));
	}

	function setName(_item, _prefix) {
		_item.m.Name = _prefix + _item.m.BaseName;
	}

	function onCreate(_item, _id, _value) {
		_item.m.ID = _id;
		_item.m.Value = _value;
		_item.m.ItemType = _item.m.ItemType | ::Const.Items.ItemType.Named;
		_item.m.BaseName = _item.m.Name;
		this.rollLayer(_item);
	}

	function rollLayer(_item) {
		local p = _item.m.Potential;
		_item.m.Condition = this.rand(p.Condition) * 1.0;
		_item.m.ConditionMax = _item.m.Condition;

		foreach (field in this.LayerFields) {
			if (!(field in p)) {
				continue;
			}

			local value = this.rand(p[field]);
			switch (field) {
				case "StaminaModifier":
				case "Vision":
					_item.m[field] = -value;
					break;
				case "DirectDamageModifier":
				case "FatiguePenaltyMultiplier":
					_item.m[field] = -value * 1.0;
					break;
				case "BraveryMult":
					_item.m[field] = value * 0.01;
					break;
				default:
					_item.m[field] = value;
			}
		}
	}

	function getRange(_item, _field, _suffix = "") {
		if (!("Potential" in _item.m) || !(_field in _item.m.Potential) || !::Legends.Mod.ModSettings.getSetting("ShowPotentialOnItems").getValue()) {
			return "";
		}

		local range = _item.m.Potential[_field];
		return ::Legends.Items.Named.wrapTooltip(range.min + _suffix + " to " + range.max + _suffix);
	}

	function getLayerTooltip(_item, _result) {
		::Legends.Items.Named.ShowArmorPotential(_item, _result);
		return _result;
	}

	function onSerializeLayer(_item, _out) {
		_out.writeString(_item.m.Name);
		_out.writeF32(_item.m.ConditionMax);
		foreach (field in this.LayerFields) {
			if (field in _item.m.Potential) {
				_out.writeF32(_item.m[field]);
			}
		}
	}

	function onDeserializeLayer(_item, _in) {
		_item.m.Name = _in.readString();
		_item.m.ConditionMax = _in.readF32();
		foreach (field in this.LayerFields) {
			if (!(field in _item.m.Potential)) {
				continue;
			}

			local value = _in.readF32();
			_item.m[field] = typeof _item.m[field] == "integer" ? ::Math.round(value) : value;
		}
	}

	function onCreateTrophy(_item, _id, _value) {
		_item.m.ID = _id;
		_item.m.Value = _value;
		_item.m.ItemType = _item.m.ItemType | ::Const.Items.ItemType.Named;
		_item.m.BaseName = _item.m.Name;
		_item.m.Bonus = {};
		foreach (field in this.TrophyFields) {
			if (field[0] in _item.m.Potential) {
				_item.m.Bonus[field[0]] <- this.rand(_item.m.Potential[field[0]]);
			}
		}
	}

	function getTrophyTooltip(_item, _result) {
		local showPotential = ::Legends.Mod.ModSettings.getSetting("ShowPotentialOnItems").getValue();
		foreach (field in this.TrophyFields) {
			if (!(field[0] in _item.m.Bonus)) {
				continue;
			}

			local range = _item.m.Potential[field[0]];
			_result.push({
				id = 20,
				type = "text",
				icon = field[2],
				text = "[color=%positive%]+" + _item.m.Bonus[field[0]] + "[/color] " + field[1] + (showPotential ? ::Legends.Items.Named.wrapTooltip(range.min + " to " + range.max) : "")
			});
		}
		return _result;
	}

	function onUpdateTrophyProperties(_item, _properties) {
		foreach (property, bonus in _item.m.Bonus) {
			_properties[property] += bonus;
		}
	}

	function onSerializeTrophy(_item, _out) {
		_out.writeString(_item.m.Name);
		foreach (field in this.TrophyFields) {
			if (field[0] in _item.m.Potential) {
				_out.writeI16(_item.m.Bonus[field[0]]);
			}
		}
	}

	function onDeserializeTrophy(_item, _in) {
		_item.m.Name = _in.readString();
		foreach (field in this.TrophyFields) {
			if (field[0] in _item.m.Potential) {
				_item.m.Bonus[field[0]] <- _in.readI16();
			}
		}
	}
};
