::mods_hookExactClass("skills/traits/brute_trait", function(o) {	
	local create = o.create;
	o.create = function () {
		create();
		this.m.Excluded.extend([
			::Legends.Traits.getID(::Legends.Trait.LegendLight)
		]);
	}

	local getTooltip = o.getTooltip;
	o.getTooltip = function () {
		local ret = getTooltip();
		ret.push({
			id = 11,
			type = "text",
			icon = "ui/icons/ranged_skill.png",
			text = "[color=%negative%]-5[/color] Ranged Skill"
		});
		return ret;
	}

	local onUpdate = o.onUpdate;
	o.onUpdate = function (_properties) {
		onUpdate (_properties);
		_properties.RangedSkill -= 5;
		_properties.DamageAgainstMult[this.Const.BodyPart.Head] += 0.15;
	}

	o.onAnySkillUsed = function ( _skill, _targetEntity, _properties ) {}
});
