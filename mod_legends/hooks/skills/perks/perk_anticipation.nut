::mods_hookExactClass("skills/perks/perk_anticipation", function (o) {
	o.m.Stacks <- 1;

	local create = o.create;
	o.create = function () {
		create();
		this.m.IsHidden = true;
		this.m.Type = ::Const.SkillType.Perk | ::Const.SkillType.StatusEffect;
	}

	o.getDescription <- function () {
		return "Reduce damage taken by [color=%negative%]" + this.getReduction() + "%[/color] for the next [color=%positive%]" + this.m.Stacks + "[/color] hits you take in combat.";
	}

	o.getReduction <- function() {
		return ::Math.min(100, ::Math.max(0, this.getContainer().getActor().getCurrentProperties().RangedDefense));
	}

	o.onAdded <- function () {
		// make this perk work when added to non-player
		if (!::MSU.isKindOf(this.getContainer().getActor(), "player")) {
			this.onCombatStarted();
		}
	}

	o.onUpdate <- function (_properties) {
		if (!::Tactical.isActive()) {
			this.m.Stacks = 0;
		}

		if (this.m.Stacks == 0) {
			this.m.IsHidden = true;
			return;
		}
		this.m.IsHidden = false;
		_properties.DamageReceivedTotalMult *= ::Math.minf(1.0, 1.0 - this.getReduction() * 0.01);
	}

	o.onDamageReceived <- function (_attacker, _damageHitpoints, _damageArmor) {
		this.m.Stacks = ::Math.max(0, this.m.Stacks - 1);
	}

	o.onBeingAttacked = function (_attacker, _skill, _properties) {}

	o.onCombatStarted <- function () {
		this.m.Stacks = ::Math.max(1, ::Math.floor(this.getContainer().getActor().getCurrentProperties().Initiative / 100));
	}

	o.onCombatFinished <- function () {
		this.m.Stacks = 0;
	}

	o.getActorHoverTooltip <- function (_activeEntity, _stacks = 1) {
		return "[color=%negative%]-" +  this.getReduction() + "%[/color] Ranged " + ::Legends.Text.inlineIcons("damage_received");
	}
});
