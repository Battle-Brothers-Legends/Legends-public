this.legend_vala_chant_senses_effect <- this.inherit("scripts/skills/skill", {
	m = {
		Vala = null,
		Bonus = 0
	},

	function create() {
		::Legends.Effects.onCreate(this, ::Legends.Effect.LegendValaChantSenses);
		this.m.Description = "The senses are tingling.";
		this.m.Order = ::Const.SkillOrder.Last;
		this.m.IsRemovedAfterBattle = true;
	}

	function isHidden() {
		return this.m.Bonus == 0;
	}

	function getTooltip() {
		return [
			{
				id = 1,
				type = "title",
				text = this.getName()
			},
			{
				id = 1,
				type = "description",
				text = this.getDescription()
			},
			{
				id = 10,
				type = "text",
				icon = "ui/icons/melee_defense.png",
				text = "[color=%positive%]+" + this.m.Bonus + "[/color] Melee Defense"
			},
			{
				id = 10,
				type = "text",
				icon = "ui/icons/ranged_defense.png",
				text = "[color=%positive%]+" + this.m.Bonus + "[/color] Ranged Defense"
			}
		];
	}

	function calculateBonus() {
		local actor = this.getContainer().getActor();
		if (::Legends.S.isEntityNullOrDead(this.m.Vala, actor)) {
			return;
		}

		if (!actor.isPlacedOnMap() || !this.m.Vala.isPlacedOnMap()) {
			this.m.Bonus = 0;
			return;
		}

		local masteryMult = ::Legends.Perks.has(this.m.Vala, ::Legends.Perk.LegendValaChantMastery) ? 1.1 : 1.0;
		local distanceMult = ::Math.maxf(0.0, ::Math.minf(1.0, 1.0 - (0.25 * (this.m.Vala.getTile().getDistanceTo(actor.getTile()) - 1))));
		this.m.Bonus = ::Math.round((this.m.Vala.getBravery() + actor.getFatigueMax() - actor.getFatigue()) / 15.0 * masteryMult * distanceMult);
	}

	function onUpdate(_properties) {
		this.calculateBonus();
		_properties.MeleeDefense += this.m.Bonus;
		_properties.RangedDefense += this.m.Bonus;
	}

	function getActorHoverTooltip(_activeEntity, _stacks = 1) {
		return "[color=%positive%]+" + this.m.Bonus + "[/color] " + ::Legends.Text.inlineIcons(["melee_defense", "ranged_defense"]);
	}
});
