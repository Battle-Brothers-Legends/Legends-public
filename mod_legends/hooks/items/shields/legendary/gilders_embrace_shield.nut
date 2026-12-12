::mods_hookExactClass("items/shields/legendary/gilders_embrace_shield", function (o) {
	local create = o.create;
	o.create = function () {
		create();
		this.m.Block = 25;
		this.m.RegularDamage = 15;
		this.m.RegularDamageMax = 30;
		this.m.IsIndestructible = true;
	}

	o.getTooltip = function () {
		local tooltip = this.shield.getTooltip();
		foreach (t in tooltip) {
			if (!t.rawin("id") || !t.rawin("text") || !t.rawin("icon")) {
				continue;
			}

			if (t.id == 7 && t.icon == "ui/icons/fatigue.png") {
				t.text = "Fatigue Weight Penalty [color=%negative%]" + this.m.StaminaModifier + "[/color]";
			}
		}
		tooltip.extend([
			{
				id = 8,
				type = "text",
				icon = "ui/icons/special.png",
				text = "Is indestructible"
			},
			{
				id = 8,
				type = "text",
				icon = "ui/icons/special.png",
				text = "Everyone striking this shield receives the \'Dazed\' effect"
			}
		]);
		return tooltip;
	}
});
