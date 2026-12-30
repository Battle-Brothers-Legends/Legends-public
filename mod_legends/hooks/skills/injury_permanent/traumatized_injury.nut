::mods_hookExactClass("skills/injury_permanent/traumatized_injury", function (o) {
	o.getTooltip = function () {
		local isDrunkard = ::Legends.Traits.has(this, ::Legends.Trait.Drunkard);
		local resolveMalus = isDrunkard ? 20 : 40;
		local iniMalus = isDrunkard ? 10 : 30;
		local ret = [
			{
				id = 1,
				type = "title",
				text = this.getName()
			},
			{
				id = 2,
				type = "description",
				text = this.getDescription()
			}
		];
		if (::Legends.Effects.has(this, ::Legends.Effect.Drunk)) {
			ret.push({
				id = 16,
				type = "text",
				icon = "ui/icons/special.png",
				text = "This character is intoxicated and is temporarily not affected by this injury."
			});
		} else {
			ret.extend([
				{
					id = 7,
					type = "text",
					icon = "ui/icons/bravery.png",
					text = "[color=%negative%]-%_resolve%%[/color] Resolve",
					param = [["_resolve", resolveMalus]]
				},
				{
					id = 7,
					type = "text",
					icon = "ui/icons/initiative.png",
					text = "[color=%negative%]-%_ini%%[/color] Initiative",
					param = [["_ini", iniMalus]]
				},
				{
					id = 8,
					type = "text",
					icon = "ui/icons/block.png",
					text = "[color=%negative%]-%_ini%%[/color] Block",
					param = [["_ini", iniMalus]]
				},
				{
					id = 16,
					type = "text",
					icon = "ui/icons/special.png",
					text = "Is always content with being in reserve"
				}
			]);
		}

		this.addTooltipHint(ret);
		return ret;
	}

	local onUpdate = o.onUpdate;
	o.onUpdate = function (_properties) {
		if (::Legends.Effects.has(this, ::Legends.Effect.Drunk)) {
			return;
		}
		if (this.getContainer().getActor().getSkills().hasTrait(::Legends.Trait.Drunkard)) {
			_properties.BraveryMult *= 0.8;
			_properties.InitiativeMult *= 0.9;
			_properties.BlockMult *= 0.9;
			_properties.IsContentWithBeingInReserve = true;
		} else {
			onUpdate(_properties);
			_properties.BlockMult *= 0.7;
		}
	}

	o.getActorHoverTooltip <- function (_activeEntity, _stacks = 1) {
		if (::Legends.Effects.has(this, ::Legends.Effect.Drunk)) {
			return null;
		} else {
			local isDrunkard = ::Legends.Traits.has(this, ::Legends.Trait.Drunkard);
			local resolveMalus = isDrunkard ? 20 : 40;
			local iniMalus = isDrunkard ? 10 : 30;
			return "[color=%negative%]-" + iniMalus + "[/color] " + ::Legends.Text.inlineIcons("initiative") + ", [color=%negative%]-" + resolveMalus + "[/color] " + ::Legends.Text.inlineIcons("bravery");
		}
	}
});
