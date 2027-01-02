this.legend_mummy_bandage <- this.inherit("scripts/items/legend_helmets/legend_helmet", {
	m = {},

	function create() {
		this.legend_helmet.create();
		this.m.ID = "armor.head.legend_mummy_bandage";
		this.m.Name = "";
		this.m.Description = "";
		this.m.ShowOnCharacter = true;
		this.m.IsDroppedAsLoot = false;
		this.m.HideHair = false;
		this.m.HideBeard = false;
		this.m.ReplaceSprite = true;
		local variants = [1, 2, 3, 4];
		this.m.Variant = variants[::Math.rand(0, variants.len() - 1)];
		this.updateVariant();
		this.m.ImpactSound = ::Const.Sound.ArmorChainmailImpact;
		this.m.InventorySound = ::Const.Sound.ArmorChainmailImpact;
		this.m.Value = 5;
		this.m.Condition = 15;
		this.m.ConditionMax = 15;
		this.m.StaminaModifier = 0;
		this.m.Vision = 0;
	}

	function onEquip() {
		local actor = this.getContainer().getActor();

		// the newer mummy heads each have a bandage made to fit them
		if (actor.hasSprite("head") && actor.getSprite("head").HasBrush) {
			local brush = actor.getSprite("head").getBrush().Name;

			if (brush.find("bust_mummy_head_0") == 0 && brush.slice(-1).tointeger() > 4) {
				this.m.Variant = brush.slice(-1).tointeger();
				this.updateVariant();
			}
		}

		this.legend_helmet.onEquip();
	}

	function updateVariant() {
		local variant = this.m.Variant > 9 ? this.m.Variant : "0" + this.m.Variant;
		this.m.Sprite = "bust_mummy_head_bandage_" + variant;
		this.m.SpriteDamaged = "bust_mummy_head_bandage_" + variant + "_damaged";
		this.m.SpriteCorpse = "bust_mummy_head_bandage_" + variant + "_dead";
		this.m.Icon = "legend_helmets/inventory_mummy_bandage_0" + ::Math.min(this.m.Variant, 4) + ".png";
		this.m.IconLarge = this.m.Icon;
	}
});
