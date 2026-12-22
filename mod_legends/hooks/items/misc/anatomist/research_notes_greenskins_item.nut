::mods_hookExactClass("items/misc/anatomist/research_notes_greenskins_item", function (o) {
	local getTooltip = o.getTooltip;
	o.getTooltip = function () {
		local tooltip = getTooltip();
		foreach (potion in ::World.Assets.getOrigin().m.LegendAnatomistPotions.filter(@(_, _potion) (_potion.Type == "Greenskins" && !("IsLegendary" in _potion && _potion.IsLegendary)))) {
			tooltip.push({
				id = 15,
				type = "text",
				icon = "ui/icons/special.png",
				text = ::World.Statistics.getFlags().get("is" + potion.Entity + "PotionDiscovered") ? ("" + ::Legends.DefsHelpers.convertToDisplayName(potion.Entity, "") + ": " + ::new("scripts/items/misc/anatomist/legend_" + ::Legends.DefsHelpers.convertToSnakeCase(potion.Entity) + "_potion_item").getName()): ("" + ::Legends.DefsHelpers.convertToDisplayName(potion.Entity, "") + ": " + "???")
			});
		}
		return tooltip;
	}
});
