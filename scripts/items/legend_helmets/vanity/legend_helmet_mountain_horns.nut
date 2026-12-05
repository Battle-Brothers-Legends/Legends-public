this.legend_helmet_mountain_horns <- this.inherit("scripts/items/legend_helmets/legend_helmet_upgrade", {
	m = {},
	function create()
	{
		this.legend_helmet_upgrade.create();
		this.m.Type = ::Const.Items.HelmetUpgrades.Vanity;
		this.m.ID = "armor.head.legend_helmet_mountain_horns";
		this.m.Name = "Mountain Horns";
		this.m.Description = "The horns and tusks of a rock unhold, mounted as a crest.";
		this.m.ArmorDescription = "Includes a crest of rock unhold horns.";
		this.m.Variants = [1, 2];
        this.m.Variant = this.m.Variants[::Math.rand(0, this.m.Variants.len() - 1)];
		this.updateVariant();
		this.m.ImpactSound = ::Const.Sound.ArmorBoneImpact;
		this.m.InventorySound = ::Const.Sound.ArmorBoneImpact;
		this.m.Value = 200;
		this.m.Condition = 20;
		this.m.ConditionMax = 20;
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
		this.m.Sprite = "legendhelms_mountain_horns_" + variant;
		this.m.SpriteDamaged = "legendhelms_mountain_horns_" + variant + "_damaged";
		this.m.SpriteCorpse = "legendhelms_mountain_horns_" + variant + "_dead";
		this.m.Icon = "legend_helmets/inventory_mountain_horns_" + variant + ".png";
        this.m.IconLarge = this.m.Icon;
		this.m.OverlayIcon = this.m.Icon;
		this.m.OverlayIconLarge = this.m.OverlayIcon;
	}

	function getTooltip() {
		local result = this.legend_helmet_upgrade.getTooltip();
		this.onArmorTooltip(result);
		return result;
	}

	function onArmorTooltip(result) {
		result.push({
			id = 6,
			type = "text",
			icon = "ui/icons/special.png",
			text = "Restores 10% helmet armor each turn, and the whole helmet after each battle"
		});
		return result;
	}

	function onCombatFinished() {
		local helmet = this.getArmor();
		if (helmet == null) {
			this.setCondition(this.m.ConditionMax);
			return;
		}
		helmet.setArmor(helmet.getArmorMax());
	}

	function onTurnStart() {
		local actor = this.getContainer().getActor();
		local helm = actor.getItems().getItemAtSlot(::Const.ItemSlot.Head);
		local helmMissing = helm.getArmorMax() - helm.getArmor();
		local helmAdded = ::Math.min(helmMissing, ::Math.floor(helm.getArmorMax() * 0.1));

		if (helmAdded <= 0) {
			return;
		}

		helm.setArmor(helm.getArmor() + helmAdded);
		actor.setDirty(true);

		if (!actor.isHiddenToPlayer()) {
			::Tactical.spawnIconEffect("status_effect_79", actor.getTile(), ::Const.Tactical.Settings.SkillIconOffsetX, ::Const.Tactical.Settings.SkillIconOffsetY, ::Const.Tactical.Settings.SkillIconScale, ::Const.Tactical.Settings.SkillIconFadeInDuration, ::Const.Tactical.Settings.SkillIconStayDuration, ::Const.Tactical.Settings.SkillIconFadeOutDuration, ::Const.Tactical.Settings.SkillIconMovement);
			::Sound.play("sounds/enemies/unhold_regenerate_02.wav", ::Const.Sound.Volume.RacialEffect * 1.25, actor.getPos());
			::Tactical.EventLog.log(::Const.UI.getColorized(this.m.Name, "#1e468f") + " heals for " + helmAdded + " points");
		}
	}
});
