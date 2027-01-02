if (!("Items" in ::Legends)) {
	::Legends.Items <- {};
}

::Legends.Items.hasItemFlag <- @(_item, _flag) (_item != null ? _item.getFlags().has(_flag) : false);

::Legends.Items.isWarhoundAllowedIntoBags <- @(_item, _entity) ((_item.getID().find("wardog") == null && _item.getID().find("warhound") == null) || ::Legends.Perks.has(_entity, ::Legends.Perk.LegendPackLeader));

::Legends.Items.extraLootChance <- @(_baseLootAmount = 0) (_baseLootAmount + ("State" in ::Tactical && ::Tactical.State != null && !::Tactical.State.isScenarioMode() && ::Math.rand(1, 100) <= (::World.Assets.getExtraLootChance() + ::World.Assets.m.ProfessionEffect.LegendSkinning) ? 1 : 0));

::Legends.Items.generateRune <- function (_runeArray = [], _bonus = true) {
	local selected = ::Legends.Array.rand(_runeArray);
	local rune = ::new(::Legends.Runes.get(selected).Script);
	rune.setRuneVariant(selected);
	rune.setRuneBonus(_bonus);
	rune.updateRuneSigilToken();
	return rune;
};

::Legends.Items.applyShieldDamageToARegrowingShield <- function (_shield, _damage, _playHitSound = true) {
	local container = _shield.getContainer();
	local actor = container.getActor();
	if (::Legends.Effects.has(actor, ::Legends.Effect.Shieldwall)) {
		_damage = ::Math.max(1, ::Math.ceil(_damage * 0.5));
	}

	if ((::Legends.Effects.has(actor, ::Legends.Effect.LegendRssDurability) && ::Math.rand(0, 100) > _shield.getRuneBonus2()) || !::Legends.Effects.has(actor, ::Legends.Effect.LegendRssDurability)) {
		if (_shield.m.Condition == 0) {
			return;
		}

		if (actor.getCurrentProperties().IsSpecializedInShields) {
			_damage = ::Math.max(1, ::Math.ceil(_damage * 0.5));
		}

		local Condition = ::Math.maxf(0.0, _shield.m.Condition - _damage);
		if (Condition == 0) {
			if (_shield.m.SoundOnDestroyed.len() != 0) {
				::Sound.play(::Legends.Array.rand(_shield.m.SoundOnDestroyed), ::Const.Sound.Volume.Skill, actor.getPos());
			}

			if (_shield.m.Stacks == 0) {
				if (_shield.m.ShieldDecal.len() > 0) {
					local myTile = actor.getTile();
					local candidates = [];

					for (local i = 0; i < ::Const.Direction.COUNT; i++) {
						if (myTile.hasNextTile(i)) {
							local tile = myTile.getNextTile(i);

							if (tile.IsEmpty && !tile.Properties.has("IsItemSpawned") && !tile.IsCorpseSpawned && tile.Level <= myTile.Level + 1) {
								candidates.push(tile);
							}
						}
					}

					if (candidates.len() != 0) {
						local tileToSpawnAt = ::Legends.Array.rand(candidates);
						tileToSpawnAt.spawnDetail(_shield.m.ShieldDecal);
						tileToSpawnAt.Properties.add("IsItemSpawned");
						tileToSpawnAt.Properties.add("IsShieldItemSpawned");
					} else if (!myTile.Properties.has("IsItemSpawned") && !myTile.IsCorpseSpawned) {
						myTile.spawnDetail(_shield.m.ShieldDecal);
						myTile.Properties.add("IsItemSpawned");
						myTile.Properties.add("IsShieldItemSpawned");
					}
				}

				local isPlayer = _shield.m.LastEquippedByFaction == ::Const.Faction.Player || actor != null && !actor.isNull() && ::MSU.isKindOf(actor, "player");
				local isBlacksmithed = isPlayer && !::Tactical.State.isScenarioMode() && (::World.Assets.m.ProfessionEffect.LegendMaterialist > 0) || _shield.isNamed();
				container.unequip(_shield);
				_shield.m.Condition = Condition;

				if (isBlacksmithed) {
					_shield.drop(actor.getTile());
				}
			} else {
				if (_shield.m.SoundOnDestroyed.len() != 0) {
					::Sound.play(::Legends.Array.rand(_shield.m.SoundOnDestroyed), ::Const.Sound.Volume.Skill, actor.getPos());
				}
				_shield.m.Stacks--;
				_shield.setCondition(_shield.getConditionMax());
				actor.setDirty(true);

				if (!actor.isHiddenToPlayer()) {
					::Legends.Skills.spawnIcon("status_effect_79", actor.getTile());
					::Sound.play("sounds/enemies/unhold_regenerate_01.wav", ::Const.Sound.Volume.RacialEffect * 1.25, actor.getPos());
					::Tactical.EventLog.log(::Const.UI.getColorizedEntityName(actor) + "\'s shield regrows to full durability");
				}
			}
		} else {
			_shield.m.Condition = Condition;

			if (_playHitSound && _shield.m.SoundOnHit.len() != 0) {
				::Sound.play(::Legends.Array.rand(_shield.m.SoundOnHit), ::Const.Sound.Volume.Skill, actor.getPos());
				::Sound.play(::Legends.Array.rand(_shield.m.SoundOnDestroyed), ::Const.Sound.Volume.Skill * 0.33, actor.getPos());
			}

			if (_shield.m.ShowOnCharacter) {
				local app = container.getAppearance();

				if (_shield.m.Condition == 0) {
					app.Shield = "";
				} else if (_shield.m.Condition / (_shield.m.ConditionMax * 1.0) <= ::Const.Combat.ShowDamagedShieldThreshold) {
					app.Shield = _shield.m.SpriteDamaged;
				} else {
					app.Shield = _shield.m.Sprite;
				}

				container.updateAppearance();
			}
		}
	}
};

local ItemImagePaths = [];
local items_directory = "gfx/";
foreach (_, directory in ::IO.enumerateFiles(items_directory + "ui/items/")) {
	ItemImagePaths.push(directory.slice(items_directory.len()) + ".png");
}

::Legends.Items.checkForIcon <- function (toAdd, _item) {
	if (_item.getIcon() == "" || _item == "ui/items/" && ItemImagePaths.find(toAdd + _item.getIcon()) == null) {
		// the entity tooltip sends status effects and perks through here too, a skill has no slot
		if (!::isKindOf(_item, "item")) {
			return "ui/icons/special.png";
		}

		local slot = _item.getSlotType();
		if (slot == ::Const.ItemSlot.Body) {
			return "ui/icons/armor_body.png";
		} else if (slot == ::Const.ItemSlot.Head) {
			return "ui/icons/armor_head.png";
		} else {
			return "ui/items/supplies/legend_placeholder.png";
		}
	} else {
		return toAdd + _item.getIcon();
	}
};

::Legends.Items.getItemIconPaths <- function (_item) {
	local paths = [];
	local baseIcon = ::Legends.Items.checkForIcon("ui/items/", _item);
	paths.push(baseIcon);

	local slot = _item.getSlotType();
	if (slot == ::Const.ItemSlot.Body || slot == ::Const.ItemSlot.Head) {
		if (_item.getUpgrades().len() > 0) {
			foreach (u in _item.m.Upgrades) {
				if (u != null && u.getIcon() != "" && u.getIcon().find("rune_sigils") == null) {
					paths.push("ui/items/" + u.getIcon());
				}
			}
		}
	}
	return paths;
};

::Legends.Items.logArmor <- function (_armor) {
	if (!_armor.isEquipped()) {
		return;
	}

	::logWarning("Armor Layering");
	::logWarning("--------------");
	::logWarning("Durability: " + _armor.getArmorMax());
	::logWarning("StaminaMod: " + _armor.getStaminaModifier());

	local upgrade = _armor.getUpgradeIDs();
	local upgText = [];
	local clothText = "\"cloth/" + split(_armor.getID(), ".")[2] + "\", " + _armor.getVariant();

	upgText.push(upgrade[0] == null ? "\"\"" : "\"chain/" + split(upgrade[0], ".")[2] + "\", " + _armor.getUpgradeVariant(0));
	upgText.push(upgrade[1] == null ? "\"\"" : "\"plate/" + split(upgrade[1], ".")[2] + "\", " + _armor.getUpgradeVariant(1));
	upgText.push(upgrade[3] == null ? "\"\"" : "\"cloak/" + split(upgrade[3], ".")[2] + "\", " + _armor.getUpgradeVariant(3));
	upgText.push(upgrade[2] == null ? "\"\"" : "\"tabard/" + split(upgrade[2], ".")[2] + "\", " + _armor.getUpgradeVariant(2));
	upgText.push(upgrade[4] == null ? "\"\"" : "\"armor_upgrades/" + split(upgrade[4], ".")[2] + "\", " + _armor.getUpgradeVariant(4));

	local toPrint = "{" + "\n\tID = \"CHANGEME\"," + "\n\tScript = \"\"," + "\n\tSets = [{" + "\n\t\tCloth = [[1, " + clothText + "]]," + "\n\t\tChain = [[1, " + upgText[0] + "]]," + "\n\t\tPlate = [[1, " + upgText[1] + "]]," + "\n\t\tCloak = [[1, " + upgText[2] + "]]," + "\n\t\tTabard = [[1, " + upgText[3] + "]]," + "\n\t\tAttachments = [[1, " + upgText[4] + "]]," + "\n\t}]" + "\n},";

	::logWarning(toPrint);
};

::Legends.Items.logHelmet <- function (_helmet) {
	if (!_helmet.isEquipped()) {
		return;
	}

	::logWarning("Helmet Layering");
	::logWarning("---------------");
	::logWarning("Durability: " + _helmet.getArmorMax());
	::logWarning("StaminaMod: " + _helmet.getStaminaModifier());

	local upgrade = _helmet.getUpgradeIDs();
	local upgText = [];
	local hoodText = "\"hood/" + split(_helmet.getID(), ".")[2] + "\", " + _helmet.getVariant();

	upgText.push(upgrade[0] == null ? "\"\"" : "\"helm/" + split(upgrade[0], ".")[2] + "\", " + _helmet.getUpgradeVariant(0));
	upgText.push(upgrade[1] == null ? "\"\"" : "\"top/" + split(upgrade[1], ".")[2] + "\", " + _helmet.getUpgradeVariant(1));
	upgText.push(upgrade[2] == null ? "\"\"" : "\"vanity/" + split(upgrade[2], ".")[2] + "\", " + _helmet.getUpgradeVariant(2));

	local toPrint = "{" + "\n\tID = \"CHANGEME\"," + "\n\tScript = \"\"," + "\n\tSets = [{" + "\n\t\tHoods = [[1, " + hoodText + "]]," + "\n\t\tHelms = [[1, " + upgText[0] + "]]," + "\n\t\tTops = [[1, " + upgText[1] + "]]," + "\n\t\tVanity = [[1, " + upgText[2] + "]]," + "\n\t}]" + "\n},";

	::logWarning(toPrint);
};
