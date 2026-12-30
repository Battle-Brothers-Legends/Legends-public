this.legend_named_staff_vala <- this.inherit("scripts/items/weapons/named/named_weapon", {
	m = {
		Bonus = 15
	},
	function create()
	{
		this.named_weapon.create();
		this.m.ID = "weapon.legend_named_staff_vala";
		this.m.Name = "Threads of Fate";
		this.m.Description = "A gnarled staff no more, the twisted roots reformed into a beautiful pattern that only the Vala can create.";
		this.m.IconLarge = "weapons/melee/legend_staff_05_named.png";
		this.m.Icon = "weapons/melee/legend_staff_05_named_70x70.png";
		this.m.WeaponType = ::Const.Items.WeaponType.Staff | ::Const.Items.WeaponType.MagicStaff | ::Const.Items.WeaponType.Polearm;
		this.m.SlotType = ::Const.ItemSlot.Mainhand;
		this.m.BlockedSlotType = ::Const.ItemSlot.Offhand;
		this.m.ItemType = ::Const.Items.ItemType.Named | ::Const.Items.ItemType.Weapon | ::Const.Items.ItemType.MeleeWeapon | ::Const.Items.ItemType.TwoHanded | ::Const.Items.ItemType.Defensive;
		this.m.AddGenericSkill = true;
		this.m.ShowQuiver = false;
		this.m.ShowArmamentIcon = true;
		this.m.IsSellable = false;
		this.m.ArmamentIcon = "icon_legend_staff_05";
		this.m.Value = 10000;
		this.m.ShieldDamage = 0;
		this.m.Condition = 120.0;
		this.m.ConditionMax = 120.0;
		this.m.StaminaModifier = -4;
		this.m.RangeMin = 1;
		this.m.RangeMax = 2;
		this.m.RangeIdeal = 2;
		this.m.RegularDamage = 50;
		this.m.RegularDamageMax = 60;
		this.m.ArmorDamageMult = 0.7;
		this.m.DirectDamageMult = 0.4;
		this.m.DirectDamageAdd = 0.1;
		this.m.Flags.add("vala_staff");
	}

	function getTooltip() {
		local result = this.named_weapon.getTooltip();
		result.push({
			id = 8,
			type = "text",
			icon = "ui/icons/block.png",
			text = "[color=%positive%]+15[/color] Block in melee"
		});
		return result;
	}

	function onEquip()
	{
		this.named_weapon.onEquip();
		::Legends.Actives.grant(this, ::Legends.Active.Bash, function (_skill) {
			_skill.m.Icon = "skills/staff_bash_vala.png";
			_skill.m.IconDisabled = "skills/staff_bash_vala_bw.png";
			_skill.m.IsStaffBash = true;
		}.bindenv(this));
		::Legends.Actives.grant(this, ::Legends.Active.KnockOut, function (_skill) {
			_skill.m.Icon = "skills/staff_knock_out_vala.png";
			_skill.m.IconDisabled = "skills/staff_knock_out_vala_bw.png";
			_skill.m.IsStaffKnockOut = true;
		}.bindenv(this));
		::Legends.Actives.grant(this, ::Legends.Active.Riposte);
		::Legends.Effects.grant(this, ::Legends.Effect.LegendNamedBlock, function (_skill) {
			_skill.m.Bonus = this.m.Bonus;
		}.bindenv(this));
	}
});
