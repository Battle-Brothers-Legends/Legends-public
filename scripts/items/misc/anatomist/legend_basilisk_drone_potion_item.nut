this.legend_basilisk_drone_potion_item <- this.inherit("scripts/items/misc/anatomist/anatomist_potion_item", {
	m = {},

	function create() {
		this.anatomist_potion_item.create();
		this.m.ID = "misc.legend_basilisk_drone_potion";
		this.m.Name = "Elixir of Obsession";
		this.m.Description = "Why hack away at thick chest armor when one well-placed crack to the skull ends the argument immediately? Imbibe this draught and perfect the way of solving problems with a good smack to the head!";
		this.m.IconLarge = "";
		this.m.Icon = "consumables/legend_potion_basilisk_drone.png";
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
			icon = "ui/icons/chance_to_hit_head.png",
			text = "Grants [color=%positive%]+5%[/color] chance to hit the head"
		});
		result.push({
			id = 12,
			type = "text",
			icon = "ui/icons/damage_dealt.png",
			text = "Grants [color=%positive%]+10%[/color] Damage when hitting the head with any weapon"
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
		::Legends.Effects.grant(_actor, ::Legends.Effect.LegendBasiliskDronePotion);
		return this.anatomist_potion_item.onUse(_actor, _item);
	}
});
