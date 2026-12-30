::mods_hookExactClass("items/shields/worn_heater_shield", function (o) {
	o.m.ThreatBonus <- 3;

	local create = o.create;
	o.create = function () {
		create();
		this.m.Variants = [1, 2, 3, 4, 5];
		this.m.Variant = this.m.Variants[::Math.rand(0, this.m.Variants.len() - 1)];
		this.m.Block = 10;
		this.m.RegularDamage = 15;
		this.m.RegularDamageMax = 40;
		this.m.Value = 250;
	};

	o.getTooltip <- function () {
		local tooltip = this.shield.getTooltip();
		tooltip.push({
			id = 12,
			type = "text",
			icon = "ui/icons/special.png",
			text = "[color=%negative%]-" + this.m.ThreatBonus + "[/color] Resolve of any opponent engaged in melee"
		});
		return tooltip;
	};

	o.onUpdateProperties <- function (_properties) {
		this.shield.onUpdateProperties(_properties);
		_properties.Threat += this.m.ThreatBonus;
	};
});
