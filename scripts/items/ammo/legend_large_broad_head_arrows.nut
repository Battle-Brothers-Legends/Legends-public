this.legend_large_broad_head_arrows <- this.inherit("scripts/items/ammo/ammo", {
	m = {
		BleedDamage = 5,
		BleedSounds = ::Legends.S.setSounds("sounds/combat/cleave_hit_hitpoints", 3)
	},

	function create() {
		this.ammo.create();
		this.m.ID = "ammo.arrows";
		this.m.Name = "Large Quiver of Broad Head Arrows";
		this.m.Description = "A large quiver of arrows with broad tips, designed for tearing flesh. Is automatically refilled after each battle if you have enough global ammunition.";
		this.m.Icon = "ammo/quiver_03_light.png";
		this.m.IconEmpty = "ammo/quiver_03_empty.png";
		this.m.SlotType = ::Const.ItemSlot.Ammo;
		this.m.ItemType = ::Const.Items.ItemType.Ammo;
		this.m.AmmoType = ::Const.Items.AmmoType.Arrows;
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
				text = "Contains [color=%positive%]" + this.m.Ammo + "[/color] arrows"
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

		result.push({
			id = 8,
			type = "text",
			icon = "ui/icons/special.png",
			text = "Inflicts additional stacking [color=%positive%]" + this.m.BleedDamage + "[/color] bleeding damage per turn, for 2 turns"
		});

		return result;
	}

	function onDamageDealt(_target, _skill, _hitInfo) {
		local item = _skill.getItem();
		if (_skill.isAttack() && item != null && item.isItemType(::Const.Items.ItemType.Weapon) && item.isWeaponType(::Const.Items.WeaponType.Bow)) {
			if (::Legends.S.isEntityNullOrDead(_target)) {
				if (_target.getFlags().has("tail") || !_target.getCurrentProperties().IsImmuneToBleeding) {
					::Sound.play(::Legends.Array.rand(this.m.BleedSounds), ::Const.Sound.Volume.Skill, this.getContainer().getActor().getPos());
				}
			} else if (!_target.getCurrentProperties().IsImmuneToBleeding && _hitInfo.DamageInflictedHitpoints >= ::Const.Combat.MinDamageToApplyBleeding) {
				::Legends.Effects.grant(_target, ::Legends.Effect.Bleeding, function (_effect) {
					_effect.setActor(this.getContainer().getActor());
					_effect.setDamage(this.m.BleedDamage);
				}.bindenv(this));
				::Sound.play(::Legends.Array.rand(this.m.BleedSounds), ::Const.Sound.Volume.Skill, this.getContainer().getActor().getPos());
			}
		}
	}
});
