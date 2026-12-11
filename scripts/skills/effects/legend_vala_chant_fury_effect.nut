this.legend_vala_chant_fury_effect <- this.inherit("scripts/skills/skill", {
	m = {
		Vala = null,
		isPerformingPayback = false,
		WardenDamage = 0,
		Damage = 0,
		RiposteChance = 0,
		RiposteDamage = 0
	},

	function create() {
		::Legends.Effects.onCreate(this, ::Legends.Effect.LegendValaChantFury);
		this.m.Description = "Brimming with unnatural fury.";
		this.m.Order = ::Const.SkillOrder.Last;
		this.m.IsRemovedAfterBattle = true;
	}

	function isHidden() {
		return this.m.RiposteChance == 0;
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
				icon = "ui/icons/damage_dealt.png",
				text = "[color=%positive%]+" + this.m.Damage + "%[/color] Damage dealt"
			},
			{
				id = 11,
				type = "text",
				icon = "ui/icons/special.png",
				text = "[color=%positive%]" + this.m.RiposteChance + "%[/color] chance to retaliate on getting hit in melee, for [color=%positive%]" + this.m.RiposteDamage + "%[/color] Damage"
			}
		];
	}

	function calculateBonus() {
		local actor = this.getContainer().getActor();
		if (::Legends.S.isEntityNullOrDead(this.m.Vala, actor)) {
			return;
		}

		if (!actor.isPlacedOnMap() || !this.m.Vala.isPlacedOnMap()) {
			this.m.WardenDamage = 0;
			this.m.Damage = 0;
			this.m.RiposteChance = 0;
			this.m.RiposteDamage = 0;
			return;
		}

		local masteryMult = ::Legends.Perks.has(this.m.Vala, ::Legends.Perk.LegendValaChantMastery) ? 1.1 : 1.0;
		local distanceMult = ::Math.maxf(0.0, ::Math.minf(1.0, 1.0 - (0.25 * (this.m.Vala.getTile().getDistanceTo(actor.getTile()) - 1))));

		this.m.WardenDamage = ::Math.round(this.m.Vala.getBravery() * 0.05);
		local braveryFactor = this.m.Vala.getBravery() * masteryMult * distanceMult;
		this.m.Damage = ::Math.max(0, ::Math.floor(braveryFactor * 0.05));
		this.m.RiposteChance = ::Math.min(100, ::Math.round(braveryFactor * 0.4));
		this.m.RiposteDamage = ::Math.min(100, ::Math.round(braveryFactor * 0.3));
	}

	function onDamageReceived(_attacker, _damageHitpoints, _damageArmor) {
		local actor = this.getContainer().getActor();
		if (::Legends.S.isEntityNullOrDead(actor, _attacker) || _attacker.isAlliedWith(actor) || ::Tactical.TurnSequenceBar.isActiveEntity(actor)) {
			return;
		}

		local skillToUse = this.getContainer().getAttackOfOpportunity();
		if (skillToUse != null && ::Math.rand(1, 100) <= this.m.RiposteChance) {
			::Legends.S.delayEvaluationForFollowUp(_attacker, skillToUse);
			::Time.scheduleEvent(::TimeUnit.Virtual, ::Const.Combat.RiposteDelay, function (_skill) {
				if (!::Legends.S.isEntityNullOrDead(actor, _attacker) && _attacker.isPlacedOnMap() && actor.getTile().getDistanceTo(_attacker.getTile()) <= skillToUse.getMaxRange()) {
					this.m.isPerformingPayback = true;
					skillToUse.attackEntity(actor, _attacker);
					this.m.isPerformingPayback = false;
				}
			}.bindenv(this), this);
		}
	}

	function onAnySkillUsed(_skill, _targetEntity, _properties) {
		if (this.m.isPerformingPayback == true) {
			_properties.DamageTotalMult *= this.m.RiposteDamage * 0.01;
		}
	}

	function onUpdate(_properties) {
		this.calculateBonus();
		_properties.DamageTotalMult *= 1.0 + this.m.Damage * 0.01;
	}

	function getActorHoverTooltip(_activeEntity, _stacks = 1) {
		return "[color=%positive%]+" + this.m.Damage + "%[/color] " + ::Legends.Text.inlineIcons("damage_dealt") + ", [color=%positive%]" + this.m.RiposteChance + "%[/color] chance to retaliate against adjacent attackers for [color=%negative%]" + this.m.RiposteDamage + "%[/color] " + ::Legends.Text.inlineIcons("damage_dealt");
	}
});
