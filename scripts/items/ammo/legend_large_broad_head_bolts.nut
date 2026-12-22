this.legend_large_broad_head_bolts <- this.inherit("scripts/items/ammo/ammo", {
	m = {},

	function create() {
		this.ammo.create();
		this.m.ID = "ammo.bolts";
		this.m.Name = "Large Quiver of Broad Head Bolts";
		this.m.Description = "A large quiver of bolts with broad tips, designed for tearing flesh, but easily stopped by armor. Is automatically refilled after each battle if you have enough global ammunition.";
		this.m.Icon = "ammo/quiver_04_light.png";
		this.m.IconEmpty = "ammo/quiver_04_empty.png";
		this.m.SlotType = ::Const.ItemSlot.Ammo;
		this.m.ItemType = ::Const.Items.ItemType.Ammo;
		this.m.AmmoType = ::Const.Items.AmmoType.Bolts;
		this.m.ShowOnCharacter = true;
		this.m.ShowQuiver = true;
		this.m.Sprite = "bust_quiver_01";
		this.m.Value = 2100;
		this.m.Ammo = 14;
		this.m.AmmoMax = 14;
		this.m.StaminaModifier = -2;
		this.m.IsDroppedAsLoot = true;
		this.m.AddGenericSkill = true;
	}

	function getTooltip() {
		local result = [
			{
				id = 1,
				type = "title",
				text = this.getName()
			},
			{
				id = 2,
				type = "description",
				text = this.getDescription()
			}
		];

		if (this.getIconLarge() != null) {
			result.push({
				id = 3,
				type = "image",
				image = this.getIconLarge(),
				isLarge = true
			});
		} else {
			result.push({
				id = 3,
				type = "image",
				image = this.getIcon()
			});
		}

		result.push({
			id = 66,
			type = "text",
			text = this.getValueString()
		});

		if (this.m.Ammo != 0) {
			result.push({
				id = 6,
				type = "text",
				icon = "ui/icons/ranged_skill.png",
				text = "Contains [color=%positive%]" + this.m.Ammo + "[/color] bolts"
			});
		} else {
			result.push({
				id = 6,
				type = "text",
				icon = "ui/tooltips/warning.png",
				text = "[color=%negative%]Is empty and useless[/color]"
			});
		}

		result.push({
			id = 7,
			type = "text",
			icon = "ui/icons/fatigue.png",
			text = "[color=%negative%]" + this.m.StaminaModifier + "[/color] fatigue"
		});

		result.extend([
			{
				id = 7,
				type = "text",
				icon = "ui/icons/damage_dealt.png",
				text = "[color=%positive%]+10%[/color] Damage"
			},
			{
				id = 8,
				type = "text",
				icon = "ui/icons/armor_damage.png",
				text = "[color=%positive%]+20%[/color] Damage against Armor"
			},
			{
				id = 9,
				type = "text",
				icon = "ui/icons/direct_damage.png",
				text = "[color=%negative%]-10%[/color] Damage ignoring Armor"
			}
		]);

		return result;
	}

	function onAnySkillUsed(_skill, _targetEntity, _properties) {
		local item = _skill.getItem();
		if (_skill.isAttack() && _skill.isRanged() && item != null && item.isItemType(::Const.Items.ItemType.Weapon) && item.isWeaponType(::Const.Items.WeaponType.Crossbow)) {
			_properties.DamageDirectAdd -= 0.1;
			_properties.RangedDamageMult += 0.1;
			_properties.DamageArmorMult += 0.2;
		}
	}
});
