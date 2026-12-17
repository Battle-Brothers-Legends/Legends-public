this.legend_orc_elite_potion_item <- this.inherit("scripts/items/misc/anatomist/anatomist_potion_item", {
	m = {},

	function create() {
		this.anatomist_potion_item.create();
		this.m.ID = "misc.legend_orc_elite_potion";
		this.m.Name = "Juggernaut's Elixir";
		this.m.Description = "Strapping half a blacksmith's forge to the chest usually slows a man to a crawl, but an Orc Dreadnought is no man. Swallow this potent tincture to turn a lumbering tin can into a swift-striking juggernaut!";
		this.m.IconLarge = "";
		this.m.Icon = "consumables/legend_potion_orc_elite.png";
		this.m.Value = 0;
	}

	function getTooltip() {
		local result = [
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
		result.push({
			id = 66,
			type = "text",
			text = this.getValueString()
		});

		if (this.getIconLarge() != null) {
			result.push({
				id = 3,
				type = "image",
				image = this.getIconLarge(),
				isLarge = true
			});
		} else {
			result.push({
				id = 3,
				type = "image",
				image = this.getIcon()
			});
		}

		result.push({
			id = 11,
			type = "text",
			icon = "ui/icons/fatigue.png",
			text = "The penalty to Maximum Fatigue and Initiative from equipped items in your head, body, mainhand and offhand slots is reduced by [color=%positive%]20%[/color]"
		});
		result.push({
			id = 65,
			type = "text",
			text = "Right-click or drag onto the currently selected character in order to drink. This item will be consumed in the process."
		});
		result.push({
			id = 65,
			type = "hint",
			icon = "ui/tooltips/warning.png",
			text = "Mutates the body, causing sickness"
		});
		return result;
	}

	function playInventorySound(_eventType) {
		this.Sound.play("sounds/bottle_01.wav", this.Const.Sound.Volume.Inventory);
	}

	function onUse(_actor, _item = null) {
		::Legends.Effects.grant(_actor, ::Legends.Effect.LegendOrcBehemothPotion);
		return this.anatomist_potion_item.onUse(_actor, _item);
	}
});
