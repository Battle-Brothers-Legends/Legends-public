::mods_hookNewObject("ui/screens/tooltip/tooltip_events", function (o) {
	function getObituaryStatTooltip(_script) {
		if (_script in ::Legends.Obituary.Tooltip) {
			local data = ::Legends.Obituary.Tooltip[_script];
			return [
				{
					id = 1,
					type = "title",
					text = data[0]
				},
				{
					id = 2,
					type = "description",
					text = typeof data[1] == "function" ? data[1](): data[1]
				}
			];
		}
		return null;
	}

	function buildTooltip(_skill, _description) {
		local tooltip = [
			{
				id = 1,
				type = "title",
				text = _skill.getName()
			},
			{
				id = 2,
				type = "description",
				text = (_description != null) ? _description: _skill.m.Description
			}
		];
		return tooltip;
	}

	local onQueryUIElementTooltipData = o.onQueryUIElementTooltipData;
	o.onQueryUIElementTooltipData = function (_entityId, _script, _elementOwner) {
		local statTooltip = this.getObituaryStatTooltip(_script);
		if (statTooltip != null) {
			return statTooltip;
		}

		if (typeof(_script) != "string" || _script.find("scripts/skills/") == null) {
			return onQueryUIElementTooltipData(_entityId, _script, _elementOwner);
		}

		local skill = ::new(_script);
		if (skill.isType(::Const.SkillType.Background) || skill.isType(::Const.SkillType.PermanentInjury) || skill.isType(::Const.SkillType.TemporaryInjury) || skill.isType(::Const.SkillType.Trait)) {
			return this.buildTooltip(skill, ::String.replace(skill.m.Description, "%", "")); // removes %% and keeps the desc gender neutral after death
		} else if (skill.isType(::Const.SkillType.Perk)) {
			return this.buildTooltip(skill, ::Const.Perks.LookupMap[skill.getID()].Tooltip);
		} else if (skill.isType(::Const.SkillType.Profession)) {
			return this.buildTooltip(skill, ::Legends.Professions.LookupMap[skill.getID()].Tooltip);
		}

		return onQueryUIElementTooltipData(_entityId, _script, _elementOwner);
	};
});
