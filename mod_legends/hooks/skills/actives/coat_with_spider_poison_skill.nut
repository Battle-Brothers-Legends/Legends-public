::mods_hookExactClass("skills/actives/coat_with_spider_poison_skill", function (o) {
	local create = o.create;
	o.create = function () {
		create();
		this.m.IsStacking = false;
		this.m.Description = "Coat your weapons and arrowtips with poison. Can not be used while engaged in melee.";
	};

	local getTooltip = o.getTooltip;
	o.getTooltip = function () {
		local ret = getTooltip();
		local stacks = ::Legends.Perks.has(this.getContainer().getActor(), ::Legends.Perk.LegendPoisoner) ? 6 : 4;
		foreach (tooltip in ret) {
			if (tooltip.text.find("The next") != null) {
				tooltip.text = "The next [color=%positive%]%_stacks%[/color] attacks will apply the Poisoned status effect.";
				tooltip.param <- [["_stacks", stacks]];
			}
		}
	};

	o.onAfterUpdate <- function (_properties) {
		if (::Legends.Perks.has(this.getContainer().getActor(), ::Legends.Perk.LegendPrepared) && ::Time.getRound() == 1) {
			this.m.ActionPointCost = 0;
		}
	};

	o.isHidden <- function () {
		return this.getCurrentItem().m.Ammo <= 0;
	};

	o.getCurrentItem <- function () {
		// search for more poison bottles if the one under this.m.Item is empty
		if (this.m.Item.m.Ammo <= 0) {
			local self = this;
			local filledPoisons = this.getContainer().getActor().getItems().getAllItemsAtSlot(::Const.ItemSlot.Bag).filter(@(_, _item) (_item.getID() == self.m.Item.getID() && _item.m.Ammo > 0));
			foreach (item in filledPoisons) {
				this.setItem(item);
				return item;
			}
		}

		return this.m.Item;
	};

	o.isUsable = function () {
		local actor = this.getContainer().getActor();
		return this.skill.isUsable() && !actor.isEngagedInMelee() && this.getCurrentItem().m.Ammo > 0;
	};

	o.onUse = function (_user, _targetTile) {
		local poison = ::Legends.Effects.get(_user, ::Legends.Effect.SpiderPoisonCoat);

		if (poison != null) {
			poison.resetTime();
		} else {
			::Legends.Effects.grant(this.m.Container, ::Legends.Effect.SpiderPoisonCoat);
		}

		this.getCurrentItem().consumeAmmo();

		return true;
	};
});
