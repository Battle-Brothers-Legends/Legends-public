this.perk_legend_deflection <- this.inherit("scripts/skills/legend_specialist_abstract", {
	m = {},

	function create() {
		::Legends.Perks.onCreate(this, ::Legends.Perk.LegendDeflection);
		this.m.IconMini = "perk_spec_staff_mini";
		this.m.Type = ::Const.SkillType.Perk;
		this.m.Order = ::Const.SkillOrder.Perk;
		this.m.IsActive = false;
		this.m.IsStacking = false;
		this.m.IsHidden = false;
	}

	function onUpdate(_properties) {
		local item = this.getContainer().getActor().getItems().getItemAtSlot(::Const.ItemSlot.Mainhand);
		local bonus = 16;
		if (item == null) {
			return;
		}
		if (item.isWeaponType(::Const.Items.WeaponType.Staff) && item.isWeaponType(::Const.Items.WeaponType.Sling)) {
			bonus = 8;
		} else if (item.isWeaponType(::Const.Items.WeaponType.Musical)) {
			bonus = 8;
		}
		if (item.isWeaponType(::Const.Items.WeaponType.Staff) || item.isWeaponType(::Const.Items.WeaponType.MagicStaff) || item.isWeaponType(::Const.Items.WeaponType.Musical)) {
			_properties.MeleeDefense += bonus;
			_properties.RangedDefense += bonus;
			_properties.MeleeSkill += bonus;
		}
	}

	function onBeingAttacked (_attacker, _skill, _properties) {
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
		if (mh != null && mh.isItemType(::Const.Items.ItemType.MeleeWeapon) ) {
			_properties.Block += mh.isItemType(::Const.Items.ItemType.TwoHanded) ? 10 : 3;
		}
		else if (oh != null && oh.isItemType(::Const.Items.ItemType.MeleeWeapon)) {
			_properties.Block += 3;
		}
	}
});
