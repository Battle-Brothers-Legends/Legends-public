this.legend_named_goblin_staff <- this.inherit("scripts/items/weapons/named/named_weapon", {
	m = {
		PossibleEffects = ["scripts/skills/effects/legend_named_block_effect"],
		EffectBounds = [
			[8, 15]
		],
		EffectTooltip = {
			Text = @(_item)("[color=%positive%]+" + _item.m.EffectChanceOrBonus + "[/color] Block in melee" + ::Legends.Items.Named.getRangeOfSpecialEffect(_item, false)),
			Icon = "ui/icons/block.png"
		}
	},

	function create() {
		this.named_weapon.create();
		this.m.Variants = [1, 2];
		this.m.Variant = ::Legends.Array.rand(this.m.Variants);
		this.updateVariant();
		this.m.ID = "weapon.legend_named_goblin_staff";
		this.m.NameList = ::Const.Strings.StaffNames;
		this.m.Description = "A gnarly staff carved from old and hard wood, decorated with a menacing skull, feathers and small bones. The runes on the head are intricate and tell a story that only it's carver can read.";
		this.m.WeaponType = ::Const.Items.WeaponType.Staff | ::Const.Items.WeaponType.MagicStaff | ::Const.Items.WeaponType.Polearm;
		this.m.SlotType = ::Const.ItemSlot.Mainhand;
		this.m.BlockedSlotType = ::Const.ItemSlot.Offhand;
		this.m.ItemType = ::Const.Items.ItemType.Named | ::Const.Items.ItemType.Weapon | ::Const.Items.ItemType.MeleeWeapon | ::Const.Items.ItemType.TwoHanded | ::Const.Items.ItemType.Defensive;
		this.m.AddGenericSkill = true;
		this.m.ShowQuiver = false;
		this.m.ShowArmamentIcon = true;
		this.m.IsSellable = true;
		this.m.Value = 10000;
		this.m.ShieldDamage = 0;
		this.m.Condition = 72.0;
		this.m.ConditionMax = 72.0;
		this.m.StaminaModifier = -3;
		this.m.RangeMin = 1;
		this.m.RangeMax = 2;
		this.m.RangeIdeal = 2;
		this.m.RegularDamage = 50;
		this.m.RegularDamageMax = 60;
		this.m.ArmorDamageMult = 0.7;
		this.m.DirectDamageMult = 0.4;
		this.randomizeValues();
	}

	function createRandomName() {
		if (this.m.SuffixList.len() == 0 || ::Math.rand(1, 100) <= 70) {
			return ::Legends.Array.rand(this.m.PrefixList) + " " + ::Legends.Array.rand(this.m.NameList);
		} else {
			return ::Legends.Array.rand(this.m.NameList) + " " + ::Legends.Array.rand(this.m.SuffixList);
		}
	}

	function updateVariant() {
		this.m.IconLarge = "weapons/melee/named_goblin_staff_0" + this.m.Variant + ".png";
		this.m.Icon = "weapons/melee/named_goblin_staff_0" + this.m.Variant + "_70x70.png";
		this.m.ArmamentIcon = "icon_named_goblin_staff_0" + this.m.Variant;
	}

	function onEquip() {
		this.named_weapon.onEquip();
		::Legends.Actives.grant(this, ::Legends.Active.Bash, function (_skill) {
			_skill.m.Icon = "skills/staff_bash_gnarled.png";
			_skill.m.IconDisabled = "skills/staff_bash_gnarled_bw.png";
			_skill.m.IsStaffBash = true;
		}.bindenv(this));
		::Legends.Actives.grant(this, ::Legends.Active.KnockOut, function (_skill) {
			_skill.m.Icon = "skills/staff_knock_out_gnarled.png";
			_skill.m.IconDisabled = "skills/staff_knock_out_gnarled_bw.png";
			_skill.m.IsStaffKnockOut = true;
		}.bindenv(this));
		::Legends.Actives.grant(this, ::Legends.Active.Riposte);
	}
});
