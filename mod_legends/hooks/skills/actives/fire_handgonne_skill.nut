::mods_hookExactClass("skills/actives/fire_handgonne_skill", function (o) {
	o.m.AdditionalAccuracy = 10;
	o.m.AdditionalHitChance = -10;

	o.getTooltip = function () {
		local tooltip = this.getDefaultTooltip();
		tooltip.push({
			id = 10,
			type = "text",
			icon = "ui/icons/special.png",
			text = "Can hit up to 6 targets"
		});

		local ammo = this.getAmmo();

		if (ammo > 0) {
			tooltip.push({
				id = 8,
				type = "text",
				icon = "ui/icons/ammo.png",
				text = "Has [color=%positive%]" + ammo + "[/color] shots left"
			});
		} else {
			tooltip.push({
				id = 8,
				type = "text",
				icon = "ui/tooltips/warning.png",
				text = "[color=%negative%]Needs a non-empty powder bag equipped[/color]"
			});
		}

		if (!this.getItem().isLoaded()) {
			tooltip.push({
				id = 9,
				type = "text",
				icon = "ui/tooltips/warning.png",
				text = "[color=%negative%]Must be reloaded before firing again[/color]"
			});
		}

		if (this.getContainer().getActor().isEngagedInMelee() && !this.getContainer().hasPerk(::Legends.Perk.LegendPointBlank)) {
			tooltip.push({
				id = 9,
				type = "text",
				icon = "ui/tooltips/warning.png",
				text = "[color=%negative%]Can not be used because this character is engaged in melee[/color]"
			});
		}

		if (this.getContainer().hasPerk(::Legends.Perk.LegendBallistics)) {
			local s = ::Legends.Perks.get(this, ::Legends.Perk.LegendBallistics);
			tooltip.push({
				id = 6,
				type = "text",
				icon = "ui/tooltips/positive.png",
				text = "Max Range [color=%positive%]+" + s.m.BonusRange + "[/color] from " + s.getName()
			});
		}

		if (this.getContainer().hasPerk(::Legends.Perk.LegendBarrage)) {
			tooltip.push({
				id = 7,
				type = "text",
				icon = "ui/icons/special.png",
				text = "Has a [color=%negative%]100%[/color] chance to Shellshock a target on a hit to the head"
			});
		}

		return tooltip;
	}

	function isUsable() {
		local actor = this.getContainer().getActor();
		return this.skill.isUsable() && this.getItem().isLoaded() && (!actor.getTile().hasZoneOfControlOtherThan(actor.getAlliedFactions()) || this.getContainer().hasPerk(::Legends.Perk.LegendPointBlank));
	}
});
