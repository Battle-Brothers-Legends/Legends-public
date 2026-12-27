this.legend_named_flamberge <- this.inherit("scripts/items/weapons/named/named_weapon", {
	m = {
		StunChance = 0,
		SoundsA = ::Legends.S.setSounds("sounds/combat/cleave_hit_hitpoints", 3),
		SoundsB = ::Legends.S.setSounds("sounds/combat/chop_hit", 3),
		PossibleEffects = ["scripts/skills/effects/legend_named_block_effect", "scripts/skills/effects/legend_named_whip_bleed_effect"],
		EffectBounds = [ [8, 15], [30, 50]  ],
		EffectTooltip = {
			Text = @(_item) (_item.m.PossibleEffectIdx == 0 ? ("[color=%positive%]+" + _item.m.EffectChanceOrBonus + "[/color] Block in melee" + ::Legends.Items.Named.getRangeOfSpecialEffect(_item, false)) : ("[color=%positive%]+" + _item.m.EffectChanceOrBonus + "%[/color] to apply Bleeding to the Target on Hit " + ::Legends.Items.Named.getRangeOfSpecialEffect(_item))),
			Icon = @(_item) (_item.m.PossibleEffectIdx == 0 ? "ui/icons/block.png" : "ui/icons/chance_to_hit_head.png")
		}
	},

	function create() {
		this.named_weapon.create();
		this.m.ID = "weapon.legend_named_flamberge";
		this.m.NameList = ::Const.Strings.GreatswordNames;
		this.m.Description = "The flamberge is of similar length and weight as other zweihanders, but what makes it special is its jagged edge, capable of leaving nasty gashes in the body of the unwise victim.";
		this.m.IconLarge = "weapons/melee/flamberge_01_named_01.png";
		this.m.Icon = "weapons/melee/flamberge_01_named_01_70x70.png";
		this.m.WeaponType = ::Const.Items.WeaponType.Sword;
		this.m.SlotType = ::Const.ItemSlot.Mainhand;
		this.m.BlockedSlotType = ::Const.ItemSlot.Offhand;
		this.m.ItemType = ::Const.Items.ItemType.Named | ::Const.Items.ItemType.Weapon | ::Const.Items.ItemType.MeleeWeapon | ::Const.Items.ItemType.TwoHanded;
		this.m.IsAgainstShields = true;
		this.m.IsAoE = true;
		this.m.AddGenericSkill = true;
		this.m.ShowQuiver = false;
		this.m.ShowArmamentIcon = true;
		this.m.ArmamentIcon = "icon_named_flamberge_01";
		this.m.Value = 5200;
		this.m.ShieldDamage = 16;
		this.m.Condition = 76.0;
		this.m.ConditionMax = 76.0;
		this.m.StaminaModifier = -12;
		this.m.RegularDamage = 90;
		this.m.RegularDamageMax = 105;
		this.m.ArmorDamageMult = 1.0;
		this.m.DirectDamageMult = 0.25;
		this.m.ChanceToHitHead = 10;
		this.randomizeValues();
	}

	function getTooltip() {
		local result = this.named_weapon.getTooltip();
		result.push({
			id = 8,
			type = "text",
			icon = "ui/icons/special.png",
			text = "Inflicts additional stacking [color=%damage%]5[/color] bleeding damage per turn, for 2 turns"
		});
		return result;
	}

	function onDamageDealt(_target, _skill, _hitInfo) {
		this.weapon.onDamageDealt(_target, _skill, _hitInfo);
		if (_skill.getItem() == null || !_skill.isAttack() || !_skill.m.IsWeaponSkill) {
			return;
		}

		local actor = this.getContainer().getActor();		
		if (::Legends.S.isEntityNullOrDead(actor)) {
			return;
		}

		::Legends.S.applyBleed(_target, actor, _target.getHitpoints(), this.m.SoundsA, this.m.SoundsB, 5, ::Legends.Effect.Bleeding, true);
	}

	function onEquip() {
		this.named_weapon.onEquip();
		::Legends.Actives.grant(this, ::Legends.Active.OverheadStrike, function (_skill) {
			_skill.setStunChance(this.m.StunChance);
		}.bindenv(this));
		::Legends.Actives.grant(this, ::Legends.Active.Split);
		::Legends.Actives.grant(this, ::Legends.Active.Swing);
		::Legends.Actives.grant(this, ::Legends.Active.SplitShield, function (_skill) {
			_skill.setFatigueCost(_skill.getFatigueCostRaw() + 5);
		}.bindenv(this));
	}

});
