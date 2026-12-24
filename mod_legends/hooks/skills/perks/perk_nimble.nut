::mods_hookExactClass("skills/perks/perk_nimble", function (o) {
	o.m.NimbleThreshold <- 15;
	o.m.SteepnessFactor <- 1.23;

	o.getTooltip = function () {
		local tooltip = this.skill.getTooltip();
		tooltip.extend(this.getDynamicTooltip());
		return tooltip;
	}

	o.getDynamicTooltip <- function (_actor = null) {
		local tooltip = [];
		local actor = _actor != null ? _actor : this.getContainer().getActor();

		local fm = ::Math.round(this.getChance(actor) * 100);
		if (fm < 100) {
			tooltip.push({
				id = 6,
				type = "text",
				icon = "ui/icons/damage_received.png",
				text = "Only receive [color=%positive%]%_fm%%[/color] of any damage to hitpoints from attacks",
				param = [["_fm", fm]]
			});
		} else {
			tooltip.push({
				id = 6,
				type = "text",
				icon = "ui/tooltips/warning.png",
				text = "[color=%negative%]This character\'s body and head armor are too heavy as to gain any benefit from being Nimble[/color]"
			});
		}

		return tooltip;
	}

	o.getChance = function (_actor = null) {
		local actor = _actor != null ? _actor : this.getContainer().getActor();
		local fat = 0;

		local body = actor.getItems().getItemAtSlot(::Const.ItemSlot.Body);
		local head = actor.getItems().getItemAtSlot(::Const.ItemSlot.Head);

		if (body != null) {
			fat = fat + body.getStaminaModifier();
		}

		if (head != null) {
			fat = fat + head.getStaminaModifier();
		}

		fat = ::Math.min(0, fat + this.m.NimbleThreshold);
		local ret = ::Math.minf(1.0, 1.0 - 0.6 + ::Math.pow(::Math.abs(fat), this.m.SteepnessFactor) * 0.01);
		return ret;
	}

	o.getActorHoverTooltip <- function (_activeEntity, _stacks = 1) {
		local tooltip = "[color=%negative%]-" + ::Math.round((1.0 - this.getChance()) * 100) + "%[/color] " + ::Legends.Text.inlineIcons("damage_received");
		if (::Legends.Perks.has(this, ::Legends.Perk.Relentless)) {
			tooltip += ", [color=%negative%]-" + ::Math.round((1.0 - this.getArmorReductionMult()) * 100) + "%[/color] " + ::Legends.Text.inlineIcons("armor_damage_received");
		}
		return tooltip;
	}
});
