this.legend_helmet_demon_alp_helmet <- this.inherit("scripts/items/legend_helmets/legend_helmet_upgrade", {
	m = {},

	function create() {
		this.legend_helmet_upgrade.create();
		this.m.ID = "armor.head.legend_helmet_demon_alp_helmet";
		this.m.Type = ::Const.Items.HelmetUpgrades.Helm;
		this.m.Name = "Demon Alp Helm";
		this.m.Description = "A trophy made from the visage of a demon that hunts in the night.";
		this.m.ArmorDescription = "Includes a terrifying helm.";
		this.m.Variants = [1, 2];
		this.m.Variant = this.m.Variants[::Math.rand(0, this.m.Variants.len() - 1)];
		this.updateVariant();
		this.m.ImpactSound = ::Const.Sound.ArmorLeatherImpact;
		this.m.InventorySound = ::Const.Sound.ClothEquip;
		this.m.Value = 5000;
		this.m.Condition = 140;
		this.m.ConditionMax = 140;
		this.m.StaminaModifier = -4;
		this.m.Vision = -1;
		this.m.Lower = false;
		this.m.HideHair = true;
		this.m.HideBeard = false;
	}

	function updateVariant() {
		local variant = this.m.Variant > 9 ? this.m.Variant : "0" + this.m.Variant;
		this.m.Sprite = "legendhelms_demon_alp_helmet_" + variant;
		this.m.SpriteDamaged = "legendhelms_demon_alp_helmet_" + variant + "_damaged";
		this.m.SpriteCorpse = "legendhelms_demon_alp_helmet_" + variant + "_dead";
		this.m.Icon = "legend_helmets/inventory_demon_alp_helmet_" + variant + ".png";
		this.m.IconLarge = this.m.Icon;
		this.m.OverlayIcon = this.m.Icon;
		this.m.OverlayIconLarge = this.m.OverlayIcon;
	}
});
