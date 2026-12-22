this.perk_legend_point_blank <- this.inherit("scripts/skills/skill", {
	m = {},

	function create() {
		::Legends.Perks.onCreate(this, ::Legends.Perk.LegendPointBlank);
		this.m.Description = "Don't fire until you see the whites of their eyes!";
		this.m.Type = ::Const.SkillType.Perk | ::Const.SkillType.StatusEffect;
	}

	function getTooltip() {
		local tooltip = this.skill.getTooltip();
		local bonus = this.getBonus(this.getContainer().getActor().getCurrentProperties());
		tooltip.extend([
			{
				id = 6,
				type = "text",
				icon = "ui/icons/special.png",
				text = "Allows you to use throwing weapons in melee"
			},
			{
				id = 6,
				type = "text",
				icon = "ui/icons/damage_dealt.png",
				text = "Ranged weapon Damage dealt increased by [color=%positive%]" + bonus + "%[/color] at a range of 4 tiles or less"
			}
		]);
		return tooltip;
	}

	function getBonus(_properties, _item = null) {
		local isWeaponThrowingType = false;
		if (_item != null) {
			isWeaponThrowingType = _item.isItemType(::Const.Items.ItemType.Weapon) && _item.isWeaponType(::Const.Items.WeaponType.Throwing);
		} else {
			local items = this.getContainer().getActor().getItems();
			foreach (slot in [::Const.ItemSlot.Mainhand, ::Const.ItemSlot.Offhand]) {
				local item = items.getItemAtSlot(slot);
				if (item != null && item.isItemType(::Const.Items.ItemType.Weapon) && item.isWeaponType(::Const.Items.WeaponType.Throwing)) {
					isWeaponThrowingType = true;
				}
			}
		}
		return (isWeaponThrowingType ? (::Math.floor(0.3 * _properties.getMeleeSkill()) + ::Math.floor(0.5 * _properties.getRangedDefense())) : ::Math.floor(0.3 * _properties.getRangedDefense()));
	}

	function onAnySkillUsed(_skill, _targetEntity, _properties) {
		local actor = this.getContainer().getActor();
		if (::Legends.S.isEntityNullOrDead(_targetEntity, actor) || !_skill.isRanged() || !_skill.m.IsWeaponSkill || !actor.isPlacedOnMap() || !_targetEntity.isPlacedOnMap() || actor.getTile().getDistanceTo(_targetEntity.getTile()) > 4) {
			return;
		}

		_properties.DamageTotalMult *= 1.0 + this.getBonus(_properties, _skill.getItem()) * 0.01;
	}
});
