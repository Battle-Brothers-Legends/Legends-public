this.legend_rock_unhold_potion_item <- this.inherit("scripts/items/misc/anatomist/anatomist_potion_item", {
	m = {},

	function create() {
		this.anatomist_potion_item.create();
		this.m.ID = "misc.legend_rock_unhold_potion_item"; //tbd fix id
		this.m.Name = "Potion of Imperviousness";
		this.m.Description = "Mountains stand there through wind, rain and those greedy enough to take them on. Imbibing this dense concoction makes you hard as a rock!";
		this.m.IconLarge = "";
		this.m.Icon = "consumables/legend_potion_rock_unhold.png";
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
			icon = "ui/icons/armor_body.png",
			text = "Grants [color=%positive%]+15%[/color] total Body armor"
		});
		result.push({
			id = 12,
			type = "text",
			icon = "ui/icons/armor_head.png",
			text = "Grants [color=%positive%]+15%[/color] total Head armor"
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
		::Sound.play("sounds/bottle_01.wav", this.Const.Sound.Volume.Inventory);
	}

	function onUse(_actor, _item = null) {
		::Legends.Effects.grant(_actor, ::Legends.Effect.LegendRockUnholdPotion);
		return this.anatomist_potion_item.onUse(_actor, _item);
	}
});
