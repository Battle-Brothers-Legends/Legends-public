::mods_hookExactClass("skills/actives/chop", function (o) {
	o.m.IsHack <- false;
	o.setItem <- function (_item) {
		if (this.m.IsHack) {
			this.m.Name = "Hack";
			this.m.Description = "A powerful hacking attack that bears full force on any target.";
			this.m.KilledString = "Hacked up";
			this.m.Icon = "skills/legend_hack.png";
			this.m.IconDisabled = "skills/legend_hack_bw.png";
			this.m.Overlay = "legend_hack";
			this.m.FatigueCost = 15;
			this.m.DirectDamageMult = 0.4;
			this.m.ChanceDecapitate = 50;
			this.m.ChanceDisembowel = 50;
		}
		this.skill.setItem(_item);
	}

	local onAnySkillUsed = o.onAnySkillUsed;
	o.onAnySkillUsed = function (_skill, _targetEntity, _properties) {
		if (_skill == this && this.m.IsHack) {
			_properties.HitChance[::Const.BodyPart.Head] += 25;
		}
		onAnySkillUsed(_skill, _targetEntity, _properties);
	}
});
