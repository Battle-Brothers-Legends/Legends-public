this.legend_vala_chant_fury_skill <- this.inherit("scripts/skills/skill", {
	m = {},

	function create() {
		::Legends.Actives.onCreate(this, ::Legends.Active.LegendValaChantFury);
		this.m.Description = "A chant that gets the blood boiling, making your allies eager to fight.";
		this.m.SoundOnUse = ["sounds/combat/legend_vala_fury.wav"];
		this.m.Type = ::Const.SkillType.Active;
		this.m.Order = ::Const.SkillOrder.NonTargeted + 2;
		this.m.IsActive = true;
		this.m.ActionPointCost = 3;
		this.m.FatigueCost = 30;
	}

	function getTooltip() {
		local actor = this.getContainer().getActor();
		local tooltip = this.getDefaultUtilityTooltip();
		tooltip.push({
			id = 7,
			type = "text",
			icon = "ui/icons/special.png",
			text = "Until the start of her next turn all allies within 4 tiles of the Vala receive a bonus to Damage and a chance to retaliate against melee attackers. The strength of the Chant decreases with distance"
		});

		if (!::Legends.Items.hasItemFlag(actor.getItems().getItemAtSlot(::Const.ItemSlot.Mainhand), "vala_staff")) {
			tooltip.push({
				id = 9,
				type = "text",
				icon = "ui/tooltips/warning.png",
				text = "[color=%negative%]Requires the Vala\'s staff[/color]"
			});
		}

		if (::Legends.Effects.has(actor, ::Legends.Effect.LegendValaCurrentlyChanting)) {
			tooltip.push({
				id = 10,
				type = "text",
				icon = "ui/tooltips/warning.png",
				text = "[color=%negative%]Vala is currently chanting[/color]"
			});
		}

		return tooltip;
	}

	function isUsable() {
		local actor = this.getContainer().getActor();
		return this.skill.isUsable() && !::Legends.Effects.has(actor, ::Legends.Effect.LegendValaCurrentlyChanting) && ::Legends.Items.hasItemFlag(actor.getItems().getItemAtSlot(::Const.ItemSlot.Mainhand), "vala_staff");
	}

	function onAfterUpdate(_properties) {
		this.m.FatigueCostMult = ::Legends.Perks.has(this.getContainer().getActor(), ::Legends.Perk.LegendValaChantMastery) ? ::Const.Combat.WeaponSpecFatigueMult : 1.0;
	}

	function onTurnStart() {
		this.endChant();
	}

	function onCombatFinished() {
		this.endChant();
	}

	function onDeath(_fatalityType) {
		if (this.getContainer().getActor().isPlacedOnMap() && ::Tactical.isActive()) {
			this.endChant();
		}
	}

	function endChant() {
		local actor = this.getContainer().getActor();
		if (::Legends.Effects.has(actor, ::Legends.Effect.LegendValaCurrentlyChanting)) {
			::Legends.Effects.remove(actor, ::Legends.Effect.LegendValaCurrentlyChanting);
		}

		foreach (target in ::Tactical.Entities.getAllInstancesAsArray().filter(@(_, _entity)(::Legends.Effects.has(_entity, ::Legends.Effect.LegendValaChantFury)))) {
			::Legends.Effects.remove(target, ::Legends.Effect.LegendValaChantFury);
		}
	}

	function onMovementFinished() {
		foreach (target in ::Tactical.Entities.getAllInstancesAsArray().filter(@(_, _entity)(::Legends.Effects.has(_entity, ::Legends.Effect.LegendValaChantFury)))) {
			target.getSkills().update();
			target.setDirty(true);
		}
	}

	function onUse(_user, _targetTile) {
		local actor = this.getContainer().getActor();
		::Legends.Effects.grant(actor, ::Legends.Effect.LegendValaCurrentlyChanting);
		foreach (target in ::Tactical.Entities.getAllInstancesAsArray().filter(@(_, _entity)(_entity.isAlliedWith(actor) && !::Legends.Effects.has(_entity, ::Legends.Effect.LegendValaChantFury)))) {
			::Legends.Effects.grant(target, ::Legends.Effect.LegendValaChantFury, function (_effect) {
				_effect.m.Vala = ::WeakTableRef(actor);
			}.bindenv(this));
		}
	}
});
