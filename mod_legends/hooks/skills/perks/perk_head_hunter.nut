::mods_hookExactClass("skills/perks/perk_head_hunter", function (o) {
	o.m.HeadHit <- false;
	o.m.NextHead <- false;

	o.create = function () {
		::Legends.Perks.onCreate(this, ::Legends.Perk.HeadHunter);
		this.m.Description = "Huntin' 'eads.";
		this.m.Type = ::Const.SkillType.Perk | ::Const.SkillType.StatusEffect;
		this.m.Order = ::Const.SkillOrder.Perk | ::Const.SkillOrder.Any;
	};

	o.getTooltip <- function () {
		local tooltip = this.skill.getTooltip();
		if (this.m.NextHead) {
			tooltip.push({
				id = 6,
				type = "text",
				icon = "ui/icons/chance_to_hit_head.png",
				text = "Grants [color=%positive%]100%[/color] chance to hit the head on the next strike",
			});
		}
		if (this.m.Stacks > 0) {
			tooltip.push({
				id = 7,
				type = "text",
				icon = "ui/icons/chance_to_hit_head.png",
				text = "Grants [color=%positive%]+%_chance%%[/color] chance to hit the head and Damage on a hit to the head",
				param = [
					["_chance", this.m.Stacks * 5]
				]
			});
		}
		return tooltip;
	};

	o.isHidden <- function () {
		return !this.m.NextHead && this.m.Stacks == 0;
	};

	o.onUpdate = function (_properties) {
		this.m.Stacks = ::Math.min(this.m.Stacks, 5);
		_properties.DamageAgainstMult[::Const.BodyPart.Head] += this.m.Stacks * 0.5;
		_properties.HitChance[::Const.BodyPart.Head] += this.m.NextHead ? 100.0 : this.m.Stacks * 5;
		::Legends.SkillVisuals.show(this.getContainer().getActor(), ::Legends.SkillVisuals.Sprites.Head, "bust_horror", this.m.NextHead);
	};

	o.onTargetHit = function (_skill, _targetEntity, _bodyPart, _damageInflictedHitpoints, _damageInflictedArmor) {};

	o.onBeforeTargetHit <- function (_skill, _targetEntity, _hitInfo) {
		if (_hitInfo.BodyPart == ::Const.BodyPart.Head) {
			if (!this.m.NextHead && this.m.SkillCount != ::Const.SkillCounter) {
				this.m.NextHead = true;
				this.m.SkillCount = ::Const.SkillCounter;
			} else {
				this.m.NextHead = false;
			}
			this.m.HeadHit = true;
			this.getContainer().getActor().setDirty(true);
		} else {
			this.m.HeadHit = false;
		}
	};

	o.onTargetKilled <- function (_targetEntity, _skill) {
		if (this.m.HeadHit) {
			this.m.Stacks += 1;
		}
	};

	o.onCombatFinished = function () {
		this.m.NextHead = false;
		this.m.SkillCount = 0;
		this.m.Stacks = 0;
	};

	o.onCombatStarted = function () {
		this.m.NextHead = false;
		this.m.SkillCount = 0;
		this.m.Stacks = 0;
	};

	o.onAnySkillUsed = function (_skill, _targetEntity, _properties) {
		if (_skill.isAttack() && this.m.NextHead) {
			_properties.HitChanceMult[::Const.BodyPart.Body] = 0.0;
		}
	};

	o.getActorHoverTooltip <- function (_activeEntity, _stacks = 1) {
		return "[color=%positive%]+" + (this.m.Stacks * 5) + "%[/color] " + ::Legends.Text.inlineIcons("chance_to_hit_head") + ", " + ::Legends.Text.inlineIcons("damage_dealt") + "on hits to the head. Guaranteed to hit the head if possible";
	};
});
