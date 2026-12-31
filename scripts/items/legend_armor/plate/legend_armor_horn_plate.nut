this.legend_armor_horn_plate <- this.inherit("scripts/items/legend_armor/legend_armor_upgrade", {
	m = {},
	function create()
	{
		this.legend_armor_upgrade.create();
		this.m.Type = ::Const.Items.ArmorUpgrades.Plate;
		this.m.ID = "legend_armor.body.legend_armor_horn_plate";
		this.m.Name = "Kraken Horn Plate";
		this.m.Description = "A sturdy breastplate with a matching set of greaves made of a material harvested from a great beast.";
		this.m.ArmorDescription = "Includes a sturdy breastplate with greaves.";
		this.m.Variants = [1, 2, 3, 4];
        this.m.Variant = this.m.Variants[::Math.rand(0, this.m.Variants.len() - 1)];
		this.updateVariant();
		this.m.ImpactSound = ::Const.Sound.ArmorHalfplateImpact;
		this.m.InventorySound = ::Const.Sound.ArmorHalfplateImpact;
		this.m.Value = 3000;
		this.m.Condition = 150;
		this.m.ConditionMax = 150;
		this.m.StaminaModifier = -15;
	}

	function updateVariant()
	{
		local variant = this.m.Variant > 9 ? this.m.Variant : "0" + this.m.Variant;
		this.m.SpriteBack = "horn_plate_named" + "_" + variant;
		this.m.SpriteDamagedBack = "horn_plate_named" + "_" + variant + "_damaged";
		this.m.SpriteCorpseBack = "horn_plate_named" + "_" + variant + "_dead";
		this.m.Icon = "legend_armor/icon_horn_plate_named" + "_" + variant + ".png";
		this.m.IconLarge = "legend_armor/inventory_horn_plate_named" + "_" + variant + ".png";
		this.m.OverlayIcon = "legend_armor/icon_horn_plate_named" + "_" + variant + ".png";
		this.m.OverlayIconLarge = "legend_armor/inventory_horn_plate_named" + "_" + variant + ".png";
	}

});