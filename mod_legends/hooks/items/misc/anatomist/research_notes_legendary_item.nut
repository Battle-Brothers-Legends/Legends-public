::mods_hookExactClass("items/misc/anatomist/research_notes_legendary_item", function (o) {
	local getTooltip = o.getTooltip;
	o.getTooltip = function () {
		local tooltip = getTooltip();
		foreach (potion in ::World.Assets.getOrigin().m.LegendAnatomistPotions.filter(@(_, _potion)(("IsLegendary" in _potion) && _potion.IsLegendary))) {
			if (::World.Statistics.getFlags().get("is" + potion.Entity + "PotionDiscovered")) {
				tooltip.push({
					id = 15,
					type = "text",
					icon = "ui/icons/special.png",
					text = ("" + ::Legends.DefsHelpers.convertToDisplayName(potion.Entity, "") + ": " + ::new("scripts/items/misc/anatomist/legend_" + ::Legends.DefsHelpers.convertToSnakeCase(potion.Entity) + "_potion_item").getName())
				});
			}
		}
		return tooltip;
	}
});
