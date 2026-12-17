this.legend_raging_hyena_potion_item <- this.inherit("scripts/items/misc/anatomist/anatomist_potion_item", {
	m = {},

	function create() {
		this.anatomist_potion_item.create();
		this.m.ID = "misc.legend_raging_hyena_potion";
		this.m.Name = "Elixir of Agility";
		this.m.Description = "There aren\'t many animals able to move with such effortlessness and agility as hyenas. Drinking this musky elixir will make you at least two-thirds as swift as them. No refunds!";
		this.m.IconLarge = "";
		this.m.Icon = "consumables/legend_potion_raging_hyena.png";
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
			text = "Tabards, cloaks and helmet vanity layers weigh nothing. This impacts [color=%perk%]Nimble[/color] and [color=%perk%]Lithe[/color]."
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
		::Legends.Effects.grant(_actor, ::Legends.Effect.LegendRagingHyenaPotion);
		return this.anatomist_potion_item.onUse(_actor, _item);
	}
});
