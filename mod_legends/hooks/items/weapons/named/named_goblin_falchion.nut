::mods_hookExactClass("items/weapons/named/named_goblin_falchion", function(o) {
	o.m.PossibleEffects <- ["scripts/skills/effects/legend_named_block_effect"];
	o.m.EffectBounds <- [ [4, 8] ];
	o.m.EffectTooltip <- {
		Text = @(_item)"[color=%positive%]+" + _item.m.EffectChanceOrBonus + "[/color] Block in melee" + ::Legends.Items.Named.getRangeOfSpecialEffect(_item, false),
		Icon = "ui/icons/block.png"
	};
	
	o.addSkill <- function( _skill )
	{
		if (_skill.getID() == ::Legends.Actives.getID(::Legends.Active.Slash)) {
			::Legends.Actives.grant(this, ::Legends.Active.LegendBreach, function (_skill) {
				_skill.m.Icon = "skills/active_78.png";
				_skill.m.IconDisabled = "skills/active_78_sw.png";
				_skill.m.Overlay = "active_78";
			}.bindenv(this));
			return;
		}

		this.weapon.addSkill(_skill);
	}

	local onEquip = o.onEquip;
	o.onEquip = function () {
		onEquip();
		::Legends.Actives.grant(this, ::Legends.Active.Gash);
	}

	local create = o.create;
	o.create = function() {
		create();
		this.m.WeaponType = ::Const.Items.WeaponType.Sword;
	}

});
