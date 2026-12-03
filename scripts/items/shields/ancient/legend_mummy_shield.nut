this.legend_mummy_shield <- this.inherit("scripts/items/shields/shield", {
	m = {
		PrimaryOffhandAttack = null,
		Bonus = 5
	},

	function create() {
		this.shield.create();
		this.m.ID = "shield.legend_mummy_shield";
		this.m.Name = "Ancient Southern Shield";
		this.m.Description = "A small shield made of wood and reinforced with bronze. Time has taken its toll and the wood has become brittle, but it is still an agile parrying tool.";
		this.m.AddGenericSkill = true;
		this.m.ShowOnCharacter = true;
		this.m.Variants = [
			1,
			2,
			3,
			4
		];
		this.m.Variant = this.m.Variants[::Math.rand(0, this.m.Variants.len() - 1)];
		this.updateVariant();
		this.m.Value = 310;
		this.m.MeleeDefense = 8;
		this.m.RangedDefense = 8;
		this.m.Block = 6;
		this.m.RegularDamage = 5;
		this.m.RegularDamageMax = 10;
		this.m.StaminaModifier = -6;
		this.m.Condition = 18;
		this.m.ConditionMax = 18;
	}

	function updateVariant() {
		this.m.Sprite = "mummy_shield_0" + this.m.Variant;
		this.m.SpriteDamaged = "mummy_shield_0" + this.m.Variant + "_damaged";
		this.m.ShieldDecal = "mummy_shield_0" + this.m.Variant + "_destroyed";
		this.m.IconLarge = "shields/inventory_mummy_shield_0" + this.m.Variant + ".png";
		this.m.Icon = "shields/icon_mummy_shield_0" + this.m.Variant + ".png";
	}

	function getTooltip() {
		local tooltip = this.shield.getTooltip();
		local actor = this.getContainer() != null ? this.getContainer().getActor() : ("State" in ::World && ::World.State != null && ::World.State.isInCharacterScreen() ? ::World.State.m.CharacterScreen.getSelectedActor() : null);
		local bonus = actor != null ? this.getBonus(actor) : null;
		tooltip.extend([
			{
				id = 11,
				type = "text",
				icon = "ui/icons/melee_defense.png",
				text = "Gain [color=%positive%]5% (" + (bonus != null ? bonus : 0) + ")[/color] of Initiative as Melee Defense"
			},
			{
				id = 12,
				type = "text",
				icon = "ui/icons/ranged_defense.png",
				text = "Gain [color=%positive%]2.5% (" + (bonus != null ? ::Math.round(bonus / 2) : 0) + ")[/color] of Initiative as Ranged Defense"
			},
			{
				id = 13,
				type = "text",
				icon = "ui/icons/block.png",
				text = "Gain [color=%positive%]5% (" + (bonus != null ? bonus : 0) + ")[/color] of Initiative as Block"
			}
		]);
		return tooltip;
	}

	function getBonus(_actor) {
		return ::Math.round(this.getContainer().getActor().getInitiative() * 0.01 * this.m.Bonus);
	}

	function onUpdateProperties(_properties) {
		this.shield.onUpdateProperties(_properties);
		local bonus = this.getBonus(this.getContainer().getActor());
		_properties.MeleeDefense += bonus;
		_properties.RangedDefense += ::Math.round(bonus / 2);
		_properties.Block += bonus;
	}

	function onEquip() {
		this.shield.onEquip();
		::Legends.Actives.grant(this, ::Legends.Active.LegendBucklerBash);
	}
});
