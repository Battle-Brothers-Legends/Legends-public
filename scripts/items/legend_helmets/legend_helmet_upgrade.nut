this.legend_helmet_upgrade <- this.inherit("scripts/items/item", {
	m = {
		OverlayIcon = "",
		OverlayIconLarge = "",
		Sprite = null,
		SpriteDamaged = null,
		SpriteCorpse = null,
		ArmorDescription = "",
		Armor = null,
		ConditionModifier = 0,
		StaminaModifier = 0,
		Type = -1,
		Lower = false,
		ImpactSound = ::Const.Sound.ArmorLeatherImpact,
		InventorySound = ::Const.Sound.ArmorLeatherImpact,
		IsDestroyedOnRemove = false,
		Variants = [],
		HideHair = false,
		HideBeard = false,
		Vision = 0,
		ThreatModifier = 0,
		InitiativeModifier = 0,
		IsImmuneToAcid = false,
		Visible = true
	},
	function create()
	{
		this.item.create();
		this.m.SlotType = ::Const.ItemSlot.Head;
		this.m.ItemType = ::Const.Items.ItemType.Helmet;
		this.m.IsDroppedAsLoot = true;
		this.m.IsAllowedInBag = false;
		this.m.IsUsable = true;
	}

	function updateVariant()
	{
		local variant = this.m.Variant > 9 ? this.m.Variant : "0" + this.m.Variant;
		this.m.Sprite = "bust_helmet_" + variant;
		this.m.SpriteDamaged = "bust_helmet_" + variant + "_damaged";
		this.m.SpriteCorpse = "bust_helmet_" + variant + "_dead";
		this.m.IconLarge = "";
		this.m.Icon = "helmets/inventory_helmet_" + variant + ".png";
	}

	function getVision()
	{
		return this.m.Vision;
	}

	function getThreatModifier()
	{
		return this.m.ThreatModifier;
	}

	function getInitiativeModifier()
	{
		return this.m.InitiativeModifier;
	}

	function isAmountShown()
	{
		return this.m.Condition != this.m.ConditionMax;
	}

	function getAmountString()
	{
		return "" + ::Math.floor(this.m.Condition / (this.m.ConditionMax * 1.0) * 100) + "%";
	}

	function getAmountColor()
	{
		if (::Math.floor(this.m.Condition / (this.m.ConditionMax * 1.0) * (::Const.Items.ConditionColor.len() - 1)) > 4)
		{
			return 4;
		}

		return ::Const.Items.ConditionColor[::Math.max(0, ::Math.floor(this.m.Condition / (this.m.ConditionMax * 1.0) * (::Const.Items.ConditionColor.len() - 1)))];
	}

	function getValue()
	{
		return ::Math.floor(this.m.Value * (1.0 * this.m.Condition / (1.0 * this.m.ConditionMax)));
	}

	function getType()
	{
		return this.m.Type;
	}

	function getOverlayIcon()
	{
		return this.m.OverlayIcon;
	}

	function getOverlayIconLarge()
	{
		return this.m.OverlayIconLarge;
	}

	function isUsed()
	{
		return this.m.Armor != null;
	}

	function isDestroyedOnRemove()
	{
		return this.m.IsDestroyedOnRemove;
	}

	function getArmor()
	{
		return this.m.Armor;
	}

	function setArmor( _a )
	{
		this.m.Armor = _a == null ? null : this.WeakTableRef(_a);
	}

	function getContainer()
	{
		return this.m.Armor == null ? null : this.m.Armor.getContainer();
	}

	function getArmorDescription()
	{
		return this.m.ArmorDescription;
	}

	function getStaminaModifier()
	{
		if (this.getContainer() == null)
			return this.m.StaminaModifier;

		if (this.getContainer().getActor() == null)
			return this.m.StaminaModifier;

		local ignoreWeightSources = [::Legends.Perks.get(this, ::Legends.Perk.LegendFashionable), ::Legends.Effects.get(this, ::Legends.Effect.LegendRagingHyenaPotion)];
		local ignoreWeight = false;
		foreach (perk in ignoreWeightSources) {
			if (perk != null && ::Legends.S.oneOf(this.m.Type, perk.m.FreeSlotTypes)) {
				ignoreWeight = true;
				break;
			}
		}

		return ignoreWeight ? 0 : this.m.StaminaModifier;
	}

	function getIconOverlay()
	{
		local L = [];

		if (this.isNamed())
		{
			if (this.isItemType(::Const.Items.ItemType.Legendary))
				L.push("layers/legendary_icon_glow.png");
			else
				L.push("layers/named_icon_glow.png");
		}

		L.push(this.m.Icon);

		switch (this.m.Type)
		{
			case ::Const.Items.HelmetUpgrades.Helm:
				L.push("layers/layer_1.png");
				break;
			case ::Const.Items.HelmetUpgrades.Top:
				L.push("layers/layer_2.png");
				break;
			case ::Const.Items.HelmetUpgrades.Vanity:
				L.push("layers/layer_3.png");
				break;
		}

		if (L.len() == 0)
		{
			return [
				""
			];
		}

		return L;
	}

	function getIconLargeOverlay()
	{
		return this.getIconOverlay();
	}

	function getTooltip()
	{
		local result = [
			{
				id = 1,
				type = "title",
				text = this.getName()
			},
			{
				id = 2,
				type = "description",
				text = getDescription()
			}
		];
		result.push({
			id = 66,
			type = "text",
			text = this.getValueString()
		});

		if (this.getOverlayIconLarge() != null && this.m.Type != ::Const.Items.HelmetUpgrades.Rune)
		{
			result.push({
				id = 3,
				type = "image",
				image = this.getOverlayIconLarge(),
				isLarge = true
			});
		}
		else
		{
			result.push({
				id = 3,
				type = "image",
				image = this.getIcon()
			});
		}

		if (this.m.Armor == null) {
			result.push({
				id = 65,
				type = "hint",
				icon = "ui/icons/mouse_right_button.png",
				text = "Right-click or left-click and drag onto the helmet of the currently selected character to attach."
			});
			result.push({
				id = 66,
				type = "hint",
				icon = "ui/icons/mouse_right_button_shift_drag.png",
				text = "Hold Shift and drag onto a helmet in the stash to attach."
			});
		}
		result.push({
			id = 4,
			type = "progressbar",
			icon = "ui/icons/armor_head.png",
			value = this.getCondition(),
			valueMax = this.getConditionMax(),
			text = "" + this.getCondition() + " / " + this.getConditionMax() + "",
			style = "armor-head-slim"
		});

		if (this.getStaminaModifier() != 0)
		{
			result.push({
				id = 5,
				type = "text",
				icon = "ui/icons/fatigue.png",
				text = "Fatigue Weight Penalty: " + ::Legends.Text.addSignAndColorize(this.getStaminaModifier(), false)
			});
		}

		if ( this.getStaminaModifier() < 0 && ::Legends.Mod.ModSettings.getSetting("ShowArmorPerFatigueValue").getValue() )
		{
			result.push({
				id = 5,
				type = "text",
				icon = "ui/icons/fatigue.png",
				text = format("(%.1f Armor per 1 Weight)", this.getConditionMax() / (1.0 * ::Math.abs(this.getStaminaModifier())))
			});
		}

		if (this.getVision() != 0)
		{
			result.push({
				id = 6,
				type = "text",
				icon = "ui/icons/vision.png",
				text = "Vision " + ::Legends.Text.addSignAndColorize(this.getVision(), false)
			});
		}

		if (this.getThreatModifier() != 0)
		{
			result.push({
				id = 8,
				type = "text",
				icon = "ui/icons/special.png",
				text = "Reduces the Resolve of any opponent engaged in melee by " + ::Legends.Text.addSignAndColorize(-this.getThreatModifier(), false)
			});
		}

		if (this.getInitiativeModifier() != 0)
		{
			result.push({
				id = 9,
				type = "text",
				icon = "ui/icons/initiative.png",
				text = "Initiative " + ::Legends.Text.addSignAndColorize(this.getInitiativeModifier(), false)
			});
		}

		local rune = ::Legends.Runes.get(this.getRuneVariant());
		if (rune != null) {
			result.push({
				id = 77,
				type = "text",
				icon = "ui/icons/special.png",
				text = ::Legends.Runes.getTooltip(this, rune)
			});
		}

		return result;
	}

	function getArmorTooltip( _result, _isExtraVanity )
	{
		_result.push({	// An empty line is put in to improve formatting
			id = 10,
			type = "text",
			text = "&nbsp;"
		});

		_result.push({
			id = 10,
			type = "text",
			text = "[b][u]%name%[/u][/b]",
			icon = "ui/items/" + this.m.Icon,
			param = [["name", this.getName()]],
			isPartialLayer = true
		});

		if ( ::Legends.Mod.ModSettings.getSetting("ShowExpandedArmorLayerTooltip").getValue() )
		{
			if ( _isExtraVanity )
			{
				_result.push({
					id = 10,
					type = "text",
					icon = "ui/icons/blank.png",
					text = "(Cosmetic only)"
				});
			} else {
				_result.push({
					id = 10,
					type = "text",
					icon = "ui/icons/armor_head.png",
					text = "Armor: " + this.getConditionMax()
				});
				if ( this.getStaminaModifier() != 0 )
				{
					_result.push({
						id = 10,
						type = "text",
						icon = "ui/icons/fatigue.png",
						text = "Fatigue Weight Penalty: " + ::Legends.Text.addSignAndColorize(this.getStaminaModifier(), false)
					});
				}
			}
		}

		if (this.getVision() != 0)
		{
			_result.push({
				id = 6,
				type = "text",
				icon = "ui/icons/vision.png",
				text = "Vision " + ::Legends.Text.addSignAndColorize(this.getVision(), false)
			});
		}

		if (this.getThreatModifier() != 0)
		{
			_result.push({
				id = 8,
				type = "text",
				icon = "ui/icons/special.png",
				text = "Reduces the Resolve of any opponent engaged in melee by " + ::Legends.Text.addSignAndColorize(-this.getThreatModifier(), false)
			});
		}

		if (this.getInitiativeModifier() != 0)
		{
			_result.push({
				id = 9,
				type = "text",
				icon = "ui/icons/initiative.png",
				text = "Initiative " + ::Legends.Text.addSignAndColorize(this.getInitiativeModifier(), false)
			});
		}

		local rune = ::Legends.Runes.get(this.getRuneVariant());
		if (rune != null) {
			_result.push({
				id = 7,
				type = "text",
				icon = "ui/icons/special.png",
				text = ::Legends.Runes.getTooltip(this, rune)
			});
		}

		if (!_isExtraVanity) {
			this.onArmorTooltip(_result);
		}
	}

	function playInventorySound( _eventType )
	{
		::Sound.play(this.m.InventorySound[::Math.rand(0, this.m.InventorySound.len() - 1)], ::Const.Sound.Volume.Inventory);
	}

	function addArmor( _a)
	{
		if (_a + this.m.Condition <= this.m.ConditionMax)
		{
			this.m.Condition += _a;
			return 0;
		}

		local ret = _a - (this.m.ConditionMax - this.m.Condition);
		this.m.Condition = this.m.ConditionMax;
		return ret;
	}

	function removeArmor( _a)
	{
		if (this.m.Condition - _a >= 0)
		{
			this.m.Condition -= _a;
			return 0;
		}
		local delta = _a - this.m.Condition;
		this.m.Condition = 0;
		return delta;
	}

	function improveCondition( _a )
	{
		local before = this.m.Condition;
		this.setCondition(::Math.minf(this.m.ConditionMax, before + _a));
		return this.m.Condition - before;
	}

	function onRepair( _a)
	{
		this.setCondition(_a);
	}

	function setCondition( _a )
	{
		if (_a >= this.m.Condition)
		{
			this.addArmor(_a - this.m.Condition);
		}
		else
		{
			this.removeArmor(this.m.Condition - _a);
		}

		if (this.m.Armor == null)
		{
			return;
		}

		if (this.m.Armor.getContainer() != null && this.m.Armor.isEquipped())
		{
			local app = this.m.Armor.getContainer().getAppearance();
			this.updateAppearance(app);
		}
	}

	function getRepair()
	{
		return ::Math.floor(this.getCondition());
	}

	function getRepairMax()
	{
		return ::Math.floor(this.getConditionMax());
	}

	function toggleVisible()
	{
		return this.setVisible(!this.isVisible());
	}

	function setVisible(_bool)
	{
		this.m.Visible = _bool;
		if (this.m.Armor != null && this.m.Armor.getContainer() != null && this.m.Armor.isEquipped())
		{
			local app = this.getContainer().getAppearance();
			app.HideHair = this.m.Armor.getHideHair();
			app.HideBeard = this.m.Armor.getHideBeard();
			this.updateAppearance(app);
			this.getContainer().updateAppearance();
		}
		return _bool;
	}

	function isVisible()
	{
		return this.m.Visible;
	}

	function isLower()
	{
		return this.m.Lower;
	}

	function updateAppearance( _app )
	{
		if (_app == null)
		{
			return false;
		}
		local sprite = "";
		local spriteCorpse = this.m.SpriteCorpse != null ? this.m.SpriteCorpse : "";
		local slot = this.m.Type;
		if (slot == ::Const.Items.HelmetUpgrades.Vanity && this.m.Armor.getUpgrade(slot) != this)
		{
			slot = ::Const.Items.HelmetUpgrades.ExtraVanity;
		}
		if (this.isVisible() == false || this.getCondition() == 0 && this.m.Armor.m.HideHelmetIfDestroyed)
		{
			sprite = "";
			spriteCorpse = "";
		}
		else if (this.m.Condition / this.m.ConditionMax <= ::Const.Combat.ShowDamagedArmorThreshold)
		{
			sprite = this.m.SpriteDamaged != null ? this.m.SpriteDamaged : "";
		}
		else
		{
			sprite = this.m.Sprite != null ? this.m.Sprite : "";
		}

		local key = "";
		switch(slot) {
			case ::Const.Items.HelmetUpgrades.Helm:        key = "Helm"; break;
			case ::Const.Items.HelmetUpgrades.Top:         key = "Top"; break;
			case ::Const.Items.HelmetUpgrades.Vanity:      key = "Vanity"; break;
			case ::Const.Items.HelmetUpgrades.ExtraVanity: key = "Vanity2"; break;
		}

		if (key != "") {
			local normal = "HelmetLayer" + key;
			local lower = "HelmetLayer" + key + "Lower";

			_app[normal] = this.m.Lower ? "" : sprite;
			_app[normal + "Corpse"] = this.m.Lower ? "" : spriteCorpse;
			_app[lower] = this.m.Lower ? sprite : "";
			_app[lower + "Corpse"] = this.m.Lower ? spriteCorpse : "";
		}

		return true;
	}

	function onEquip()
	{
		this.item.onEquip();
		this.setCurrentSlotType(this.m.SlotType);
		this.updateAcidImmunity();
	}

	function onUnequip()
	{
		this.item.onUnequip();
        //if (::Legends.Mod.ModSettings.getSetting("AutoRepairLayer").getValue() && this.getCondition() != this.getConditionMax()) this.setToBeRepaired(true, 0);
		this.setCurrentSlotType(::Const.ItemSlot.None);
		this.updateAcidImmunity();
	}

	function updateAcidImmunity()
	{
		if (!this.m.IsImmuneToAcid || this.m.Armor == null)
		{
			return;
		}

		local c = this.m.Armor.getContainer();

		if (c == null || c.getActor() == null || c.getActor().isNull())
		{
			return;
		}

		foreach (u in this.m.Armor.m.Upgrades)
		{
			if (u != null && u.m.IsImmuneToAcid && u.getCurrentSlotType() != ::Const.ItemSlot.None)
			{
				c.getActor().getFlags().add("head_immune_to_acid");
				return;
			}
		}

		c.getActor().getFlags().remove("head_immune_to_acid");
	}

	function onUse( _actor, _item = null, _playSound = true )
	{
		if (this.isUsed()) return false;

		local armor = _item == null ? _actor.getItems().getItemAtSlot(::Const.ItemSlot.Head) : _item;
		if (armor == null) return false;

		local success = armor.setUpgrade(this);

		if (success && _playSound)
		{
			::Sound.play("sounds/inventory/armor_upgrade_use_01.wav", ::Const.Sound.Volume.Inventory);
		}

		return success;
	}

	function onDamageReceived( _damage, _fatalityType, _attacker )
	{
		if (_damage >= this.m.Condition)
		{
			local leftoverDamage = _damage - this.m.Condition;
			this.m.Condition = 0.0;
			return leftoverDamage;
		}

		this.m.Condition = ::Math.max(0, this.m.Condition - _damage) * 1.0;
		return 0.0;
	}

	function onArmorTooltip( _result )
	{
	}

	function onUpdateProperties( _properties )
	{
		if (this.getThreatModifier() != 0) _properties.Threat += this.getThreatModifier();
		if (this.getInitiativeModifier() != 0) _properties.Initiative += this.getInitiativeModifier();
	}

	function onSerialize( _out )
	{
		this.item.onSerialize(_out);
		_out.writeBool(this.m.Visible);
	}

	function onDeserialize( _in )
	{
		this.item.onDeserialize(_in);
		this.m.Visible = _in.readBool();
	}
});

