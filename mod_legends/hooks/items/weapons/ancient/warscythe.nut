::mods_hookExactClass("items/weapons/ancient/warscythe", function(o) {
	local create = o.create;
	o.create = function ()
	{
		create();
		this.m.WeaponType = ::Const.Items.WeaponType.Cleaver | ::Const.Items.WeaponType.Polearm;
		this.m.ItemType = ::Const.Items.ItemType.Weapon | ::Const.Items.ItemType.MeleeWeapon | ::Const.Items.ItemType.TwoHanded;
		this.setCategories("Cleaver/Polearm, Two-Handed");
		this.m.ArmorDamageMult = 1.2;
		this.m.RegularDamage = 50;
		this.m.RegularDamageMax = 75;
	}

	o.addSkill <- function( _skill )
	{
		if (_skill.getID() == ::Legends.Actives.getID(::Legends.Active.Strike))
		{
			::Legends.Actives.grant(this, ::Legends.Active.Cleave, function (_skill)
			{
				_skill.m.IsScytheCleave = true;
			}.bindenv(this));
			return;
		}

		this.weapon.addSkill(_skill);
	}

	local onEquip = o.onEquip;
	o.onEquip = function ()
	{
		onEquip();
		::Legends.Actives.grant(this, ::Legends.Active.Decapitate, function (_skill) {
			_skill.m.IsScytheDecapitate = true;
		}.bindenv(this));
		::Legends.Actives.grant(this, ::Legends.Active.LegendExsanguinate, function (_skill) {
			_skill.m.IsScytheExsanguinate = true;
		}.bindenv(this));
	}
});
