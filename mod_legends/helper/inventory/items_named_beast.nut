if (!("Items" in ::Legends)) {
	::Legends.Items <- {};
}

// Named beast gear inherits from its regular item and only rolls the ranges listed in its m.Potential
// DO NOT add or remove Potential keys on an existing item, they decide what is saved. Found that one out the hard way
::Legends.Items.NamedBeast <- {
	LayerFields = ["StaminaModifier", "Vision", "DirectDamageModifier", "FatiguePenaltyMultiplier", "BraveryMult", "InitiativeModifier", "ThreatModifier", "ResolveModifier", "Reduction"],
	TrophyFields = [
		["XPGain", "ui/icons/xp_received.png", "[color=%positive%]", "%[/color] Experience Gain"],
		["Vision", "ui/icons/vision.png", "[color=%positive%]+", "[/color] Vision"],
		["NightMitigation", "ui/icons/special.png", "Mitigates [color=%positive%]", "%[/color] of night penalties."],
		["HeadHitChance", "ui/icons/chance_to_hit_head.png", "Gain [color=%positive%]+", "%[/color] chance to hit the head"],
		["HeadDamage", "ui/icons/damage_dealt.png", "Deal [color=%positive%]+", "%[/color] more damage when hitting the head with any weapon"],
		["Resolve", "ui/icons/bravery.png", "[color=%positive%]+", "[/color] Resolve"],
		["Threat", "ui/icons/bravery.png", "[color=%negative%]-", "[/color] Resolve of any opponent engaged in melee"]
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

	function getField(_item, _key) {
		try {
			return _item.m[_key];
		} catch (error) {
			return null;
		}
	}

	function getRange(_item, _field, _suffix = "") {
		local potential = this.getField(_item, "Potential");
		if (potential == null || !(_field in potential) || !::Legends.Mod.ModSettings.getSetting("ShowPotentialOnItems").getValue()) {
			return "";
		}

		local range = potential[_field];
		return ::Legends.Items.Named.wrapTooltip(range.min + _suffix + " to " + range.max + _suffix);
	}

	function getIconOverlay(_item, _large = false) {
		local ret = [_large ? "layers/named_inventory_glow.png" : "layers/named_icon_glow.png", _large ? _item.m.IconLarge : _item.m.Icon];
		if (_item.isRuned()) {
			ret.push(_large ? "layers/glow_runed_inventory.png" : "layers/glow_runed_icon.png");
		}
		return ret;
	}

	LayerRanges = [
		["ThreatModifier", "Resolve of any opponent engaged in melee", "-", ""],
		["InitiativeModifier", "Initiative", "+", ""],
		["ResolveModifier", "%resolveMod% Resolve", "+", ""],
		["FatiguePenaltyMultiplier", "Fatigue Weight Penalty of", "-", "%"]
	],

	function getLayerTooltip(_item, _result) {
		::Legends.Items.Named.ShowArmorPotential(_item, _result);
		if (!::Legends.Mod.ModSettings.getSetting("ShowPotentialOnItems").getValue()) {
			return _result;
		}

		foreach (range in this.LayerRanges) {
			if (!(range[0] in _item.m.Potential)) {
				continue;
			}

			local p = _item.m.Potential[range[0]];
			foreach (tooltip in _result) {
				if ("text" in tooltip && typeof tooltip.text == "string" && tooltip.text.find(range[1]) != null) {
					tooltip.text += ::Legends.Items.Named.wrapTooltip(range[2] + p.min + range[3] + " to " + range[2] + p.max + range[3]);
					break;
				}
			}
		}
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
		foreach (field in this.TrophyFields) {
			if (field[0] in _item.m.Potential) {
				_item.m[field[0]] = this.rand(_item.m.Potential[field[0]]);
			}
		}
	}

	// the whole tooltip of a trophy, regular or named
	function getTrophyTooltip(_item) {
		local result = [
			{
				id = 1,
				type = "title",
				text = _item.getName()
			},
			{
				id = 2,
				type = "description",
				text = _item.getDescription()
			},
			{
				id = 66,
				type = "text",
				text = _item.getValueString()
			},
			{
				id = 3,
				type = "image",
				image = _item.getIconLarge() != null ? _item.getIconLarge() : _item.getIcon(),
				isLarge = _item.getIconLarge() != null
			}
		];

		foreach (i, field in this.TrophyFields) {
			local value = this.getField(_item, field[0]);
			if (value == null || value == 0) {
				continue;
			}

			result.push({
				id = 10 + i,
				type = "text",
				icon = field[1],
				text = field[2] + value + field[3] + this.getRange(_item, field[0], field[3].find("%") == 0 ? "%" : "")
			});
		}
		return result;
	}

	function onUpdateTrophyProperties(_item, _properties) {
		local get = @(_key) ::Legends.Items.NamedBeast.getField(_item, _key);
		if (get("XPGain") != null) _properties.XPGainMult *= 1.0 + get("XPGain") * 0.01;
		if (get("Vision") != null) _properties.Vision += get("Vision");
		if (get("HeadHitChance") != null) _properties.HitChance[::Const.BodyPart.Head] += get("HeadHitChance");
		if (get("HeadDamage") != null) _properties.DamageAgainstMult[::Const.BodyPart.Head] += get("HeadDamage") * 0.01;
		if (get("Resolve") != null) _properties.Bravery += get("Resolve");
		if (get("Threat") != null) _properties.Threat += get("Threat");
	}

	function onSerializeTrophy(_item, _out) {
		_out.writeString(_item.m.Name);
		foreach (field in this.TrophyFields) {
			if (field[0] in _item.m.Potential) {
				_out.writeI16(_item.m[field[0]]);
			}
		}
	}

	function onDeserializeTrophy(_item, _in) {
		_item.m.Name = _in.readString();
		foreach (field in this.TrophyFields) {
			if (field[0] in _item.m.Potential) {
				_item.m[field[0]] = _in.readI16();
			}
		}
	}
};
