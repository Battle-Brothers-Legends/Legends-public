this.legend_helmet_demon_alp_crest <- this.inherit("scripts/items/legend_helmets/legend_helmet_upgrade", {
	m = {},
	function create()
	{
		this.legend_helmet_upgrade.create();
		this.m.Type = ::Const.Items.HelmetUpgrades.Vanity;
		this.m.ID = "armor.head.legend_helmet_demon_alp_crest";
		this.m.Name = "Demon Alp Crest";
		this.m.Description = "A crest of flesh taken from a demon that hunts in the night.";
		this.m.ArmorDescription = "Includes a crest of demon flesh.";
		this.m.Variants = [1];
        this.m.Variant = this.m.Variants[::Math.rand(0, this.m.Variants.len() - 1)];
		this.updateVariant();
		this.m.ImpactSound = ::Const.Sound.ArmorLeatherImpact;
		this.m.InventorySound = ::Const.Sound.ClothEquip;
		this.m.Value = 200;
		this.m.Condition = 10;
		this.m.ConditionMax = 10;
		this.m.StaminaModifier = 0;
		this.m.Vision = 0;
		this.m.Lower = false;
		this.m.HideHair = false;
		this.m.HideBeard = false;
        this.m.ItemType = this.m.ItemType;
	}

	function updateVariant()
	{
		local variant = this.m.Variant > 9 ? this.m.Variant : "0" + this.m.Variant;
		this.m.Sprite = "legendhelms_demon_alp_crest_" + variant;
		this.m.SpriteDamaged = "legendhelms_demon_alp_crest_" + variant + "_damaged";
		this.m.SpriteCorpse = "legendhelms_demon_alp_crest_" + variant + "_dead";
		this.m.Icon = "legend_helmets/inventory_demon_alp_crest_" + variant + ".png";
        this.m.IconLarge = this.m.Icon;
		this.m.OverlayIcon = this.m.Icon;
		this.m.OverlayIconLarge = this.m.OverlayIcon;
	}

	function getTooltip() {
		local result = this.legend_helmet_upgrade.getTooltip();
		return this.onArmorTooltip(result);
	}

	function onArmorTooltip(result) {
		result.push({
			id = 6,
			type = "text",
			icon = "ui/icons/special.png",
			text = "Grants the Horrific Scream active skill"
		});

		return result;
	}

	function onEquip() {
		this.legend_helmet_upgrade.onEquip();
		if (!::Legends.Perks.has(this, ::Legends.Perk.LegendTerrifyingVisage)) {
			::Legends.Actives.grant(this, ::Legends.Active.HorrificScream, function (_skill) {
				_skill.m.ActionPointCost = 6;
				_skill.m.FatigueCost = 30;
				_skill.m.MaxRange = 4;
			}.bindenv(this));
		}
	}

	function onUnequip() {
		local actor = this.getContainer().getActor();
		this.legend_helmet_upgrade.onUnequip();
		if (::Legends.Perks.has(actor, ::Legends.Perk.LegendTerrifyingVisage) && !::Legends.Actives.has(actor, ::Legends.Active.HorrificScream)) {
			::Legends.Actives.grant(actor, ::Legends.Active.HorrificScream);
		}
	}
});
