this.legend_mountain_cloak <- this.inherit("scripts/items/legend_armor/legend_armor_cloak", {
	m = {},
	function create()
	{
		this.legend_armor_cloak.create();
		this.m.ID = "legend_armor.body.legend_mountain_cloak";
		this.m.Type = ::Const.Items.ArmorUpgrades.Cloak;
		this.m.Name = "Mountain Cloak";
		this.m.Description = "A cloak crafted from the hide and bones of a mighty rock unhold. It continues to mend the armor beneath it even after the beast's death.";
		this.m.ArmorDescription = "Includes a cloak of rock unhold hide and bone.";
		this.m.Variants = [1];
		this.m.Variant = 1;
		this.updateVariant();
		this.m.ImpactSound = ::Const.Sound.ArmorLeatherImpact;
		this.m.InventorySound = ::Const.Sound.ClothEquip;
		this.m.Value = 6000;
		this.m.Condition = 80;
		this.m.ConditionMax = 80;
		this.m.StaminaModifier = -8;
	}

	function updateVariant()
	{
		local variant = this.m.Variant > 9 ? this.m.Variant : "0" + this.m.Variant;
		this.m.SpriteBack = "cloak_mountain_" + variant + "_back";
		this.m.SpriteDamagedBack = "cloak_mountain_" + variant + "_back_damaged";
		this.m.SpriteCorpseBack = "cloak_mountain_" + variant + "_back_dead";
		this.m.SpriteFront = "cloak_mountain_" + variant + "_front";
		this.m.SpriteDamagedFront = "cloak_mountain_" + variant + "_front_damaged";
		this.m.SpriteCorpseFront = "cloak_mountain_" + variant + "_front_dead";
		this.m.Icon = "legend_armor/icon_cloak_mountain_" + variant + ".png";
		this.m.IconLarge = "legend_armor/inventory_cloak_mountain_"  + variant + ".png";
		this.m.OverlayIcon = "legend_armor/icon_cloak_mountain_" + variant + ".png";
		this.m.OverlayIconLarge = "legend_armor/inventory_cloak_mountain_"  + variant + ".png";
	}

	function onArmorTooltip( _result )
	{
		_result.push({
			id = 6,
			type = "text",
			icon = "ui/icons/health.png",
			text = "Repairs [color=%positive%]10%[/color] of its armor each turn"
		});
	}

	function getTooltip()
	{
		local result = this.legend_armor_cloak.getTooltip();
		result.push({
			id = 6,
			type = "text",
			icon = "ui/icons/health.png",
			text = "Repairs [color=%positive%]10%[/color] of its armor each turn"
		});
		return result;
	}

	function onCombatFinished()
	{
		this.m.Condition = this.m.ConditionMax;
		this.getContainer().getActor().setDirty(true);
	}

	function onTurnStart()
	{
		local actor = this.getContainer().getActor();
		local body = actor.getItems().getItemAtSlot(::Const.ItemSlot.Body);
		local bodyMissing = body.getArmorMax() - body.getArmor();
		local bodyAdded = ::Math.min(bodyMissing, ::Math.floor(body.getArmorMax() * 0.1));

		if (bodyAdded <= 0)
		{
			return;
		}

		body.setArmor(body.getArmor() + bodyAdded);
		actor.setDirty(true);

		if (!actor.isHiddenToPlayer())
		{
			::Tactical.spawnIconEffect("status_effect_79", actor.getTile(), ::Const.Tactical.Settings.SkillIconOffsetX, ::Const.Tactical.Settings.SkillIconOffsetY, ::Const.Tactical.Settings.SkillIconScale, ::Const.Tactical.Settings.SkillIconFadeInDuration, ::Const.Tactical.Settings.SkillIconStayDuration, ::Const.Tactical.Settings.SkillIconFadeOutDuration, ::Const.Tactical.Settings.SkillIconMovement);
			::Sound.play("sounds/enemies/unhold_regenerate_01.wav", ::Const.Sound.Volume.RacialEffect * 1.25, actor.getPos());
			::Tactical.EventLog.log(::Const.UI.getColorized(this.m.Name, "#1e468f") + " heals for " + bodyAdded + " points");
		}
	}
});
