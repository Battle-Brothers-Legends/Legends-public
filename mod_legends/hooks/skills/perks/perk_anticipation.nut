::mods_hookExactClass("skills/perks/perk_anticipation", function (o) {
	o.m.Stacks <- 1;

	local create = o.create;
	o.create = function () {
		create();
		this.m.Description = "Reduces damage taken by from incoming attacks.";
		this.m.Type = ::Const.SkillType.Perk | ::Const.SkillType.StatusEffect;
	}

	o.isHidden <- function () {
		return !::Tactical.isActive() || this.m.Stacks == 0;
	}

	o.getTooltip <- function () {
		local tooltip = this.skill.getTooltip();
		tooltip.extend(this.getDynamicTooltip());
		return tooltip;
	}

	o.getDynamicTooltip <- function (_actor = null) {
		return [
			{
				id = 7,
				type = "text",
				icon = "ui/icons/damage_received.png",
				text = "Receive [color=%negative%]" + this.getReduction(_actor) + "%[/color] less Damage for the next [color=%positive%]" + this.m.Stacks + "[/color] hits you take in combat."
			}
		];
	}

	o.getReduction <- function (_actor = null) {
		local actor = _actor != null ? _actor : this.getContainer().getActor();
		return ::Math.min(100, ::Math.max(0, actor.getCurrentProperties().RangedDefense));
	}

	o.onAdded <- function () {
		// make this perk work when added to non-player
		if (!::MSU.isKindOf(this.getContainer().getActor(), "player")) {
			this.onCombatStarted();
		}
	}

	o.onUpdate <- function (_properties) {
		_properties.DamageReceivedTotalMult *= 1.0 - this.getReduction() * 0.01;
	}

	o.onDamageReceived <- function (_attacker, _damageHitpoints, _damageArmor) {
		this.m.Stacks = ::Math.max(0, this.m.Stacks - 1);
	}

	o.onBeingAttacked = function (_attacker, _skill, _properties) {}

	o.onCombatStarted <- function () {
		this.m.Stacks = ::Math.max(1, ::Math.floor(this.getContainer().getActor().getCurrentProperties().Initiative / 100.0));
	}

	o.onCombatFinished <- function () {
		this.m.Stacks = 0;
	}

	o.getActorHoverTooltip <- function (_activeEntity, _stacks = 1) {
		return "[color=%negative%]-" + this.getReduction() + "%[/color] " + ::Legends.Text.inlineIcons("damage_received");
	}
});
