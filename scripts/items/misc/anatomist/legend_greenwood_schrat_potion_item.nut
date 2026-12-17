this.legend_greenwood_schrat_potion_item <- this.inherit("scripts/items/misc/anatomist/anatomist_potion_item", {
	m = {},

	function create() {
		this.anatomist_potion_item.create();
		this.m.ID = "misc.legend_greenwood_schrat_potion";
		this.m.Name = "Draught of Tenacity";
		this.m.Description = "An oak doesn\'t whine or ask for a bandage when an axe sinks into its bark - it simply stands there and endures. Swallow this potion made of sap to develop a healthy dose of ignorance to make sure worries can wait after the action is over!";
		this.m.IconLarge = "";
		this.m.Icon = "consumables/legend_potion_greenwood_schrat.png";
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
			icon = "ui/icons/immunity.png",
			text = "Grants immunity to the effects of fresh Injuries"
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
		::Legends.Effects.grant(_actor, ::Legends.Effect.LegendGreenwoodSchratPotion);
		return this.anatomist_potion_item.onUse(_actor, _item);
	}
});
