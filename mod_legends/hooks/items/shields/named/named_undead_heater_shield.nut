::mods_hookExactClass("items/shields/named/named_undead_heater_shield", function (o) {
	o.m.ThreatBonus <- 8;

	o.randomizeValues <- function () {
		this.m.Variants = [1, 2, 3];
		this.m.Variant = this.m.Variants[::Math.rand(0, this.m.Variants.len() - 1)];
		this.updateVariant();
		this.m.Condition = 40;
		this.m.ConditionMax = 40;
		this.m.StaminaModifier = -11;
		this.m.Block = 13;
		this.m.RegularDamage = 15;
		this.m.RegularDamageMax = 30;
		this.m.Value = 1100;
		this.named_shield.randomizeValues();
	}

	o.getTooltip <- function () {
		local tooltip = this.named_shield.getTooltip();
		tooltip.push({
			id = 11,
			type = "text",
			icon = "ui/icons/special.png",
			text = "Reduces the Resolve of any opponent engaged in melee by [color=%negative%]-" + this.m.ThreatBonus + "[/color]"
		});
		return tooltip;
	}

	o.onUpdateProperties <- function (_properties) {
		this.shield.onUpdateProperties(_properties);
		_properties.Threat += this.m.ThreatBonus;
	}
});
