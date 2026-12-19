::mods_hookExactClass("items/weapons/named/named_sword", function(o) {

	o.m.PossibleEffects <- ["scripts/skills/effects/legend_named_block_effect"];
	o.m.EffectBounds <- [ [4, 8] ];
	o.m.EffectTooltip <- {
		Text = @(_item)"[color=%positive%]+" + _item.m.EffectChanceOrBonus + "[/color] Block in melee" + ::Legends.Items.Named.getRangeOfSpecialEffect(_item, false),
		Icon = "ui/icons/block.png"
	};

	local create = o.create;
	o.create = function ()
	{
		create();
		this.m.WeaponType = ::Const.Items.WeaponType.Sword;
		this.m.Variants = [1, 2, 3, 4, 5, 6, 7, 8];
		this.m.Variant = this.m.Variants[::Math.rand(0, this.m.Variants.len() - 1)];
		this.updateVariant();
	}

	// o.getTooltip <- function ()
	// {
	// 	local result = this.named_weapon.getTooltip();
	// 	if (this.m.PossibleEffectIdx == 0)
	// 	{
	// 		result.push({
	// 			id = 12,
	// 			type = "text",
	// 			icon = "ui/icons/melee_skill.png",
	// 			text = "[color=%positive%]+" + this.m.EffectChanceOrBonus + "%[/color] Chance to Riposte on Turn Start" + ::Legends.Items.Named.getRangeOfSpecialEffect(this)
	// 		});
	// 	}
	// 	return result;
	// }

	local onEquip = o.onEquip;
	o.onEquip = function ()
	{
		onEquip();
		::Legends.Actives.grant(this, ::Legends.Active.LegendHalfsword);
		::Legends.Actives.grant(this, ::Legends.Active.Hammer, function (_skill) {
			_skill.m.IsMordhau = true;
		}.bindenv(this));
	}
});
