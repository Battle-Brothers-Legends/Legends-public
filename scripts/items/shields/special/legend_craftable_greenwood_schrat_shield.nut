this.legend_craftable_greenwood_schrat_shield <- this.inherit("scripts/items/shields/named/named_shield", {
	m = {
		Stacks = 2
	},
	function create() {
		this.named_shield.create();
		this.m.ID = "shield.legend_craftable_greenwood_schrat";
		this.m.Name = "Living Greenwood Tree Shield";
		this.m.NameList = ::Const.Strings.ShieldNames;
		this.m.Description = "This shield carved out of the remains of a living tree slowly regrows if it sustains any damage. At a glance, it almost looks as if its grotesque face is still moving. Once per battle this shield will regenerate to full if destroyed.";
		this.m.AddGenericSkill = true;
		this.m.ShowOnCharacter = true;
		this.m.Variants = [8];
		this.m.Variant = 8;
		this.m.MeleeDefense = 30;
		this.m.RangedDefense = 25;
		this.m.StaminaModifier = -10;
		this.m.Condition = 72;
		this.m.ConditionMax = 72;
		this.m.Block = 15;
		this.m.RegularDamage = 15;
		this.m.RegularDamageMax = 25;
		this.updateVariant();
		this.m.Value = 7000;
		this.randomizeValues();
	}

	function updateVariant() {
		this.m.Sprite = "shield_heartwood";
		this.m.SpriteDamaged = "shield_heartwood_damaged";
		this.m.ShieldDecal = "shield_heartwood_destroyed";
		this.m.IconLarge = "shields/inventory_heartwood_shield.png";
		this.m.Icon = "shields/icon_heartwood_shield.png";
	}

	function getTooltip() {
		local result = this.named_shield.getTooltip();
		result.push({
			id = 6,
			type = "text",
			icon = "ui/icons/special.png",
			text = "Regenerates itself by up to [color=%positive%]" + ::Math.floor(this.getConditionMax() * 0.2) + "[/color] of maximum durability each turn."
		});
		if (this.m.Stacks > 0) {
			result.push({
				id = 7,
				type = "text",
				icon = "ui/icons/special.png",
				text = "Will regenerate itself to full upon being destroyed"
			});
		}
		return result;
	}

	function onEquip() {
		this.shield.onEquip();
		::Legends.Actives.grant(this, ::Legends.Active.Shieldwall);
		::Legends.Actives.grant(this, ::Legends.Active.KnockBack);
	}

	function onCombatFinished() {
		this.setCondition(this.shield.getConditionMax());	// To discourage the player stalling battles to fully repair this shield
	}

	function onCombatStarted() {
		this.m.Stacks = 2;
	}

	function onTurnStart() {
		local shieldMissing = this.getConditionMax() - this.getCondition();
		local shieldAdded = ::Math.min(shieldMissing, ::Math.floor(this.getConditionMax() * 0.2));

		if (shieldAdded <= 0) {
			return;
		}

		this.setCondition(this.shield.getCondition() + shieldAdded);
		local actor = this.getContainer().getActor();
		actor.setDirty(true);

		if (!actor.isHiddenToPlayer()) {
			::Legends.Skills.spawnIcon("status_effect_79", actor.getTile());
			::Sound.play("sounds/enemies/unhold_regenerate_01.wav", ::Const.Sound.Volume.RacialEffect * 1.25, actor.getPos());
			::Tactical.EventLog.log(::Const.UI.getColorizedEntityName(actor) + "\'s shield restores " + shieldAdded + " durability");
		}
	}

	function applyShieldDamage(_damage, _playHitSound = true) {
		::Legends.Items.applyShieldDamageToARegrowingShield(this, _damage, _playHitSound);
	}
});
