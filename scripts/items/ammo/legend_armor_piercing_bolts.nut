this.legend_armor_piercing_bolts <- this.inherit("scripts/items/ammo/ammo", {
	m = {},

	function create() {
		this.ammo.create();
		this.m.ID = "ammo.bolts";
		this.m.Name = "Armor Piercing Bolts";
		this.m.Description = "A large quiver of bolts with thin piercing tips, designed for piercing armor, but doing less damage to flesh. Is automatically refilled after each battle if you have enough global ammunition.";
		this.m.Icon = "ammo/quiver_02_dark.png";
		this.m.IconEmpty = "ammo/quiver_02_empty.png";
		this.m.SlotType = ::Const.ItemSlot.Ammo;
		this.m.ItemType = ::Const.Items.ItemType.Ammo;
		this.m.AmmoType = ::Const.Items.AmmoType.Bolts;
		this.m.ShowOnCharacter = true;
		this.m.ShowQuiver = true;
		this.m.Sprite = "bust_quiver_01";
		this.m.Value = 650;
		this.m.Ammo = 10;
		this.m.AmmoMax = 10;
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
				text = "Contains [color=%positive%]%_ammo%[/color] bolts",
				param = [
					["_ammo", this.m.Ammo]
				]
			});
		} else {
			result.push({
				id = 6,
				type = "text",
				icon = "ui/tooltips/warning.png",
				text = "[color=%negative%]Is empty and useless[/color]"
			});
		}

		result.extend([
			{
				id = 7,
				type = "text",
				icon = "ui/icons/direct_damage.png",
				text = "[color=%positive%]+20%[/color] Damage ignoring Armor"
			},
			{
				id = 8,
				type = "text",
				icon = "ui/icons/damage_dealt.png",
				text = "[color=%negative%]-25%[/color] Damage"
			}
		]);

		return result;
	}

	function onAnySkillUsed(_skill, _targetEntity, _properties) {
		local item = _skill.getItem();
		if (_skill.isAttack() && _skill.isRanged() && item != null && item.isItemType(::Const.Items.ItemType.Weapon) && item.isWeaponType(::Const.Items.WeaponType.Crossbow)) {
			_properties.DamageDirectAdd += 0.2;
			_properties.RangedDamageMult -= 0.25;
		}
	}
});
