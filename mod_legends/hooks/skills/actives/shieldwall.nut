::mods_hookExactClass("skills/actives/shieldwall", function (o) {
	local create = o.create;
	o.create = function () {
		create();
		this.m.Description = "Raise your shield in a protective stance and grant yourself stack of Shieldwall. Allies using Shieldwall next to each other further increase their protection by overlapping their shields. Bonus will be granted as long as you have at least one stack of Shieldwall";
	}

	o.getTooltip = function () {
		local actor = this.getContainer().getActor();
		local p = actor.getCurrentProperties();
		local mult = 1.0;
		local proficiencyBonus = 0;

		if (p.IsSpecializedInShields) {
			mult *= 1.25;
		}

		if (p.IsProficientWithShieldSkills) {
			proficiencyBonus = 5;
		}

		return [
			{
				id = 1,
				type = "title",
				text = this.getName()
			},
			{
				id = 2,
				type = "description",
				text = this.getDescription()
			},
			{
				id = 3,
				type = "text",
				text = this.getCostString()
			},
			{
				id = 4,
				type = "text",
				icon = "ui/icons/block.png",
				text = "Grants an additional [color=%positive%]+%_block%[/color] Block against attacks",
				param = [
					["_block", ::Math.floor(actor.getItems().getItemAtSlot(::Const.ItemSlot.Offhand).getBlock() * mult + proficiencyBonus)]
				]
			},
			{
				id = 4,
				type = "text",
				icon = "ui/icons/block.png",
				text = "Reduces damage taken by the shield by [color=%positive%]50%[/color]",
			},
			{
				id = 5,
				type = "text",
				icon = "ui/icons/special.png",
				text = "Each use grants a stack of [color=%status%]Shieldwall[/color]"
			},
			{
				id = 6,
				type = "text",
				icon = "ui/icons/special.png",
				text = "Stacks reduce by [color=%negative%]1[/color] on being attacked and at the start of your turn"
			}
		];
	}

	o.isUsable = function () {
		return this.skill.isUsable();
	}

	o.onAfterUpdate = function (_properties) {
		this.m.FatigueCostMult = _properties.IsSpecializedInShields || _properties.IsProficientWithShieldWall || _properties.IsProficientWithShieldSkills ? ::Const.Combat.WeaponSpecFatigueMult : 1.0;
	}

	o.onUse = function (_user, _targetTile) {
		local actor = _targetTile.getEntity();
		local shieldwall = ::Legends.Effects.get(actor, ::Legends.Effect.Shieldwall);
		if (shieldwall == null) {
			::Legends.Effects.grant(actor, ::Legends.Effect.Shieldwall);
		} else {
			shieldwall.m.Stacks++;
		}

		if (!_user.isHiddenToPlayer()) {
			::Tactical.EventLog.log(::Const.UI.getColorizedEntityName(_user) + " uses Shieldwall");
		}
		return true;
	}

});
