::mods_hookExactClass("items/shields/named/named_buckler_shield", function (o) {
	o.m.PrimaryOffhandAttack <- null;
	o.m.Bonus <- 5;

	local create = o.create;
	o.create <- function () {
		create();
		this.m.Variants = [1];
		this.m.Variant = this.m.Variants[::Math.rand(0, this.m.Variants.len() - 1)];
		this.m.Block = 5;
		this.m.RegularDamageMax = 7;
		this.m.RegularDamageMax = 15;
		this.m.Value = 350;
		this.updateVariant();
	}

	o.randomizeValues <- function () {
		this.m.Block = 5;
		this.m.RegularDamageMax = 7;
		this.m.RegularDamageMax = 15;
		this.named_shield.randomizeValues();
	}

	o.getTooltip <- function () {
		local tooltip = this.named_shield.getTooltip();
		local actor = this.getContainer() != null ? this.getContainer().getActor() : ("State" in ::World && ::World.State != null && ::World.State.isInCharacterScreen() ? ::World.State.m.CharacterScreen.getSelectedActor() : null);
		local bonus = actor != null ? this.getBonus(actor) :  null;
		tooltip.extend([
			{
				id = 11,
				type = "text",
				icon = "ui/icons/melee_defense.png",
				text = "Gain [color=%positive%]5% (" + (bonus != null ? bonus : 0) + ")[/color] of Initiative as Melee Defense"
			},
			{
				id = 12,
				type = "text",
				icon = "ui/icons/ranged_defense.png",
				text = "Gain [color=%positive%]2.5% (" + (bonus != null ? ::Math.round(bonus / 2) : 0) + ")[/color] of Initiative as Ranged Defense"
			},
			{
				id = 13,
				type = "text",
				icon = "ui/icons/block.png",
				text = "Gain [color=%positive%]5% (" + (bonus != null ? bonus : 0) + ")[/color] of Initiative as Block"
			}
		]);
		return tooltip;
	}

	o.getBonus <- @(_actor) ::Math.round(_actor.getInitiative() * 0.01 * this.m.Bonus);

	o.onUpdateProperties <- function (_properties) {
		this.named_shield.onUpdateProperties(_properties);
		local bonus = this.getBonus(this.getContainer().getActor());
		_properties.MeleeDefense += bonus;
		_properties.RangedDefense += ::Math.round(bonus / 2);
		_properties.Block += bonus;
	}

	o.addSkill <- function (_skill) {
		if (_skill.getID() == ::Legends.Actives.getID(::Legends.Active.KnockBack)) {
			::Legends.Actives.grant(this, ::Legends.Active.LegendBucklerBash);
			return;
		}

		this.shield.addSkill(_skill);
	}
});
