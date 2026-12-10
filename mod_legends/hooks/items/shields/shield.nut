::mods_hookExactClass("items/shields/shield", function (o) {
	o.m.Variants <- [];
	o.m.IsIndestructible <- false;
	o.m.Block <- 10;
	o.m.RegularDamage <- 10;
	o.m.RegularDamageMax <- 25;

	o.getIconOverlay <- function () {
		if (this.isRuned()) {
			return [
				"layers/glow_runed_icon.png"
			];
		}

		return [
			""
		];
	}

	o.getIconLargeOverlay <- function () {
		if (this.isRuned()) {
			return [
				"layers/glow_runed_inventory.png"
			];
		}

		return [
			""
		];
	}

	local getTooltip = o.getTooltip;
	o.getTooltip = function () {
		local result = getTooltip();

		foreach (tooltip in result) {
			if (!tooltip.rawin("id") || !tooltip.rawin("text") || !tooltip.rawin("icon")) {
				continue;
			}

			if (tooltip.id == 7 && tooltip.icon == "ui/icons/fatigue.png") {
				tooltip.text = "Fatigue Weight Penalty [color=%negative%]" + this.m.StaminaModifier + "[/color]";
			}
		}

		if (this.m.Block > 0) {
			result.push({
				id = 5,
				type = "text",
				icon = "ui/icons/block.png",
				text = "Block [color=%positive%]+%_block%[/color]",
				param = [
					["_block", this.m.Block]
				]
			});
		}

		if (this.m.RegularDamage > 0) {
			result.push({
				id = 4,
				type = "text",
				icon = "ui/icons/regular_damage.png",
				text = "Damage of [color=%damage%]%_regularDamage%[/color] - [color=%damage%]%_regularDamageMax%[/color]",
				param = [
					["_regularDamage", this.m.RegularDamage],
					["_regularDamageMax", this.m.RegularDamageMax]
				]
			});
		}

		if (this.isRuned()) {
			result.push({
				id = 20,
				type = "text",
				icon = "ui/icons/special.png",
				text = this.getRuneSigilTooltip()
			});
			result.push({
				id = 21,
				type = "text",
				icon = "ui/icons/special.png",
				text = "When scrapped, rune will be refunded"
			});
		}

		local grantedSkills = this.getGrantedSkills();
		foreach (skill in grantedSkills) {
			result.push({
				id = 23,
				type = "text",
				icon = skill.m.Icon,
				text = skill.getName() + (skill.isActive() ? " (" + skill.m.ActionPointCost + ::Legends.Text.inlineIcons("action_points") + ", " + skill.m.FatigueCost + ::Legends.Text.inlineIcons("fatigue") + ")" : "")
			});
		}

		return result;
	}

	local isDroppedAsLoot = o.isDroppedAsLoot;
	o.isDroppedAsLoot = function () {
		if ("Assets" in ::World && ::World.Assets != null) {
			::World.Assets.m.IsBlacksmithed = ::World.Assets.m.ProfessionEffect.LegendMaterialist > 0; // set this to use in the hook cause its not used otherwise no need to reset
		}
		if (this.item.isDroppedAsLoot() && this.isNamed()) {
			return true;
		}

		return isDroppedAsLoot();
	}

	local applyShieldDamage = o.applyShieldDamage;
	o.applyShieldDamage = function (_damage, _playHitSound = true) {
		local actor = this.getContainer().getActor();
		if (::Legends.Effects.has(actor, ::Legends.Effect.Shieldwall)) {
			_damage = this.Math.max(1, this.Math.ceil(_damage * 0.5));
		}

		if (::Legends.Effects.has(actor, ::Legends.Effect.LegendRssDurability)) {
			if (::Math.rand(0, 100) > this.getRuneBonus2()) {
				applyShieldDamage(_damage, _playHitSound);
			}
		} else {
			applyShieldDamage(_damage, _playHitSound);
		}

		if (this.m.Condition == 0) {
			local isPlayer = actor != null && !actor.isNull() && ::isKindOf(actor.get(), "player");
			if (isPlayer) {
				this.m.LastEquippedByFaction = ::Const.Faction.Player;
			}
			local isBlacksmithed = isPlayer && !::Tactical.State.isScenarioMode() && ::World.Assets.m.ProfessionEffect.LegendMaterialist > 0;

			if ((isBlacksmithed || this.isNamed()) && ::Tactical.State.getStrategicProperties().IsArenaMode) {
				//no longer dropped from vanilla blacksmithed as its based on materialist now
				local tile = actor.getTile();
				tile.Items.push(this);
				tile.IsContainingItems = true;
				this.m.Tile = tile;
				this.onDrop(tile);
			}
		}
	}

	o.updateRuneSigil <- function () {
		if (this.isRuned()) {
			local rune = ::Legends.Runes.get(this.getRuneVariant());
			// remove extra durability when rune is replaced
			if (rune.Effect == ::Legends.Effect.LegendRssDurability) {
				local extraDurability = this.getFlags().getAsInt(rune.Flag);
				this.m.Condition = ::Math.max(1, this.m.Condition - extraDurability);
				this.m.ConditionMax -= extraDurability;
				this.updateAppearance();
			}
		}
		this.item.updateRuneSigil();
	}

	o.getBlock <- function () {
		return this.m.Block;
	}

	local onUpdateProperties = o.onUpdateProperties;
	o.onUpdateProperties = function (_properties) {
		onUpdateProperties(_properties);
		local mult = this.getContainer().getActor().getCurrentProperties().IsSpecializedInShields ? 2 : 1;
		_properties.Block += this.getBlock() * mult;
	}

	o.getGrantedSkills <- function () {
		local skillsGranted = [];
		local dummy = ::World.getTemporaryRoster().create("scripts/entity/tactical/human");
		local dummyItem = ::new(::IO.scriptFilenameByHash(this.ClassNameHash));
		dummyItem.shield.addSkill = function (_skill) {
			_skill.setItem(dummyItem);
			if (!_skill.m.IsHidden) {
				skillsGranted.push(_skill);
			}
		};
		dummyItem.shield.onEquip = @() {
		};
		dummyItem.setContainer(dummy.getItems());
		dummyItem.onEquip();
		::World.getTemporaryRoster().clear();
		return skillsGranted;
	}

	o.onDeserialize = function (_in) {
		this.item.onDeserialize(_in);
		if (!this.isNamed() && this.isRuned()) {
			local rune = ::Legends.Runes.get(this.getRuneVariant());

			if (rune != null && rune.Effect == ::Legends.Effect.LegendRssDurability) {
				this.m.ConditionMax += this.getFlags().getAsInt(rune.Flag);
			}
		}
		this.m.Condition = ::Math.minf(this.m.ConditionMax, this.m.Condition);

		if (this.isRuned()) {
			this.item.updateRuneSigil();
		}
	}
});
