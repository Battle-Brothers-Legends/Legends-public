legend_vala_chant_disharmony_skill <- this.inherit("scripts/skills/skill", {
	m = {},

	function create() {
		::Legends.Actives.onCreate(this, ::Legends.Active.LegendValaChantDisharmony);
		this.m.Description = "A very disagreeable and cacophonous chant can makes it almost impossible for enemies to focus and concentrate properly.";
		this.m.SoundOnUse = ["sounds/combat/legend_vala_disharmony.wav"];
		this.m.Type = ::Const.SkillType.Active;
		this.m.Order = ::Const.SkillOrder.NonTargeted + 3;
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
			text = "Until the start of her next turn, enemies within 4 tiles of the Vala will receive a reduction to Initiative. The strength of the Chant decreases with distance"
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

		foreach (target in ::Tactical.Entities.getAllInstancesAsArray().filter(@(_, _entity)(::Legends.Effects.has(_entity, ::Legends.Effect.LegendValaChantDisharmony)))) {
			::Legends.Effects.remove(target, ::Legends.Effect.LegendValaChantDisharmony);
		}
	}

	function onMovementFinished() {
		foreach (target in ::Tactical.Entities.getAllInstancesAsArray().filter(@(_, _entity)(::Legends.Effects.has(_entity, ::Legends.Effect.LegendValaChantDisharmony)))) {
			target.getSkills().update();
			target.setDirty(true);
		}
	}

	function onUse(_user, _targetTile) {
		local actor = this.getContainer().getActor();
		::Legends.Effects.grant(actor, ::Legends.Effect.LegendValaCurrentlyChanting);
		foreach (target in ::Tactical.Entities.getAllInstancesAsArray().filter(@(_, _entity)(!_entity.isAlliedWith(actor) && !::Legends.Effects.has(_entity, ::Legends.Effect.LegendValaChantDisharmony)))) {
			::Legends.Effects.grant(target, ::Legends.Effect.LegendValaChantDisharmony, function (_effect) {
				_effect.m.Vala = ::WeakTableRef(actor);
			}.bindenv(this));
		}
	}
});
