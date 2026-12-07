::mods_hookExactClass("skills/perks/perk_fast_adaption", function(o) {

	o.isHidden <- function () {
		return this.m.Stacks == 0;
	}

	local onTargetHit = o.onTargetHit;
	o.onTargetHit = function ( _skill, _targetEntity, _bodyPart, _damageInflictedHitpoints, _damageInflictedArmor )
	{
		if (_targetEntity != null && this.isKindOf(_targetEntity, "actor"))
		{
			local actor = this.getContainer().getActor();
			actor.setActionPoints(::Math.min(actor.getActionPointsMax(), actor.getActionPoints() + ::Math.min(3, this.m.Stacks)));
		}

		onTargetHit( _skill, _targetEntity, _bodyPart, _damageInflictedHitpoints, _damageInflictedArmor );
	}

	o.onAnySkillUsed = function ( _skill, _targetEntity, _properties )
	{
		if (this.m.Stacks != 0 && _skill.isAttack())
		{
			local bonus = this.m.Stacks * 10;
			_properties.MeleeSkill += bonus;
			_properties.RangedSkill += bonus;
			if (!_skill.isUsingHitchance())
				return;
			_skill.m.HitChanceBonus += bonus;
		}
	}

	o.getActorHoverTooltip <- function (_activeEntity, _stacks = 1) {
		return "[color=%positive%]+" + (this.m.Stacks * 10) + "%[/color] " + ::Legends.Text.inlineIcons("hitchance");
	}
});
