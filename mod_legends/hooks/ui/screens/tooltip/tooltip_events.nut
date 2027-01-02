::mods_hookNewObject("ui/screens/tooltip/tooltip_events", function (o) {
	o.general_queryUIProfessionTooltipData <- function (_entityId, _professionId) {
		local player = ::Tactical.getEntityByID(_entityId);
		local profession = player.getBackground().getProfession(_professionId);

		local vars = [
			["name", player.getNameOnly()],
			["fullname", player.getName()],
			["title", player.getTitle()]
		];
		::Const.LegendMod.extendVarsWithPronouns(vars, player);
		local tooltip = this.buildTextFromTemplate(profession.Tooltip, vars);

		if (profession != null) {
			local ret = [
				{
					id = 1,
					type = "title",
					text = profession.Name
				},
				{
					id = 2,
					type = "description",
					text = tooltip
				}
			];

			local branch = ::Legends.Professions.Branches.getTooltip(player, _professionId);
			local isLocked = ::Legends.Professions.Branches.isLocked(player, ::Legends.Professions.Branches.getDef(_professionId));

			if (!player.hasProfession(_professionId)) {
				local dummy = ::new(profession.Script);
				dummy.setContainer(player.getSkills()); // this ensures dynamic tooltips that call "this.getContainer().getActor()" will work
				ret.extend(dummy.getDynamicTooltip(profession, false));
				ret.extend(branch);

				if (isLocked) {
					return ret; // the hint for it is one of the branch rows
				}

				if (player.getProfessionPointsSpent() >= profession.Unlocks) {
					if (player.getProfessionPoints() == 0) {
						ret.push({
							id = 3,
							type = "hint",
							icon = "ui/icons/icon_locked.png",
							text = "Available, but this character has no profession point to spend"
						});
					}
				} else if (profession.Unlocks - player.getProfessionPointsSpent() > 1) {
					ret.push({
						id = 3,
						type = "hint",
						icon = "ui/icons/icon_locked.png",
						text = "Locked until " + (profession.Unlocks - player.getProfessionPointsSpent()) + " more profession points are spent"
					});
				} else {
					ret.push({
						id = 3,
						type = "hint",
						icon = "ui/icons/icon_locked.png",
						text = "Locked until " + (profession.Unlocks - player.getProfessionPointsSpent()) + " more profession point is spent"
					});
				}
			} else {
				local skill = ::new(profession.Script);
				skill.setContainer(player.getSkills());
				ret.extend(skill.getDynamicTooltip(profession, true));
				ret.extend(branch);
			}

			return ret;
		}

		return null;
	};

	o.tactical_queryUIItemTooltipData = function (_entityId, _itemId, _itemOwner) {
		local entity = ::Tactical.getEntityByID(_entityId);
		local activeEntity = ::Tactical.TurnSequenceBar.getActiveEntity();

		switch (_itemOwner) {
			case "entity":
				if (entity != null) {
					local item = entity.getItems().getItemByInstanceID(_itemId);

					if (item != null) {
						return this.tactical_helper_addHintsToTooltip(activeEntity, entity, item, _itemOwner);
					}
				}

				return null;

			case "ground":
			case "character-screen-inventory-list-module.ground":
				if (entity != null) {
					local item = this.tactical_helper_findGroundItem(entity, _itemId);

					if (item != null) {
						return this.tactical_helper_addHintsToTooltip(activeEntity, entity, item, _itemOwner);
					}
				}

				return null;

			case "stash":
			case "character-screen-inventory-list-module.stash":
				local result = ::Stash.getItemByInstanceID(_itemId);

				if (result != null) {
					return this.tactical_helper_addHintsToTooltip(activeEntity, entity, result.item, _itemOwner);
				}

				return null;

			case "tactical-combat-result-screen.stash":
				local result = ::Stash.getItemByInstanceID(_itemId);

				if (result != null) {
					return this.tactical_helper_addHintsToTooltip(activeEntity, entity, result.item, _itemOwner, true);
				}

				return null;

			case "tactical-combat-result-screen.found-loot":
				local result = ::Tactical.CombatResultLoot.getItemByInstanceID(_itemId);

				if (result != null) {
					return this.tactical_helper_addHintsToTooltip(activeEntity, entity, result.item, _itemOwner, true);
				}

				return null;

			case "paperdoll.remove-armor-layer":
				if (entity == null) {
					return null;
				}

				return entity.getRemoveLayerTooltip(::Const.ItemSlot.Body, _itemId);

			case "paperdoll.remove-helmet-layer":
				if (entity == null) {
					return null;
				}

				return entity.getRemoveLayerTooltip(::Const.ItemSlot.Head, _itemId);

			case "paperdoll.toggle-accessory-visibility":
				if (entity == null) {
					return null;
				}
				return entity.getToggleAccessoryTooltip(::Const.ItemSlot.Accessory, _itemId);
		}

		return null;
	};

	o.tactical_helper_getEntityTooltip = function (_targetedEntity, _activeEntity, _isTileEntity) {
		if (::Tactical.State != null && ::Tactical.State.getCurrentActionState() == ::Const.Tactical.ActionState.SkillSelected) {
			if (_activeEntity != null && this.isKindOf(_targetedEntity, "actor") && _activeEntity.isPlayerControlled() && _targetedEntity != null) {
				local skill = _activeEntity.getSkills().getSkillByID(::Tactical.State.getSelectedSkillID());

				if (skill != null) {
					return this.tactical_helper_addContentTypeToTooltip(_targetedEntity, _targetedEntity.getTooltip(skill), _isTileEntity);
				}
			}

			return null;
		}

		if (this.isKindOf(_targetedEntity, "entity")) {
			return this.tactical_helper_addContentTypeToTooltip(_targetedEntity, _targetedEntity.getTooltip(), _isTileEntity);
		}

		return null;
	};

	o.helper_addCraftsToItemTooltip <- function (_item, _tooltip) {
		if (!::Legends.Mod.ModSettings.getSetting("ShowItemCrafts").getValue()) {
			return;
		}

		if (!("Crafting" in ::World) || ::World.Crafting == null) {
			return;
		}

		local crafts = ::World.Crafting.getCraftsUsingItem(_item.getID());
		if (crafts.len() == 0) {
			return;
		}

		local text = "Used to craft " + crafts.reduce(@(_a, _b) _a + ", " + _b);

		foreach (entry in _tooltip) {
			if ("text" in entry && entry.text == "Can be used to craft items") {
				entry.text = text;
				return;
			}
		}

		_tooltip.push({
			id = 51,
			type = "hint",
			icon = "ui/icons/plus.png",
			text = text
		});
	};

	o.tactical_helper_addHintsToTooltip = function (_activeEntity, _entity, _item, _itemOwner, _ignoreStashLocked = false) {
		local stashLocked = true;

		if (::Stash != null) {
			stashLocked = ::Stash.isLocked();
		}

		local tooltip = [];

		// Compare selected layer with equipped layer if applicable
		if ("State" in ::World && ::World.State != null && ::World.State.isInCharacterScreen() && (::MSU.isKindOf(_item, "legend_armor_upgrade") || ::MSU.isKindOf(_item, "legend_armor")) && _entity != null && _itemOwner == "character-screen-inventory-list-module.stash") {
			local equippedLayer;
			local equippedArmor = _entity.getItems().getItemAtSlot(::Const.ItemSlot.Body);

			if (equippedArmor != null) {
				equippedLayer = equippedArmor.getUpgrade(_item.getType());
			}

			if (equippedArmor != null && ::MSU.isKindOf(_item, "legend_armor")) {

				if (!_item.hasUpgrades()) {
					// Compare base to base
					tooltip.extend(equippedArmor.getBaseCompareTooltip(2));
				} else {
					// Compare set to set
					tooltip.extend(equippedArmor.getCompareTooltip(2));
				}
				_item.applyCompareHints(tooltip, equippedArmor);
				tooltip.top().divider <- "bottom";
			} else if (equippedLayer != null && ::MSU.isKindOf(_item, "legend_armor_upgrade")) {
				tooltip.extend(equippedLayer.getCompareTooltip(2));
				_item.applyCompareHints(tooltip, equippedLayer);
				tooltip.top().divider <- "bottom";
			}
		}

		if (::Legends.Mod.ModSettings.getSetting("ShowItemTradeHistory").getValue() && _item.getOriginSettlementID() > 0) {
			if (_item.getTradeHistorySettlementIDs().len() == 0) {
				tooltip.push({
					id = 50,
					type = "hint",
					icon = "ui/icons/settlement_tier_icon.png",
					text = "Produced in " + ::Legends.Text.highlightForLightBackground(_item.getOriginSettlement().getName()),
					divider = "bottom",
				});
			} else if (_item.getTradeHistorySettlementIDs().len() == 1) {
				tooltip.push({
					id = 50,
					type = "hint",
					icon = "ui/icons/settlement_tier_icon.png",
					text = ::Const.UI.getColorized("Imported", ::Const.UI.Color.NegativeValue) + " from " + ::Legends.Text.highlightForLightBackground(_item.getOriginSettlement().getName()) + " to " + ::Legends.Text.highlightForLightBackground(_item.getTradeHistorySettlements()[0].getName()),
					divider = "bottom",
				});
			} else if (_item.getTradeHistorySettlementIDs().len() > 1) {
				local arr = _item.getTradeHistorySettlements().map(function (s) {
					return s.getName();
				});
				local slice = arr.slice(0, arr.len() - 1);
				tooltip.push({
					id = 50,
					type = "hint",
					icon = "ui/icons/settlement_tier_icon.png",
					text = ::Const.UI.getColorized("Imported", ::Const.UI.Color.NegativeValue) + " from " + ::Legends.Text.highlightForLightBackground(_item.getOriginSettlement().getName()) + " to " + ::Legends.Text.highlightForLightBackground(arr[arr.len() - 1]) + " via " + ::Const.LegendMod.Language.arrayToText(slice, "and"),
					divider = "bottom",
				});
			} else {
				::logError("Something wrong with Trade History");
			}
		}

		tooltip.extend(_item.getTooltip());
		this.helper_addCraftsToItemTooltip(_item, tooltip);

		if (stashLocked == true && _ignoreStashLocked == false) {
			if (_item.isChangeableInBattle() == false) {
				tooltip.push({
					id = 1,
					type = "hint",
					icon = "ui/icons/icon_locked.png",
					text = ::Const.Strings.Tooltip.Tactical.Hint_CannotChangeItemInCombat
				});
				return tooltip;
			}

			if (_activeEntity == null || _entity != null && _activeEntity != null && _entity.getID() != _activeEntity.getID()) {
				tooltip.push({
					id = 1,
					type = "hint",
					icon = "ui/icons/icon_locked.png",
					text = ::Const.Strings.Tooltip.Tactical.Hint_OnlyActiveCharacterCanChangeItemsInCombat
				});
				return tooltip;
			}

			if (_activeEntity != null && _activeEntity.getItems().isActionAffordable([_item]) == false) {
				tooltip.push({
					id = 1,
					type = "hint",
					icon = "ui/tooltips/warning.png",
					text = "Not enough Action Points to change items ([b][color=%negative%]" + _activeEntity.getItems().getActionCost([_item]) + "[/color][/b] required)"
				});
				return tooltip;
			}
		}

		switch (_itemOwner) {
			case "entity":
				if (_item.getCurrentSlotType() == ::Const.ItemSlot.Mainhand && _item.getContainer().canDualWield(_entity, _item)) {
					tooltip.push({
						id = 1,
						type = "hint",
						icon = "ui/icons/mouse_right_button_shift.png",
						text = "Equip item in offhand"
					});
				} else if (_item.getCurrentSlotType() == ::Const.ItemSlot.Offhand && _item.getSlotType() == ::Const.ItemSlot.Mainhand) {
					tooltip.push({
						id = 1,
						type = "hint",
						icon = "ui/icons/mouse_right_button_shift.png",
						text = "Equip item in mainhand"
					});
				}
				if (_item.getCurrentSlotType() == ::Const.ItemSlot.Bag && _item.getSlotType() != ::Const.ItemSlot.None) {
					if (stashLocked == true) {
						if (_item.getSlotType() != ::Const.ItemSlot.Bag && (_entity.getItems().getItemAtSlot(_item.getSlotType()) == null || _entity.getItems().getItemAtSlot(_item.getSlotType()) == "-1" || _entity.getItems().getItemAtSlot(_item.getSlotType()).isAllowedInBag())) {
							tooltip.push({
								id = 1,
								type = "hint",
								icon = "ui/icons/mouse_right_button.png",
								text = "Equip item ([b][color=%positive%]" + _activeEntity.getItems().getActionCost([_item, _entity.getItems().getItemAtSlot(_item.getSlotType()), _entity.getItems().getItemAtSlot(_item.getBlockedSlotType())]) + "[/color][/b] AP)"
							});
						}

						tooltip.push({
							id = 2,
							type = "hint",
							icon = "ui/icons/mouse_right_button_ctrl.png",
							text = "Drop item on ground ([b][color=%positive%]" + _activeEntity.getItems().getActionCost([_item]) + "[/color][/b] AP)"
						});
					} else {
						if (_item.getSlotType() != ::Const.ItemSlot.Bag && (_entity.getItems().getItemAtSlot(_item.getSlotType()) == null || _entity.getItems().getItemAtSlot(_item.getSlotType()) == "-1" || _entity.getItems().getItemAtSlot(_item.getSlotType()).isAllowedInBag())) {
							tooltip.push({
								id = 1,
								type = "hint",
								icon = "ui/icons/mouse_right_button.png",
								text = "Equip item"
							});

							if (_item.getSlotType() == ::Const.ItemSlot.Mainhand && _item.getBlockedSlotType() == null && !_entity.getItems().hasBlockedSlot(::Const.ItemSlot.Offhand) && _entity.getItems().canDualWield(_entity, _item)) {
								tooltip.push({
									id = 1,
									type = "hint",
									icon = "ui/icons/mouse_right_button_shift.png",
									text = "Equip item in offhand"
								});
							}
						}

						tooltip.push({
							id = 2,
							type = "hint",
							icon = "ui/icons/mouse_right_button_ctrl.png",
							text = "Place item in stash"
						});
					}
				} else if (stashLocked == true) {
					if (_item.isChangeableInBattle() && _item.isAllowedInBag() && _entity.getItems().hasEmptySlot(::Const.ItemSlot.Bag) && ::Legends.Items.isWarhoundAllowedIntoBags(_item, _entity)) {
						tooltip.push({
							id = 1,
							type = "hint",
							icon = "ui/icons/mouse_right_button.png",
							text = "Place item in bag ([b][color=%positive%]" + _activeEntity.getItems().getActionCost([_item]) + "[/color][/b] AP)"
						});
					}

					tooltip.push({
						id = 2,
						type = "hint",
						icon = "ui/icons/mouse_right_button_ctrl.png",
						text = "Drop item on ground ([b][color=%positive%]" + _activeEntity.getItems().getActionCost([_item]) + "[/color][/b] AP)"
					});
				} else {
					if (_item.isChangeableInBattle() && _item.isAllowedInBag() && _entity.getItems().hasEmptySlot(::Const.ItemSlot.Bag) && ::Legends.Items.isWarhoundAllowedIntoBags(_item, _entity)) {
						tooltip.push({
							id = 1,
							type = "hint",
							icon = "ui/icons/mouse_right_button.png",
							text = "Place item in bag"
						});
					}

					tooltip.push({
						id = 2,
						type = "hint",
						icon = "ui/icons/mouse_right_button_ctrl.png",
						text = "Place item in stash"
					});
				}

				break;

			case "ground":
			case "character-screen-inventory-list-module.ground":
				if (_item.isChangeableInBattle()) {
					if (_item.getSlotType() != ::Const.ItemSlot.None) {
						tooltip.push({
							id = 1,
							type = "hint",
							icon = "ui/icons/mouse_right_button.png",
							text = "Equip item ([b][color=%positive%]" + _activeEntity.getItems().getActionCost([_item, _entity.getItems().getItemAtSlot(_item.getSlotType()), _entity.getItems().getItemAtSlot(_item.getBlockedSlotType())]) + "[/color][/b] AP)"
						});
					}

					if (_item.isAllowedInBag() && _entity.getItems().hasEmptySlot(::Const.ItemSlot.Bag) && ::Legends.Items.isWarhoundAllowedIntoBags(_item, _entity)) {
						tooltip.push({
							id = 2,
							type = "hint",
							icon = "ui/icons/mouse_right_button_ctrl.png",
							text = "Place item in bag ([b][color=%positive%]" + _activeEntity.getItems().getActionCost([_item]) + "[/color][/b] AP)"
						});
					}
				}

				break;

			case "stash":
			case "character-screen-inventory-list-module.stash":
				if (_item.isUsable()) {
					if (_item.getID().find("inscription") == null && !_item.isItemType(::Const.Items.ItemType.Armor) && !_item.isItemType(::Const.Items.ItemType.Helmet) && !_item.isItemType(::Const.Items.ItemType.Named)) {
						tooltip.push({
							id = 1,
							type = "hint",
							icon = "ui/icons/mouse_right_button.png",
							text = "Use item"
						});
					}
				} else if (_item.getSlotType() != ::Const.ItemSlot.None && _item.getSlotType() != ::Const.ItemSlot.Bag) {
					tooltip.push({
						id = 1,
						type = "hint",
						icon = "ui/icons/mouse_right_button.png",
						text = "Equip item"
					});

					if (_item.getSlotType() == ::Const.ItemSlot.Mainhand && _item.getBlockedSlotType() == null && _entity != null && !_entity.getItems().hasBlockedSlot(::Const.ItemSlot.Offhand) && _entity.getItems().canDualWield(_entity, _item)) {
						tooltip.push({
							id = 1,
							type = "hint",
							icon = "ui/icons/mouse_right_button_shift.png",
							text = "Equip item in offhand"
						});
					}
				}

				if (::MSU.isKindOf(_item, "legend_armor_upgrade") && _item.getArmor() == null) {
					tooltip.push({
						id = 70,
						type = "hint",
						icon = "ui/icons/mouse_right_button.png",
						text = "Right-click or left-click and drag onto the armor of the currently selected character to attach."
					});
					tooltip.push({
						id = 71,
						type = "hint",
						icon = "ui/icons/mouse_left_button_shift.png",
						text = "Hold Shift and drag onto an armor in the stash to attach."
					});
				}

				if (_item.isChangeableInBattle() == true && _item.isAllowedInBag() && _entity != null && _entity.getItems().hasEmptySlot(::Const.ItemSlot.Bag) && ::Legends.Items.isWarhoundAllowedIntoBags(_item, _entity)) {
					tooltip.push({
						id = 2,
						type = "hint",
						icon = "ui/icons/mouse_right_button_ctrl.png",
						text = "Place item in bag"
					});
				}

				local slot = _item.getSlotType();
				if (_item.getRepair() >= _item.getRepairMax() && (slot == ::Const.ItemSlot.Body || slot == ::Const.ItemSlot.Head || slot == ::Const.ItemSlot.Mainhand || slot == ::Const.ItemSlot.Offhand) && !_item.isItemType(::Const.Items.ItemType.Net)) {
					tooltip.push({
						id = 3,
						type = "hint",
						icon = "ui/icons/mouse_right_button_alt.png",
						text = "Set item to be salvaged"
					});
				} else if (_item.getRepair() < _item.getRepairMax()) {
					local text = "Set item to be repaired";

					if (_item.isToBeRepaired()) {
						text = "Set item to be salvaged";
					} else if (_item.isToBeSalvaged()) {
						text = "Set item to not be salvaged or repaired";
					}

					tooltip.push({
						id = 3,
						type = "hint",
						icon = "ui/icons/mouse_right_button_alt.png",
						text = text
					});
				}

				if (::Legends.Inventory.getCompositeAutomationState(_item) == 4) {
					tooltip.push({
						id = 4,
						type = "hint",
						icon = "ui/icons/mouse_right_button_alt_ctrl.png",
						text = "Clear the automation mark"
					});
				} else if (::Legends.Inventory.getCompositeAutomationState(_item) == 3) {
					if (_item.canBeSalvaged()) {
						tooltip.push({
							id = 4,
							type = "hint",
							icon = "ui/icons/mouse_right_button_alt_ctrl.png",
							text = "Mark for autosalvage"
						});
					} else {
						tooltip.push({
							id = 4,
							type = "hint",
							icon = "ui/icons/mouse_right_button_alt_ctrl.png",
							text = "Clear the automation mark"
						});
					}
				} else if (::Legends.Inventory.getCompositeAutomationState(_item) == 2) {
					if ((_item.getConditionMax() <= 1 && !::isKindOf(_item, "legend_helmet_upgrade") && !::isKindOf(_item, "legend_armor_upgrade") && !_item.canBeSalvaged())) {
						tooltip.push({
							id = 4,
							type = "hint",
							icon = "ui/icons/mouse_right_button_alt_ctrl.png",
							text = "Clear the automation mark"
						});
					} else if (!(_item.getConditionMax() <= 1 && !::isKindOf(_item, "legend_helmet_upgrade") && !::isKindOf(_item, "legend_armor_upgrade"))) {
						tooltip.push({
							id = 4,
							type = "hint",
							icon = "ui/icons/mouse_right_button_alt_ctrl.png",
							text = "Mark for autorepair"
						});
					} else {
						tooltip.push({
							id = 4,
							type = "hint",
							icon = "ui/icons/mouse_right_button_alt_ctrl.png",
							text = "Mark for autosalvage"
						});
					}
				} else if (::Legends.Inventory.getCompositeAutomationState(_item) == 1) {
					if ((_item.getConditionMax() <= 1 && !::isKindOf(_item, "legend_helmet_upgrade") && !::isKindOf(_item, "legend_armor_upgrade") && !_item.canBeSalvaged())) {
						tooltip.push({
							id = 4,
							type = "hint",
							icon = "ui/icons/mouse_right_button_alt_ctrl.png",
							text = "Clear the automation mark"
						});
					} else if (!(_item.getConditionMax() <= 1 && !::isKindOf(_item, "legend_helmet_upgrade") && !::isKindOf(_item, "legend_armor_upgrade"))) {
						tooltip.push({
							id = 4,
							type = "hint",
							icon = "ui/icons/mouse_right_button_alt_ctrl.png",
							text = "Mark for autorepair and sale"
						});
					} else {
						tooltip.push({
							id = 4,
							type = "hint",
							icon = "ui/icons/mouse_right_button_alt_ctrl.png",
							text = "Mark for autosalvage"
						});
					}
				} else {
					tooltip.push({
						id = 4,
						type = "hint",
						icon = "ui/icons/mouse_right_button_alt_ctrl.png",
						text = "Mark for sale"
					});
				}

				break;

			case "tactical-combat-result-screen.stash":
				tooltip.push({
					id = 1,
					type = "hint",
					icon = "ui/icons/mouse_right_button.png",
					text = "Drop item on the ground"
				});
				break;

			case "tactical-combat-result-screen.found-loot":
				if (::Stash.hasEmptySlot()) {
					tooltip.push({
						id = 1,
						type = "hint",
						icon = "ui/icons/mouse_right_button.png",
						text = "Put item into stash"
					});
				} else {
					tooltip.push({
						id = 1,
						type = "hint",
						icon = "ui/tooltips/warning.png",
						text = "Stash is full"
					});
				}

				break;

			case "camp-screen-repair-dialog-module.stash":
			case "camp-screen-workshop-dialog-module.stash":
			case "world-town-screen-shop-dialog-module.stash":
				tooltip.push({
					id = 1,
					type = "hint",
					icon = "ui/icons/mouse_right_button.png",
					text = "Sell item for [img]gfx/ui/tooltips/money.png[/img]" + _item.getSellPrice()
				});

				if (::World.State.getCurrentTown() != null && ::World.State.getCurrentTown().getCurrentBuilding() != null && ::World.State.getCurrentTown().getCurrentBuilding().isRepairOffered() && _item.getRepairMax() > 1 && _item.getRepair() < _item.getRepairMax()) {
					local price = (_item.getRepairMax() - _item.getRepair()) * ::Const.World.Assets.CostToRepairPerPoint;
					local value = _item.getRawValue() * (1.0 - _item.getRepair() / _item.getRepairMax()) * 0.2 * ::World.State.getCurrentTown().getPriceMult() * ::Const.Difficulty.SellPriceMult[::World.Assets.getEconomicDifficulty()];
					price = ::Math.max(price, value);

					if (::World.Assets.getMoney() >= price) {
						tooltip.push({
							id = 3,
							type = "hint",
							icon = "ui/icons/mouse_right_button_alt.png",
							text = "Pay [img]gfx/ui/tooltips/money.png[/img]" + price + " to have it repaired"
						});
					} else {
						tooltip.push({
							id = 3,
							type = "hint",
							icon = "ui/tooltips/warning.png",
							text = "Not enough crowns to pay for repairs!"
						});
					}
				}

				break;

			case "camp-screen-repair-dialog-module.shop":
			case "camp-screen-workshop-dialog-module.shop":
			case "world-town-screen-shop-dialog-module.shop":
				if (::Stash.hasEmptySlot()) {
					tooltip.push({
						id = 1,
						type = "hint",
						icon = "ui/icons/mouse_right_button.png",
						text = "Buy item for [img]gfx/ui/tooltips/money.png[/img]" + _item.getBuyPrice()
					});
				} else {
					tooltip.push({
						id = 1,
						type = "hint",
						icon = "ui/tooltips/warning.png",
						text = "Stash is full"
					});
				}

				break;
		}

		return tooltip;
	};

	local strategic_queryTileTooltipData = o.strategic_queryTileTooltipData;
	o.strategic_queryTileTooltipData = function () {
		::World.Assets.m.IsShowingExtendedFootprints = ::World.Assets.m.ProfessionEffect.LegendLookout > 0; // no need to reset as its the only thing determining that
		return strategic_queryTileTooltipData();
	};

	o.strategic_queryUIItemTooltipData = function (_entityId, _itemId, _itemOwner) {
		local entity = _entityId != null ? ::Tactical.getEntityByID(_entityId) : null;

		switch (_itemOwner) {
			case "entity":
				if (entity != null) {
					local item = entity.getItems().getItemByInstanceID(_itemId);

					if (item != null) {
						return this.tactical_helper_addHintsToTooltip(null, entity, item, _itemOwner);
					}
				}

				return null;

			case "ground":
			case "character-screen-inventory-list-module.ground":
				if (entity != null) {
					local item = this.tactical_helper_findGroundItem(entity, _itemId);

					if (item != null) {
						return this.tactical_helper_addHintsToTooltip(null, entity, item, _itemOwner);
					}
				}

				return null;

			case "stash":
			case "character-screen-inventory-list-module.stash":
				local result = ::Stash.getItemByInstanceID(_itemId);

				if (result != null) {
					if (entity == null) {
						try {
							local broID = ::World.State.m.CharacterScreen.m.SelectedBrotherID;
							if (broID != null) {
								entity = ::Tactical.getEntityByID(broID);
							}
						} catch (_e) {
						}
					}
					return this.tactical_helper_addHintsToTooltip(null, entity, result.item, _itemOwner);
				}

				return null;

			case "craft":
				return ::World.Crafting.getBlueprint(_itemId).getTooltip();

			case "blueprint":
				return ::World.Crafting.getBlueprint(_entityId).getTooltipForComponent(_itemId);

			case "blueprintskill":
				return ::World.Crafting.getBlueprint(_entityId).getTooltipForSkill(_itemId);

			case "world-town-screen-shop-dialog-module.stash":
				local result = ::Stash.getItemByInstanceID(_itemId);

				if (result != null) {
					return this.tactical_helper_addHintsToTooltip(null, entity, result.item, _itemOwner, true);
				}

				return null;

			case "world-town-screen-shop-dialog-module.shop":
				local stash = ::World.State.getTownScreen().getShopDialogModule().getShop().getStash();

				if (stash != null) {
					local result = stash.getItemByInstanceID(_itemId);

					if (result != null) {
						return this.tactical_helper_addHintsToTooltip(null, entity, result.item, _itemOwner, true);
					}
				}

				return null;

			case "paperdoll.remove-armor-layer":
				if (entity == null) {
					return null;
				}

				return entity.getRemoveLayerTooltip(::Const.ItemSlot.Body, _itemId);

			case "paperdoll.remove-helmet-layer":
				if (entity == null) {
					return null;
				}

				return entity.getRemoveLayerTooltip(::Const.ItemSlot.Head, _itemId);

			case "paperdoll.toggle-accessory-visibility":
				if (entity == null) {
					return null;
				}
				return entity.getToggleAccessoryTooltip(::Const.ItemSlot.Accessory, _itemId);
		}

		return null;
	};

	o.general_queryUIPerkTooltipData = function (_entityId, _perkId) {
		local player = ::Tactical.getEntityByID(_entityId);
		local perk = player.getBackground().getPerk(_perkId);

		local vars = [
			["name", player.getNameOnly()],
			["fullname", player.getName()],
			["title", player.getTitle()]
		];
		::Const.LegendMod.extendVarsWithPronouns(vars, player);
		local tooltip = this.buildTextFromTemplate(perk.Tooltip, vars);

		if (perk != null) {
			local ret = [
				{
					id = 1,
					type = "title",
					text = perk.Name
				},
				{
					id = 2,
					type = "description",
					text = tooltip
				}
			];

			local perkScript = ::new(perk.Script);
			if ("getDynamicTooltip" in perkScript) {
				ret.extend(perkScript.getDynamicTooltip(player));
			}

			if (!player.hasPerk(_perkId)) {

				if (player.getPerkPointsSpent() >= perk.Unlocks) {
					if (player.getPerkPoints() == 0) {
						ret.push({
							id = 3,
							type = "hint",
							icon = "ui/icons/icon_locked.png",
							text = "Available, but this character has no perk point to spend"
						});
					}
				} else if (perk.Unlocks - player.getPerkPointsSpent() > 1) {
					ret.push({
						id = 3,
						type = "hint",
						icon = "ui/icons/icon_locked.png",
						text = "Locked until " + (perk.Unlocks - player.getPerkPointsSpent()) + " more perk points are spent"
					});
				} else {
					ret.push({
						id = 3,
						type = "hint",
						icon = "ui/icons/icon_locked.png",
						text = "Locked until " + (perk.Unlocks - player.getPerkPointsSpent()) + " more perk point is spent"
					});
				}
			}
			return ret;
		}

		return null;
	};

	local general_queryUIElementTooltipData = o.general_queryUIElementTooltipData;
	o.general_queryUIElementTooltipData = function (_entityId, _elementId, _elementOwner) {
		local entity;

		if (_entityId != null) {
			entity = ::Tactical.getEntityByID(_entityId);
		}

		local selectedEntity = ::Tactical.isActive() && ::Tactical.TurnSequenceBar != null ? ::Tactical.TurnSequenceBar.getActiveEntity() : (("State" in ::World && ::World.State != null && ::World.State.isInCharacterScreen()) ? ::World.State.m.CharacterScreen.getSelectedActor() : null);
		local b, c;
		if (selectedEntity != null) {
			b = selectedEntity.getBaseProperties();
			c = selectedEntity.getCurrentProperties();
		}

		switch (_elementId) {
			case "CharacterName":
				local ret = [
					{
						id = 1,
						type = "title",
						text = entity.getName()
					}
				];
				return ret;

			case "CharacterNameAndTitles":
				local ret = [
					{
						id = 1,
						type = "title",
						text = entity.getName()
					}
				];

				if ("getProperties" in entity) {
					foreach (p in entity.getProperties()) {
						local s = ::World.getEntityByID(p);
						ret.push({
							id = 2,
							type = "text",
							text = "Lord of " + s.getName()
						});
					}
				}

				if ("getTitles" in entity) {
					foreach (s in entity.getTitles()) {
						ret.push({
							id = 3,
							type = "text",
							text = s
						});
					}
				}

				return ret;

			case "assets.Money":
				local money = ::World.Assets.getMoney();
				local dailyMoney = 0;
				local haggleMult = 0.0;
				local brolist = [];
				haggleMult += ::World.Assets.m.ProfessionEffect.LegendConvincingProposals * 100;
				foreach (bro in ::World.getPlayerRoster().getAll()) {
					local L = [];
					dailyMoney = dailyMoney + bro.getDailyCost();

					local L = [
						bro.getDailyCost(),
						bro.getName(),
						bro.getBackground().getNameOnly()
					];
					local bm = ::Math.floor(bro.getHaggleModifier() * 10000.0) / 100;

					if (bm > 0) {
						haggleMult = haggleMult + bm;
						L[2] = L[2] + " [color=%positive%]" + bm + "%[/color] Haggling";
					}

					brolist.push(L);
				}

				local time = ::Math.floor(money / ::Math.max(1, dailyMoney));
				local ret = [];

				if (dailyMoney == 0) {
					return [
						{
							id = 1,
							type = "title",
							text = "Crowns"
						},
						{
							id = 2,
							type = "description",
							text = "The amount of coin your mercenary company has. Used to pay every mercenary daily at noon, as well as to hire new people and purchase equipment.\n\nYou currently don\'t pay anyone."
						}
					];
				} else if (time >= 1.0 && money > 0) {
					ret = [
						{
							id = 1,
							type = "title",
							text = "Crowns"
						},
						{
							id = 2,
							type = "description",
							text = "The amount of coin your mercenary company has. Used to pay every mercenary daily at noon, as well as to hire new people and purchase equipment.\n\nYou pay out [color=%negative%]" + dailyMoney + "[/color] crowns per day. Your [color=%positive%]" + money + "[/color] crowns will last you for [color=%positive%]" + time + "[/color] more days."
						}
					];
				} else {
					ret = [
						{
							id = 1,
							type = "title",
							text = "Crowns"
						},
						{
							id = 2,
							type = "description",
							text = "The amount of coin your mercenary company has. Used to pay every mercenary daily, as well as to hire new people and purchase equipment.\n\nYou pay out [color=%positive%]" + dailyMoney + "[/color] crowns per day.\n\n[color=%negative%]You have no more crowns to pay your fighters with! Earn some crowns fast or let some people go before they desert you one by one.[/color]"
						}
					];
				}

				local id = 4;
				local sortfn = function (first, second) {
					if (first[0] == second[0]) {
						return 0;
					}

					if (first[0] > second[0]) {
						return -1;
					}

					return 1;
				};
				brolist.sort(sortfn);

				foreach (bro in brolist) {
					ret.push({
						id = id,
						type = "hint",
						icon = "ui/tooltips/money.png",
						text = "[color=%negative%]" + bro[0] + "[/color] " + bro[1] + " (" + bro[2] + ")"
					});
					id = ++id;
				}

				ret.push({
					id = id,
					type = "text",
					icon = "ui/icons/asset_moral_reputation.png",
					text = "[color=%positive%]+" + haggleMult + "[/color]% Haggling Multiplier"
				});
				id = ++id;
				return ret;

			case "assets.InitialMoney":
				return [
					{
						id = 1,
						type = "title",
						text = "Hiring Fee"
					},
					{
						id = 2,
						type = "description",
						text = "The hiring fee will be paid immediately on hiring a mercenary for signing up and proving you can back up your words with coin."
					}
				];

			case "assets.Fee":
				return [
					{
						id = 1,
						type = "title",
						text = "Up Front Costs"
					},
					{
						id = 2,
						type = "description",
						text = "This fee will have to be paid up front for services to be rendered."
					}
				];

			case "assets.TryoutMoney":
				return [
					{
						id = 1,
						type = "title",
						text = "Tryout Fee"
					},
					{
						id = 2,
						type = "description",
						text = "This fee will be paid immediately on giving this recruit a proper inspection to reveal their character traits, if any."
					}
				];

			case "assets.DailyMoney":
				return [
					{
						id = 1,
						type = "title",
						text = "Daily Wage"
					},
					{
						id = 2,
						type = "description",
						text = "The daily wage will be paid every single day as payment for serving under your command. The wage is increased automatically by a cumulative 10% per level until the 11th, and then 3% afterwards."
					}
				];

			case "assets.Food":
				local food = ::World.Assets.getFood();
				local dailyFood = ::Math.ceil(::World.Assets.getDailyFoodCost() * ::Const.World.TerrainFoodConsumption[::World.State.getPlayer().getTile().Type]);
				local brolist = [];

				foreach (bro in ::World.getPlayerRoster().getAll()) {
					local brofood = ::Math.ceil(bro.getDailyFood() * ::Const.World.TerrainFoodConsumption[::World.State.getPlayer().getTile().Type]);
					brolist.push([
						brofood,
						bro.getName()
					]);
				}

				local time = ::Math.floor(food / dailyFood);
				local ret = [];

				if (food > 0 && time > 1) {
					ret = [
						{
							id = 1,
							type = "title",
							text = "Provisions"
						},
						{
							id = 2,
							type = "description",
							text = "The total amount of provisions you carry. The average mercenary requires 2 provisions per day, more on difficult terrain or when in reserve. Your mercenaries will eat the provisions closest to expiring first. Running out of provisions will lower morale and will eventually lead to your people deserting you before dying of starvation.\n\nYou use [color=%positive%]" + dailyFood + "[/color] provisions per day. Your [color=%positive%]" + food + "[/color] provisions will last you for [color=%positive%]" + time + "[/color] more days at most. Keep in mind that individual provisions will eventually turn bad!"
						}
					];
				} else if (food > 0 && time == 1) {
					ret = [
						{
							id = 1,
							type = "title",
							text = "Provisions"
						},
						{
							id = 2,
							type = "description",
							text = "The total amount of provisions you carry. The average mercenary requires 2 provisions per day and more on difficult terrain. Your mercenaries will eat the provisions closest to expiring first. Running out of provisions will lower morale and will eventually lead to your people deserting you before dying of starvation.\n\nYou use [color=%positive%]" + dailyFood + "[/color] provisions per day.\n\n[color=%negative%]You are almost out of provisions to feed your company! Buy new provisions as fast as possible or your mercenaries will desert you one by one before they starve![/color]"
						}
					];
				} else {
					ret = [
						{
							id = 1,
							type = "title",
							text = "Provisions"
						},
						{
							id = 2,
							type = "description",
							text = "The total amount of provisions you carry. The average mercenary requires 2 provisions per day, more on difficult terrain or when in reserve. Your mercenaries will eat the provisions closest to expiring first. Running out of provisions will lower morale and will eventually lead to your people deserting you before dying of starvation.\n\nYou use [color=%positive%]" + dailyFood + "[/color] provisions per day.\n\n[color=%negative%]You have no more provisions to feed your company! Buy new provisions as fast as possible or your mercenaries will desert you one by one before they starve![/color]"
						}
					];
				}

				local id = 4;
				local sortfn = function (first, second) {
					if (first[0] == second[0]) {
						return 0;
					}

					if (first[0] > second[0]) {
						return -1;
					}

					return 1;
				};
				brolist.sort(sortfn);

				foreach (bro in brolist) {
					ret.push({
						id = id,
						type = "text",
						icon = "ui/icons/asset_daily_food.png",
						text = "[color=%negative%]" + bro[0] + "[/color] " + bro[1]
					});
					id = ++id;
				}

				return ret;

			case "assets.DailyFood":
				return [
					{
						id = 1,
						type = "title",
						text = "Daily Provisions"
					},
					{
						id = 2,
						type = "description",
						text = "The amount of provisions a mercenary requires each day. Running out of provisions will lower morale and will eventually lead to your people deserting you before dying of starvation."
					}
				];

			case "assets.Ammo":
				return [
					{
						id = 1,
						type = "title",
						text = "Ammunition"
					},
					{
						id = 2,
						type = "description",
						text = "Assorted arrows, bolts and throwing weapons used to automatically refill quivers after battle. Replacing one arrow or bolt will take up one point of ammunition, replacing one shot of a Handgonne will take up two points, and replacing one throwing weapon or charge of a Fire Lance will take up three. Running out of ammunition will leave your quivers empty and your people with nothing to shoot with. You can carry no more than " + ::World.Assets.getMaxAmmo() + " units at a time."
					}
				];

			case "assets.Supplies":
				local desc = "Assorted tools and supplies to keep your weapons, armor, helmets, and shields in good condition. Running out of supplies may result in weapons breaking during combat and will leave your armor damaged and useless. More tools can be purchased in town or salvaged from equipment while camping.";
				desc += "\n\nItems can be repaired while camping or out in the open. However, in that case, only one item can be repaired at a time per bro.";
				desc += "\n\nYou can carry [color=%positive%]" + ::World.Assets.getMaxArmorParts() + "[/color] units at most.";
				desc += "\n\nTool efficiency when repairing damaged items may be increased by recruiting specialized backgrounds. Tool efficiency is capped at [color=%negative%]50%[/color].";
				local ret = [
					{
						id = 1,
						type = "title",
						text = "Tools and Supplies"
					},
					{
						id = 2,
						type = "description",
						text = desc
					}
				];

				foreach (bro in ::World.getPlayerRoster().getAll()) {
					local broToolEfficiencyModifier = bro.getToolEfficiencyModifier();
					if (broToolEfficiencyModifier > 0) {
						ret.push({
							id = 3,
							type = "hint",
							icon = "ui/icons/asset_supplies.png",
							text = "[color=%positive%]+" + broToolEfficiencyModifier + "%[/color] " + bro.getName()
						});
					}
				}

				local toolEfficiency = ::Legends.S.getToolEfficiency();

				ret.push({
					id = 3,
					type = "hint",
					icon = "ui/icons/asset_supplies.png",
					text = "[color=%positive%]" + ::Math.round((1 - toolEfficiency) * 100) + "%[/color] Tool Efficiency"
				});
				ret.push({
					id = 4,
					type = "hint",
					icon = "ui/icons/asset_supplies.png",
					text = "[color=%positive%]" + ::Math.round(toolEfficiency * 100) + "%[/color] Tools Usage"
				});

				return ret;

			case "repairs.Supplies":
				local tent = ::World.Camp.getBuildingByID(::Legends.Camp.CampBuildings.Repair);
				local desc = "Number of tools on hand to repair equipment. One tool is required to repair " + tent.getConversionRate() + " points of item condition. More tools can be purchased in towns or can be salvaged from equipment while camping ";
				desc = desc + ("  You can carry " + ::World.Assets.getMaxArmorParts() + " units at most.");
				local ret = [
					{
						id = 1,
						type = "title",
						text = "Tools and Supplies"
					},
					{
						id = 2,
						type = "description",
						text = desc
					}
				];
				return ret;

			case "repairs.Required":
				local tent = ::World.Camp.getBuildingByID(::Legends.Camp.CampBuildings.Repair);
				local desc = "Number of tools required to repair the selected equipment. One tool is required to repair " + tent.getConversionRate() + " points of item condition.";
				local ret = [
					{
						id = 1,
						type = "title",
						text = "Required Supplies"
					},
					{
						id = 2,
						type = "description",
						text = desc
					}
				];
				return ret;

			case "repairs.Bros":
				local tent = ::World.Camp.getBuildingByID(::Legends.Camp.CampBuildings.Repair);
				local repair = tent.getModifiers();
				local desc = "Number of people assigned to repair duty. The more assigned, the quicker equipment can be repaired.";
				local ret = [
					{
						id = 1,
						type = "title",
						text = "Assigned Brothers"
					},
					{
						id = 2,
						type = "description",
						text = desc
					},
					{
						id = 3,
						type = "text",
						icon = "ui/icons/repair_item.png",
						text = "Total repair modifier is [color=%positive%]" + repair.Craft + " units per hour[/color]"
					}
				];
				local id = 4;

				foreach (bro in repair.Modifiers) {
					ret.push({
						id = id,
						type = "text",
						icon = "ui/icons/special.png",
						text = "[color=%positive%]" + bro[0] + " units/hour [/color] " + bro[1] + " (" + bro[2] + ")"
					});
					id = ++id;
				}

				return ret;

			case "repairs.Time":
				local desc = "Total number of hours required to repair all the queued equipment. Assign more people to this task to decrease the amount of time required. Some backgrounds are quicker than others!";
				local ret = [
					{
						id = 1,
						type = "title",
						text = "Time Required"
					},
					{
						id = 2,
						type = "description",
						text = desc
					}
				];
				return ret;

			case "assets.Medicine":
				local heal = ::World.Assets.getHealingRequired();
				local desc = "Medical supplies consist of bandages, herbs, salves and the like, and are used to heal the more severe injuries sustained by your fighters in battle. One point of medical supplies is required each day for every injury to improve and ultimately heal. Lost hitpoints heal while encamped.\n\nRunning out of medical supplies will leave your fighters unable to recover from severe injuries.";

				if (heal.MedicineMin > 0) {
					desc = desc + ("\n\nHealing up all your fighters will take between [color=%positive%]" + heal.DaysMin + "[/color] and [color=%positive%]" + heal.DaysMax + "[/color] days and requires between ");

					if (heal.MedicineMin <= ::World.Assets.getMedicine()) {
						desc = desc + ("[color=%positive%]");
					} else {
						desc = desc + ("[color=%negative%]");
					}

					desc = desc + (heal.MedicineMin + "[/color] and ");

					if (heal.MedicineMax <= ::World.Assets.getMedicine()) {
						desc = desc + ("[color=%positive%]");
					} else {
						desc = desc + ("[color=%negative%]");
					}

					desc = desc + (heal.MedicineMax + "[/color] Medical Supplies.");
				}

				local meds = 0;
				local stash = ::World.Assets.getStash().getItems();

				foreach (item in stash) {
					if (item == null) {
						continue;
					}

					meds = meds + item.getMedicinePerDay();
				}

				if (meds > 0) {
					desc = desc + (" You need [color=%negative%]" + meds + "[/color] units each day to maintain your supply of flesh and bones for summoning.");
				}

				desc = desc + ("\n\nYou can carry " + ::World.Assets.getMaxMedicine() + " units at most.");
				local ret = [
					{
						id = 1,
						type = "title",
						text = "Medical Supplies"
					},
					{
						id = 2,
						type = "description",
						text = desc
					}
				];
				local id = 4;

				if (heal.Injuries.len() > 0) {
					ret.push({
						id = id,
						type = "hint",
						text = "Injuries:"
					});
					id = ++id;
				}

				foreach (bro in heal.Injuries) {
					ret.push({
						id = id,
						type = "hint",
						icon = "ui/icons/days_wounded.png",
						text = bro[2] + " [color=%negative%]" + bro[0] + "[/color] to [color=%negative%]" + bro[1] + "[/color] days"
					});
					id = ++id;
				}

				return ret;

			case "assets.Brothers":
				local ret = [
					{
						id = 1,
						type = "title",
						text = "Roster (I, C)"
					},
					{
						id = 2,
						type = "description",
						text = "Show the roster of the fighting force of your mercenary company. Increase your Renown to increase the Roster Size!"
					}
				];

				local data = ::World.Assets.getRosterDescription();
				local id = 4;

				if (::World.Assets.getOrigin().getRosterTier() < ::World.Assets.getOrigin().getRosterTierMax()) {
					local nextRenown = 0;
					foreach (rep in ::World.Assets.getOrigin().getRosterReputationTiers()) {
						if (::World.Assets.getBusinessReputation() < rep) {
							nextRenown = rep;
							break;
						}
					}

					ret.push({
						id = id++,
						type = "description",
						text = ::format("Next Roster Size increase at %d Renown, current: %d", nextRenown, ::World.Assets.getBusinessReputation())
					});
				} else {
					ret.push({
						id = id++,
						type = "description",
						text = ::format("Maximum Roster Size achieved! Current Renown: %d", ::World.Assets.getBusinessReputation())
					});
				}

				ret.push({
					id = id++,
					type = "text",
					text = "Terrain Movement Speed:"
				});

				foreach (terrainModifier in data.TerrainModifiers) {
					local name = terrainModifier[0];
					local speed = terrainModifier[1];
					// avoid float rounding errors, don't show when 100% speed
					if (::Math.abs(speed - 100.0) < 0.01) {
						continue;
					}
					local speedText = ::format("%.2f", speed);
					if (speed > 100.0) {
						ret.push({
							id = id++,
							type = "text",
							text = name + " [color=%positive%]" + speedText + "%[/color]"
						});
					} else {
						ret.push({
							id = id++,
							type = "text",
							text = name + " [color=%negative%]" + speedText + "%[/color]"
						});
					}
				}

				ret.push({
					id = id++,
					type = "hint",
					text = "Company Strength: " + ::World.State.getPlayer().getStrength()
				});

				local brothersLimit = 12;
				local i = 0;
				foreach (bro in data.Brothers) {
					ret.push({
						id = id++,
						type = "hint",
						icon = bro.Mood,
						text = "L" + bro.Level + "  " + bro.Name + " (" + bro.Background + ")"
					});
					i++;
					if (i == brothersLimit) {
						break;
					}
				}
				if (data.Brothers.len() - brothersLimit > 0) {
					ret.push({
						id = id,
						type = "hint",
						text = "... and " + (data.Brothers.len() - brothersLimit) + " others."
					});
				}

				return ret;

			case "assets.BusinessReputation":
				return [
					{
						id = 1,
						type = "title",
						text = "Renown: " + ::World.Assets.getBusinessReputationAsText() + " (" + ::World.Assets.getBusinessReputation() + ")"
					},
					{
						id = 2,
						type = "description",
						text = "Your renown is your repute as a professional mercenary company and reflects how reliable and competent people judge you to be. The higher your renown, the higher-paid and more difficult contracts people will entrust you with. Renown increases on successfully completing ambitions and contracts, and winning battles, and decreases on failing to do so."
					}
				];

			case "assets.MoralReputation":
				return [
					{
						id = 1,
						type = "title",
						text = "Reputation: " + ::World.Assets.getMoralReputationAsText() + " (" + ::World.Assets.getMoralReputation() + ")"
					},
					{
						id = 2,
						type = "description",
						text = "Your reputation reflects how people in the world judge your mercenary company to conduct itself based on past actions. Do you show mercy to your enemies? Do you burn down farmsteads and massacre the peasantry? Based on your reputation, people may offer you different kinds of contracts, and both contracts and events may play out differently."
					}
				];

			case "assets.Ambition":
				if (::World.Ambitions.hasActiveAmbition()) {
					local ret = ::World.Ambitions.getActiveAmbition().getButtonTooltip();

					if (::World.Ambitions.getActiveAmbition().isCancelable()) {
						ret.push({
							id = 10,
							type = "hint",
							icon = "ui/icons/mouse_right_button.png",
							text = "Cancel Ambition"
						});
					}

					return ret;
				} else {
					return [
						{
							id = 1,
							type = "title",
							text = "Ambition"
						},
						{
							id = 2,
							type = "description",
							text = "You have not announced any ambition for your company to pursue. You\'ll be asked to do so as the game progresses."
						}
					];
				}

			case "stash.FreeSlots":
				return [
					{
						id = 1,
						type = "title",
						text = "Capacity"
					},
					{
						id = 2,
						type = "description",
						text = "Shows the current and maximum load of the stash, your global inventory."
					}
				];

			case "stash.ActiveRoster":
				return [
					{
						id = 1,
						type = "title",
						text = "Fighters in Company"
					},
					{
						id = 2,
						type = "description",
						text = "The total number of fighters under your control. Toggle fighters into reserves using the camp icon at the top left near their portrait."
					}
				];
			case "stash.CurrentRoster":
				return [
					{
						id = 1,
						type = "title",
						text = "Fighters in Fighting Line"
					},
					{
						id = 2,
						type = "description",
						text = "Shows the current and maximum number of fighters out of reserves and ready to fight in the next battle."
					}
				];
			case "ground.Slots":
				return [
					{
						id = 1,
						type = "title",
						text = "Ground"
					},
					{
						id = 2,
						type = "description",
						text = "Shows the current items laying on the ground."
					}
				];

			case "character-stats.ActionPoints":
				return [
					{
						id = 1,
						type = "title",
						text = "Action Points"
					},
					{
						id = 2,
						type = "description",
						text = "Action Points (AP) are spent for every action, like moving or using a skill. Once all points are spent, the current character\'s turn ends automatically. AP are fully refreshed each turn."
					}
				];

			case "character-stats.Hitpoints":
				local tooltip = [
					{
						id = 1,
						type = "title",
						text = "Hitpoints"
					},
					{
						id = 2,
						type = "description",
						text = "Hitpoints represent the damage a character can take before dying. Once these reach zero, the character is considered dead. The higher the maximum hitpoints, the less likely it is a character will suffer debilitating injuries when hit."
					}
				];
				if (selectedEntity != null) {
					tooltip.extend([
						{
							id = 3,
							type = "text",
							text = "Base: " + b.Hitpoints
						},
						{
							id = 4,
							type = "text",
							text = "Bonus: " + ::Legends.Text.addSignAndColorize(c.Hitpoints - b.Hitpoints)
						},
						{
							id = 5,
							type = "text",
							text = "Mult: " + ::Legends.Text.colorize(c.HitpointsMult, c.HitpointsMult, 1)
						}
					]);
				}
				return tooltip;

			case "character-stats.Morale":
				return [
					{
						id = 1,
						type = "title",
						text = "Morale"
					},
					{
						id = 2,
						type = "description",
						text = "Morale is one of five states and represents the mental condition of combatants and their effectiveness in battle. At the lowest state, fleeing, a character will be outside your control - although they may eventually rally again. Morale changes as the battle unfolds, with characters that have high resolve less likely to fall to low morale states. Many of your opponents are affected by morale as well.\n\nMorale checks trigger on these occasions:\n- Killing an enemy\n- Seeing an enemy be killed\n- Seeing an ally be killed\n- Seeing an ally flee\n- Being hit for 15 or more damage to hitpoints\n- Being engaged by more than one opponent\n- Using certain skills, like \'Rally\'"
					}
				];

			case "character-stats.Fatigue":
				local tooltip = [
					{
						id = 1,
						type = "title",
						text = "Fatigue"
					},
					{
						id = 2,
						type = "description",
						text = "Fatigue is gained for every action, like moving or using skills, and when being hit in combat or dodging in melee. It is reduced at a fixed rate of 15 each turn or as much as necessary for a character to start every turn with 15 less than their maximum fatigue. If a character accumulates too much fatigue they may need to rest a turn (i.e. do nothing) before being able to use more specialized skills again."
					}
				];
				if (selectedEntity != null) {
					tooltip.extend([
						{
							id = 3,
							type = "text",
							text = "Base: " + b.Stamina
						},
						{
							id = 4,
							type = "text",
							text = "Bonus: " + ::Legends.Text.addSignAndColorize(c.Stamina - b.Stamina)
						},
						{
							id = 5,
							type = "text",
							text = "Mult: " + ::Legends.Text.colorize(c.StaminaMult, c.StaminaMult, 1)
						}
					]);
				};
				return tooltip;

			case "character-stats.MaximumFatigue":
				return [
					{
						id = 1,
						type = "title",
						text = "Maximum Fatigue"
					},
					{
						id = 2,
						type = "description",
						text = "Maximum Fatigue is the amount of fatigue a character can accumulate before being unable to take any more actions and having to recuperate. It is reduced by wearing heavy equipment, especially armor."
					}
				];

			case "character-stats.ArmorHead":
				return [
					{
						id = 1,
						type = "title",
						text = "Head Armor"
					},
					{
						id = 2,
						type = "description",
						text = "Head Armor protects, surprisingly, the head, which is harder to hit than the body, but more vulnerable to damage. The more head armor, the less damage will be applied to hitpoints on taking a hit to the head."
					}
				];

			case "character-stats.ArmorBody":
				return [
					{
						id = 1,
						type = "title",
						text = "Body Armor"
					},
					{
						id = 2,
						type = "description",
						text = " The more body armor, the less damage will be applied to hitpoints on taking a hit to the body."
					}
				];

			case "character-stats.MeleeSkill":
				local tooltip = [
					{
						id = 1,
						type = "title",
						text = "Melee Skill"
					},
					{
						id = 2,
						type = "description",
						text = "Determines the base probability of hitting a target with a melee attack, such as with swords and spears. Can be increased as the character gains experience."
					},
				];
				if (selectedEntity != null) {
					tooltip.extend([
						{
							id = 3,
							type = "text",
							text = "Base: " + b.MeleeSkill
						},
						{
							id = 4,
							type = "text",
							text = "Bonus: " + ::Legends.Text.addSignAndColorize(c.MeleeSkill - b.MeleeSkill)
						},
						{
							id = 5,
							type = "text",
							text = "Mult: " + ::Legends.Text.colorize(c.MeleeSkillMult, c.MeleeSkillMult, 1)
						}
					]);
				}
				return tooltip;

			case "character-stats.RangeSkill":
				local tooltip = [
					{
						id = 1,
						type = "title",
						text = "Ranged Skill"
					},
					{
						id = 2,
						type = "description",
						text = "Determines the base probability of hitting a target with a ranged attack, such as with bows and crossbows. Can be increased as the character gains experience."
					}
				];
				if (selectedEntity != null) {
					tooltip.extend([
						{
							id = 3,
							type = "text",
							text = "Base: " + b.RangedSkill
						},
						{
							id = 4,
							type = "text",
							text = "Bonus: " + ::Legends.Text.addSignAndColorize(c.RangedSkill - b.RangedSkill)
						},
						{
							id = 5,
							type = "text",
							text = "Mult: " + ::Legends.Text.colorize(c.RangedSkillMult, c.RangedSkillMult, 1)
						}
					]);
				}
				return tooltip;

			case "character-stats.MeleeDefense":
				local tooltip = [
					{
						id = 1,
						type = "title",
						text = "Melee Defense"
					},
					{
						id = 2,
						type = "description",
						text = "A higher melee defense reduces the probability of being hit with a melee attack, such as the thrust of a spear. It can be increased as the character gains experience and by equipping a good shield. Diminishing returns above 50."
					}
				];
				if (selectedEntity != null) {
					local def = c.MeleeDefense * c.MeleeDefenseMult;
					local effectiveDef = def <= 50 ? def : ::Math.floor((def - 50) / 2) + 50;
					tooltip.extend([
						{
							id = 3,
							type = "text",
							text = "Base: " + b.MeleeDefense
						},
						{
							id = 4,
							type = "text",
							text = "Bonus: " + ::Legends.Text.addSignAndColorize(c.MeleeDefense - b.MeleeDefense)
						},
						{
							id = 5,
							type = "text",
							text = "Mult: " + ::Legends.Text.colorize(c.MeleeDefenseMult, c.MeleeDefenseMult, 1)
						},
						{
							id = 6,
							type = "text",
							text = "Effective: " + ::Legends.Text.colorize(effectiveDef, effectiveDef)
						}
					]);
				};
				return tooltip;

			case "character-stats.RangeDefense":
				local tooltip = [
					{
						id = 1,
						type = "title",
						text = "Ranged Defense"
					},
					{
						id = 2,
						type = "description",
						text = "A higher ranged defense reduces the probability of being hit with a ranged attack, such as an arrow shot from afar. It can be increased as the character gains experience and by equipping a good shield. Diminishing returns above 50."
					}
				];
				if (selectedEntity != null) {
					local def = c.RangedDefense * c.RangedDefenseMult;
					local effectiveDef = def <= 50 ? def : ::Math.floor((def - 50) / 2) + 50;
					tooltip.extend([
						{
							id = 3,
							type = "text",
							text = "Base: " + b.RangedDefense
						},
						{
							id = 4,
							type = "text",
							text = "Bonus: " + ::Legends.Text.addSignAndColorize(c.RangedDefense - b.RangedDefense)
						},
						{
							id = 5,
							type = "text",
							text = "Mult: " + ::Legends.Text.colorize(c.RangedDefenseMult, c.RangedDefenseMult, 1)
						},
						{
							id = 6,
							type = "text",
							text = "Effective: " + ::Legends.Text.colorize(effectiveDef, effectiveDef)
						}
					]);
				}
				return tooltip;

			case "character-stats.SightDistance":
				return [
					{
						id = 1,
						type = "title",
						text = "Vision"
					},
					{
						id = 2,
						type = "description",
						text = "Vision, or view range, determines how far a character can see to uncover the fog of war, discover threats and hit with ranged attacks. Heavier helmets and night time can reduce vision."
					}
				];

			case "character-stats.RegularDamage":
				return [
					{
						id = 1,
						type = "title",
						text = "Damage"
					},
					{
						id = 2,
						type = "description",
						text = "The base damage the currently equipped weapon does. Will be applied in full against hitpoints if no armor is protecting the target. If the target is protected by armor, the damage is applied to armor instead based on the weapon\'s effectiveness against armor. The actual damage done is modified by the skill used and the target hit."
					}
				];

			case "character-stats.CrushingDamage":
				return [
					{
						id = 1,
						type = "title",
						text = "Effectiveness against Armor"
					},
					{
						id = 2,
						type = "description",
						text = "The base percentage of damage that will be applied when hitting a target protected by armor. Once the armor is destroyed, the weapon damage applies at 100% to hitpoints. The actual damage done is modified by the skill used and the target hit."
					}
				];

			case "character-stats.Block":
				local tooltip = [
					{
						id = 1,
						type = "title",
						text = "Block"
					},
					{
						id = 2,
						type = "description",
						text = "The damage that is taken off every hit this character receives, before armor and hitpoints are damaged. A hit that loses all of its damage this way is blocked. Mostly granted by shields, and doubled for them by Shield Mastery. Some attacks ignore part of it."
					}
				];
				if (selectedEntity != null) {
					tooltip.extend([
						{
							id = 3,
							type = "text",
							text = "Melee Block: " + ::Legends.Text.addSignAndColorize(c.BlockMelee)
						}
					]);
				}
				return tooltip;

			case "character-stats.ChanceToHitHead":
				return [
					{
						id = 1,
						type = "title",
						text = "Chance to hit head"
					},
					{
						id = 2,
						type = "description",
						text = "The base percentage chance to hit a target\'s head for increased damage. The final chance can be modified by the skill used."
					}
				];

			case "character-stats.Initiative":
				local tooltip = [
					{
						id = 1,
						type = "title",
						text = "Initiative"
					},
					{
						id = 2,
						type = "description",
						text = "The higher this value, the earlier the position in the turn order. Initiative is reduced by the current fatigue, as well as any penalty to maximum fatigue (such as from heavy armor). In general, someone in light armor will act before someone in heavy armor, and someone fresh will act before someone fatigued."
					}
				];
				if (selectedEntity != null) {
					tooltip.extend([
						{
							id = 3,
							type = "text",
							text = "Base: " + b.Initiative
						},
						{
							id = 4,
							type = "text",
							text = "Bonus: " + ::Legends.Text.addSignAndColorize(selectedEntity.getInitiative() - ::Math.floor(b.Initiative * c.InitiativeMult))
						},
						{
							id = 5,
							type = "text",
							text = "Mult: " + ::Legends.Text.colorize(c.InitiativeMult, c.InitiativeMult, 1)
						}
					]);
				}
				return tooltip;

			case "character-stats.Bravery":
				local tooltip = [
					{
						id = 1,
						type = "title",
						text = "Resolve"
					},
					{
						id = 2,
						type = "description",
						text = "Resolve represents the willpower and bravery of characters. The higher, the less likely that characters fall to lower morale states at negative events, and the more likely that characters gain confidence from positive events. Resolve also acts as defense against certain mental attacks that inflict panic, fear or mind control. See also: Morale."
					}
				];
				if (selectedEntity != null) {
					tooltip.extend([
						{
							id = 3,
							type = "text",
							text = "Base: " + b.Bravery
						},
						{
							id = 4,
							type = "text",
							text = "Bonus: " + ::Legends.Text.addSignAndColorize(c.Bravery - b.Bravery)
						},
						{
							id = 5,
							type = "text",
							text = "Mult: " + ::Legends.Text.colorize(c.BraveryMult, c.BraveryMult, 1)
						}
					]);
				}
				return tooltip;

			case "character-stats.Talent":
				return [
					{
						id = 1,
						type = "title",
						text = "Talent"
					},
					{
						id = 2,
						type = "description",
						text = "TODO"
					}
				];

			case "character-stats.Undefined":
				return [
					{
						id = 1,
						type = "title",
						text = "UNDEFINED"
					},
					{
						id = 2,
						type = "description",
						text = "TODO"
					}
				];

			case "character-backgrounds.generic":
				if (entity != null) {
					local tooltip = entity.getBackground().getGenericTooltip();
					return tooltip;
				}

				return null;

			case "character-levels.generic":
				return [
					{
						id = 1,
						type = "title",
						text = "Higher Level"
					},
					{
						id = 2,
						type = "description",
						text = "This character already has experience in combat and starts with a higher level."
					}
				];

			case "menu-screen.load-campaign.LoadButton":
				return [
					{
						id = 1,
						type = "title",
						text = "Load Campaign"
					},
					{
						id = 2,
						type = "description",
						text = "Load the selected campaign."
					}
				];

			case "menu-screen.load-campaign.CancelButton":
				return [
					{
						id = 1,
						type = "title",
						text = "Cancel"
					},
					{
						id = 2,
						type = "description",
						text = "Return to the main menu."
					}
				];

			case "menu-screen.load-campaign.DeleteButton":
				return [
					{
						id = 1,
						type = "title",
						text = "Delete Campaign"
					},
					{
						id = 2,
						type = "description",
						text = "[color=%negative%]WARNING:[/color] Deletes the selected campaign without any further warning."
					}
				];

			case "menu-screen.save-campaign.LoadButton":
				return [
					{
						id = 1,
						type = "title",
						text = "Save Campaign"
					},
					{
						id = 2,
						type = "description",
						text = "Save campaign at the selected slot."
					}
				];

			case "menu-screen.save-campaign.CancelButton":
				return [
					{
						id = 1,
						type = "title",
						text = "Cancel"
					},
					{
						id = 2,
						type = "description",
						text = "Return to the main menu."
					}
				];

			case "menu-screen.save-campaign.DeleteButton":
				return [
					{
						id = 1,
						type = "title",
						text = "Delete Campaign"
					},
					{
						id = 2,
						type = "description",
						text = "[color=%negative%]WARNING:[/color] Deletes the selected campaign without any further warning."
					}
				];

			case "menu-screen.new-campaign.CompanyName":
				return [
					{
						id = 1,
						type = "title",
						text = "Company Name"
					},
					{
						id = 2,
						type = "description",
						text = "The name your mercenary company will be known by throughout the lands."
					}
				];

			case "menu-screen.new-campaign.Seed":
				return [
					{
						id = 1,
						type = "title",
						text = "Map Seed"
					},
					{
						id = 2,
						type = "description",
						text = "A map seed is a unique string that determines how the world in your campaign will look like. You can see the seed of ongoing campaigns in the game menu accessible by pressing the Escape key, and then share it with friends to have them play in the same world."
					}
				];

			case "menu-screen.new-campaign.EasyDifficulty":
				return [
					{
						id = 1,
						type = "title",
						text = "Beginner Difficulty"
					},
					{
						id = 2,
						type = "description", //Enemy scaling is same as normal, but 25% easier per bro.
						text = "We all start somewhere.\n\n Enemy scaling rarely matches your own company strength one-to-one, often giving you an innate advantage in battles. Your fighters will gain bonus experience and retreating from battle is easier and less risky. You have a slight base positive hitchance modifier while your enemies have a negative one. \n\nRecommended for players new to the game or still learning."
					}
				];

			case "menu-screen.new-campaign.NormalDifficulty":
				return [
					{
						id = 1,
						type = "title",
						text = "Veteran Difficulty"
					},
					{
						id = 2,
						type = "description",
						text = "Provides for a balanced playing experience that can be quite challenging at times.\n\n Enemy scaling typically matches your company strength one-to-one. You may experience some difficult fights, but rarely anything you cannot handle — unless you seek one out. You have a slight base positive hitchance modifier for all attacks against your enemies. \n\nRecommended for players who enjoy a firm but fair experience in battles."
					}
				];

			case "menu-screen.new-campaign.HardDifficulty":
				return [
					{
						id = 1,
						type = "title",
						text = "Expert Difficulty"
					},
					{
						id = 2,
						type = "description",
						text = "The odds are against you. This is the intended difficulty and the one Legends is balanced around.\n\n Scaling is easier early game, then 1.5x as hard as normal for mid to late game. Enemies have a slight base hitchance modifier to strike you. \n\nRecommended for players who have mastered Vanilla and enjoy a tough, yet tactical experience."
					}
				];

			case "menu-screen.new-campaign.LegendaryDifficulty":
				return [
					{
						id = 1,
						type = "title",
						text = "Legendary Difficulty"
					},
					{
						id = 2,
						type = "description",
						text = "Evil lurks in every corner — this is where legends are forged.\n\n All enemies gain new perks, some have new effects entirely. Scaling and mechanics is about that of Expert early game, but will rapidly increase mid-late game. Expect to see more champions earlier and harder enemies much sooner — along with the experience and equipment they bring... \n\nRecommended for those who enjoy a tactical challenge and can accept losses for a greater good."
					}
				];

			case "menu-screen.new-campaign.EasyDifficultyEconomic":
				//— <-- this may as well be my calling card at this point.
				return [
					{
						id = 1,
						type = "title",
						text = "Beginner Difficulty"
					},
					{
						id = 2,
						type = "description",
						text = "The world is mostly at peace and has been for several generations, many goods are plentiful and life is fruitful — for most. \n\n Prices are 5% better than normal and you will gain a base +10% from contract payments. \nQuantity of recruits is doubled and deserters will give their equipment to the company stash when they leave. \n\nRecommended for players new to the game or have played little of Vanilla at all."
					}
				];

			case "menu-screen.new-campaign.NormalDifficultyEconomic":
				return [
					{
						id = 1,
						type = "title",
						text = "Veteran Difficulty"
					},
					{
						id = 2,
						type = "description",
						text = "Join the world at a time of relative stability, provides for a balanced playing experience with some challenges. \n\n You will only have a base healing and repair rate of 66% outside camp. \nQuantity of recruits is increased by half and deserters will give their equipment to the company stash when they leave. \n\nRecommended for those who are new to legends and have mastered Vanilla at expert difficulty."
					}
				];

			case "menu-screen.new-campaign.HardDifficultyEconomic":
				return [
					{
						id = 1,
						type = "title",
						text = "Expert Difficulty"
					},
					{
						id = 2,
						type = "description",
						text = "The economic difficulty Legends is balanced around. You will need to plan ahead and budget accordingly.\n\n You will only have a base healing and repair rate of 33% outside camp. You will also suffer -5% to buying, selling and contract payments. \nDeserters will take their equipment with them. \n\nRecommended for those who want to experience Legends as orginally intended."
					}
				];

			case "menu-screen.new-campaign.LegendaryDifficultyEconomic":
				return [
					{
						id = 1,
						type = "title",
						text = "Legendary Difficulty"
					},
					{
						id = 2,
						type = "description",
						text = "The intended economic difficulty for Legends. Resources are hard to come by, you will need to persevere with what you are given — time will not be your friend.\n\n You will only have a base healing and repair rate of 10% outside camp. You will also suffer -10% to buying, selling and contract payments. \nRecruit quantity and quality reduced by half and deserters will take their equipment with them. \n\nRecommended for those who have mastered hard difficulty want the most challenging experience."
					}
				];

			case "menu-screen.new-campaign.EasyDifficultyBudget":
				return [
					{
						id = 1,
						type = "title",
						text = "High Starting Funds"
					},
					{
						id = 2,
						type = "description",
						text = "You\'ll start with more crowns, stash space and resources of your chosen story origin. \n\nRecommended for new players or those who do not wish to manage their inventory at all."
					}
				];

			case "menu-screen.new-campaign.NormalDifficultyBudget":
				return [
					{
						id = 1,
						type = "title",
						text = "Medium Starting Funds"
					},
					{
						id = 2,
						type = "description",
						text = "You\'ll start with half the regular starting resources of your chosen story origin. \n\nRecommended for a balanced experience."
					}
				];

			case "menu-screen.new-campaign.HardDifficultyBudget":
				return [
					{
						id = 1,
						type = "title",
						text = "Low Starting Funds"
					},
					{
						id = 2,
						type = "description",
						text = "You\'ll start with reduced stash space and no bonus resources for your starting story origin. \n\nRecommended for experienced players who wish to build their company from the ground up by themselves."
					}
				];

			case "menu-screen.new-campaign.LegendaryDifficultyBudget":
				return [
					{
						id = 1,
						type = "title",
						text = "No Starting Funds"
					},
					{
						id = 2,
						type = "description",
						text = "You\'ll start without crowns or resources, unless your starting story origin takes pity and gives them to you. \n\nRecommended for those who have a keen logistic mind and can manage an inventory well."
					}
				];

			case "menu-screen.new-campaign.StartingScenario":
				return [
					{
						id = 1,
						type = "title",
						text = "Starting Scenario"
					},
					{
						id = 2,
						type = "description",
						text = "Choose how your company starts out in the world. Depending on your choice, you\'ll start with different fighters, equipment, resources, and special rules."
					}
				];

			case "menu-screen.new-campaign.Ironman":
				return [
					{
						id = 1,
						type = "title",
						text = "Ironman"
					},
					{
						id = 2,
						type = "description",
						text = "Not recommended in Legends. Ironman mode disables manual saving. Only a single save will exist for the company, and the game is automatically saved during the game and on exiting it. Losing the whole company means losing the save. Not recommended in while Legends is in Beta due to possible save corruptions.\n\nNote that on weaker computers autosaves may result in the game pausing for a few seconds."
					}
				];

			case "menu-screen.new-campaign.Exploration":
				return [
					{
						id = 1,
						type = "title",
						text = "Unexplored Map"
					},
					{
						id = 2,
						type = "description",
						text = "An optional way to play the game where the map is entirely unexplored and not visible to you at the start of your campaign. You\'ll have to discover everything on your own, which makes your campaign more difficult, but potentially also more exciting.\n\nRecommended only for experienced players that know what they\'re doing."
					}
				];

			case "menu-screen.new-campaign.EvilRandom":
				return [
					{
						id = 1,
						type = "title",
						text = "Random Late Game Crisis"
					},
					{
						id = 2,
						type = "description",
						text = "All crises will be randomly chosen between the options below."
					}
				];

			case "menu-screen.new-campaign.EvilNone":
				return [
					{
						id = 1,
						type = "title",
						text = "No Crisis"
					},
					{
						id = 2,
						type = "description",
						text = "There will be no late game crisis, and you can keep on playing the sandbox experience forever. Note that with this option selected, a significant part of the game\'s content and late game challenge won\'t be accessible. Not recommended for the best experience."
					}
				];

			case "menu-screen.new-campaign.EvilPermanentDestruction":
				return [
					{
						id = 1,
						type = "title",
						text = "Permanent Destruction"
					},
					{
						id = 2,
						type = "description",
						text = "Cities, towns and castles can be permanently destroyed during a late game crisis, and having the world go down in flames is one of the many ways you can lose your campaign."
					}
				];

			case "menu-screen.new-campaign.EvilWar":
				return [
					{
						id = 1,
						type = "title",
						text = "War"
					},
					{
						id = 2,
						type = "description",
						text = "The first late game crisis will be a ruthless war for power between noble houses. If you survive for long enough, the following ones will be chosen at random."
					}
				];

			case "menu-screen.new-campaign.EvilGreenskins":
				return [
					{
						id = 1,
						type = "title",
						text = "Greenskin Invasion"
					},
					{
						id = 2,
						type = "description",
						text = "The first late game crisis will be an invasion of greenskin hordes threatening to sweep away the world of man. If you survive for long enough, the following ones will be chosen at random."
					}
				];

			case "menu-screen.new-campaign.EvilUndead":
				return [
					{
						id = 1,
						type = "title",
						text = "Undead Scourge"
					},
					{
						id = 2,
						type = "description",
						text = "The first late game crisis will be the ancient dead arising again to take back what was once theirs. If you survive for long enough, the following ones will be chosen at random."
					}
				];

			case "menu-screen.new-campaign.EvilCrusade":
				return [
					{
						id = 1,
						type = "title",
						text = "Holy War"
					},
					{
						id = 2,
						type = "description",
						text = "The first late game crisis will be a holy war between northern and southern cultures. If you survive for long enough, the following ones will be chosen at random."
					}
				];

			case "menu-screen.options.DepthOfField":
				return [
					{
						id = 1,
						type = "title",
						text = "Depth of Field"
					},
					{
						id = 2,
						type = "description",
						text = "Enabling the Depth of Field effect will render height levels below the camera in tactical combat slightly out of focus (i.e. blurry), giving more of a miniature vibe and making it easier to differentiate heights, but potentially at the expense of some detail."
					}
				];

			case "menu-screen.options.UIScale":
				return [
					{
						id = 1,
						type = "title",
						text = "UI Scale"
					},
					{
						id = 2,
						type = "description",
						text = "Change the scale of the user interface, i.e. menus and texts."
					}
				];

			case "menu-screen.options.SceneScale":
				return [
					{
						id = 1,
						type = "title",
						text = "Scene Scale"
					},
					{
						id = 2,
						type = "description",
						text = "Change the scale of the scene, i.e. everything that isn\'t the user interface, such as the characters shown on the battlefield."
					}
				];

			case "menu-screen.options.EdgeOfScreen":
				return [
					{
						id = 1,
						type = "title",
						text = "Edge of Screen"
					},
					{
						id = 2,
						type = "description",
						text = "Scroll the screen by moving the mouse cursor to the edge of the screen."
					}
				];

			case "menu-screen.options.DragWithMouse":
				return [
					{
						id = 1,
						type = "title",
						text = "Drag with Mouse"
					},
					{
						id = 2,
						type = "description",
						text = "Scroll the screen by pressing the left mouse button and dragging it (default)."
					}
				];

			case "menu-screen.options.HardwareMouse":
				return [
					{
						id = 1,
						type = "title",
						text = "Use Hardware Cursor"
					},
					{
						id = 2,
						type = "description",
						text = "Using the hardware cursor minimizes input lag when moving the mouse in the game. Disable this if you experience problems with the mouse cursor."
					}
				];

			case "menu-screen.options.HardwareSound":
				return [
					{
						id = 1,
						type = "title",
						text = "Use Hardware Sound"
					},
					{
						id = 2,
						type = "description",
						text = "Use hardware-accelerated sound playback for better performance. Disable this if you experience any issues related to sound."
					}
				];

			case "menu-screen.options.CameraFollow":
				return [
					{
						id = 1,
						type = "title",
						text = "Always Focus AI Movement"
					},
					{
						id = 2,
						type = "description",
						text = "Always have the camera centered on any AI movement visible to you."
					}
				];

			case "menu-screen.options.CameraAdjust":
				return [
					{
						id = 1,
						type = "title",
						text = "Auto-Adjust Height Levels"
					},
					{
						id = 2,
						type = "description",
						text = "Automatically adjust the camera\'s height level to see the currently active character in combat. Disabling this will prevent the camera from changing height levels when it isn\'t strictly necessary, but will also require manual adjustment of height levels when characters happen to be obstructed by terrain."
					}
				];

			case "menu-screen.options.StatsOverlays":
				return [
					{
						id = 1,
						type = "title",
						text = "Always Show Hitpoint Bars"
					},
					{
						id = 2,
						type = "description",
						text = "Always show bars for hitpoints and armor floating above characters in combat, as opposed to only when characters get hit."
					}
				];

			case "menu-screen.options.OrientationOverlays":
				return [
					{
						id = 1,
						type = "title",
						text = "Show Orientation Icons"
					},
					{
						id = 2,
						type = "description",
						text = "Show icons at the edges of your screen indicating the direction in which any characters currently outside the screen are on the map."
					}
				];

			case "menu-screen.options.MovementPlayer":
				return [
					{
						id = 1,
						type = "title",
						text = "Faster Player Movement"
					},
					{
						id = 2,
						type = "description",
						text = "Speed up the movement of any characters controlled by you in combat significantly. Does not affect movement-related skills."
					}
				];

			case "menu-screen.options.AutoLoot":
				return [
					{
						id = 1,
						type = "title",
						text = "Auto-Loot"
					},
					{
						id = 2,
						type = "description",
						text = "Always and automatically loot everything found after combat once you close the loot screen - as long as you have the space to carry it."
					}
				];

			case "menu-screen.options.RestoreEquipment":
				return [
					{
						id = 1,
						type = "title",
						text = "Reset Equipment After Battle"
					},
					{
						id = 2,
						type = "description",
						text = "Automatically place equipment back into the inventory slot it was in before battle, if possible. For example, if a character starts battle with a crossbow, but changes to a pike during battle, they\'ll automatically have the crossbow in hand again when the battle is concluded."
					}
				];

			case "menu-screen.options.AutoPauseAfterCity":
				return [
					{
						id = 1,
						type = "title",
						text = "Auto-Pause After Leaving City"
					},
					{
						id = 2,
						type = "description",
						text = "Automatically pause the game after leaving a city so that you don\'t waste any time - but at the expense of having to manually unpause each time."
					}
				];

			case "menu-screen.options.AlwaysHideTrees":
				return [
					{
						id = 1,
						type = "title",
						text = "Always Hide Trees"
					},
					{
						id = 2,
						type = "description",
						text = "Always render the top of trees and other large map objects semi-transparent, as opposed to only when they\'re actually occluding something."
					}
				];

			case "menu-screen.options.AutoEndTurns":
				return [
					{
						id = 1,
						type = "title",
						text = "Auto-End Turns"
					},
					{
						id = 2,
						type = "description",
						text = "Automatically end turns of characters controlled by you once you don\'t have any Action Points left to perform any action."
					}
				];

			case "tactical-screen.topbar.event-log-module.ExpandButton":
				return [
					{
						id = 1,
						type = "title",
						text = "Expand/Retract Event Log"
					},
					{
						id = 2,
						type = "description",
						text = "Expands or retracts the Combat Event Log."
					}
				];

			case "tactical-screen.topbar.round-information-module.BrothersCounter":
				return [
					{
						id = 1,
						type = "title",
						text = "Allies"
					},
					{
						id = 2,
						type = "description",
						text = "The number of Battle Brothers controlled by you and allies controlled by the AI on the battlefield."
					}
				];

			case "tactical-screen.topbar.round-information-module.EnemiesCounter":
				return [
					{
						id = 1,
						type = "title",
						text = "Opponents"
					},
					{
						id = 2,
						type = "description",
						text = "The number of opponents currently on the battlefield."
					}
				];

			case "tactical-screen.topbar.round-information-module.RoundCounter":
				return [
					{
						id = 1,
						type = "title",
						text = "Round"
					},
					{
						id = 2,
						type = "description",
						text = "The number of rounds played since the battle began."
					}
				];

			case "tactical-screen.topbar.round-information-module.SpeedNormalButton":
				return [
					{
						id = 1,
						type = "title",
						text = "Normal Speed (F1)"
					},
					{
						id = 2,
						type = "description",
						text = "Regular combat speed."
					}
				];

			case "tactical-screen.topbar.round-information-module.SpeedFastButton":
				return [
					{
						id = 1,
						type = "title",
						text = "Fast Speed (F2)"
					},
					{
						id = 2,
						type = "description",
						text = "Faster combat speed."
					}
				];

			case "tactical-screen.topbar.round-information-module.SpeedVeryFastButton":
				return [
					{
						id = 1,
						type = "title",
						text = "Very Fast Speed (F3)"
					},
					{
						id = 2,
						type = "description",
						text = "Even faster combat speed. Use judiciously."
					}
				];

			case "tactical-screen.topbar.round-information-module.SpeedSuperFastButton":
				return [
					{
						id = 1,
						type = "title",
						text = "Super Fast Speed (F4)"
					},
					{
						id = 2,
						type = "description",
						text = "Much faster combat speed. Use judiciously."
					}
				];

			case "tactical-screen.topbar.options-bar-module.CenterButton":
				return [
					{
						id = 1,
						type = "title",
						text = "Center Camera (Shift)"
					},
					{
						id = 2,
						type = "description",
						text = "Center the camera on the currently acting character."
					}
				];

			case "tactical-screen.topbar.options-bar-module.ToggleHighlightBlockedTilesButton":
				return [
					{
						id = 1,
						type = "title",
						text = "Show/Hide Highlights for Blocked Tiles (B)"
					},
					{
						id = 2,
						type = "description",
						text = "Toggle between showing and hiding red overlays that indicate tiles blocked with environmental objects (such as trees) that characters can not move onto."
					}
				];

			case "tactical-screen.topbar.options-bar-module.SwitchMapLevelUpButton":
				return [
					{
						id = 1,
						type = "title",
						text = "Raise Camera Level (+)"
					},
					{
						id = 2,
						type = "description",
						text = "Raise camera level to see the more elevated parts of the map."
					}
				];

			case "tactical-screen.topbar.options-bar-module.SwitchMapLevelDownButton":
				return [
					{
						id = 1,
						type = "title",
						text = "Lower Camera Level (-)"
					},
					{
						id = 2,
						type = "description",
						text = "Lower camera level and hide elevated parts of the map."
					}
				];

			case "tactical-screen.topbar.options-bar-module.ToggleStatsOverlaysButton":
				return [
					{
						id = 1,
						type = "title",
						text = "Show/Hide Hitpoint Bars (Alt)"
					},
					{
						id = 2,
						type = "description",
						text = "Toggle between showing and hiding armor and hitpoint bars, as well as status effect icons, ontop every visible character."
					}
				];

			case "tactical-screen.topbar.options-bar-module.ToggleTreesButton":
				return [
					{
						id = 1,
						type = "title",
						text = "Show/Hide Trees (T)"
					},
					{
						id = 2,
						type = "description",
						text = "Toggle between showing and hiding trees and other large objects on the map."
					}
				];

			case "tactical-screen.topbar.options-bar-module.FleeButton":
				local ret = [];

				if (::Tactical.State.isEnemyRetreatDialogShown()) {
					ret.extend([
						{
							id = 1,
							type = "title",
							text = "End combat"
						},
						{
							id = 2,
							type = "description",
							text = "The enemy is fleeing the battle. There is no point in running them down."
						}
					]);
				} else {
					ret.extend([
						{
							id = 1,
							type = "title",
							text = "Retreat from combat"
						},
						{
							id = 2,
							type = "description",
							text = "Retreat from combat and run for your lives. Better to fight another day than to die here pointlessly."
						}
					]);
				}

				if (!::Tactical.State.isScenarioMode() && ::Tactical.State.getStrategicProperties() != null && ::Tactical.State.getStrategicProperties().IsFleeingProhibited) {
					ret.push({
						id = 3,
						type = "hint",
						icon = "ui/tooltips/warning.png",
						text = "You cannot retreat from this particular fight"
					});
				}

				return ret;

			case "tactical-screen.topbar.options-bar-module.QuitButton":
				return [
					{
						id = 1,
						type = "title",
						text = "Open Menu (Esc)"
					},
					{
						id = 2,
						type = "description",
						text = "Open menu to adjust game options."
					}
				];

			case "tactical-screen.turn-sequence-bar-module.EndTurnButton":
				return [
					{
						id = 1,
						type = "title",
						text = "End Turn (Enter, F)"
					},
					{
						id = 2,
						type = "description",
						text = "End the active character\'s turn and have the next character in line act."
					}
				];

			case "tactical-screen.turn-sequence-bar-module.WaitTurnButton":
				return [
					{
						id = 1,
						type = "title",
						text = "Wait Turn (Spacebar, End)"
					},
					{
						id = 2,
						type = "description",
						text = "Pause the active character\'s turn and move them to the end of the queue. Waiting this turn will also have you act later (as though you only had " + (::Const.Combat.InitiativeAfterWaitMult * 100).tointeger() + "% of your initiative) next turn."
					}
				];

			case "tactical-screen.turn-sequence-bar-module.EndTurnAllButton":
				return [
					{
						id = 1,
						type = "title",
						text = "End Round (R)"
					},
					{
						id = 2,
						type = "description",
						text = "End the current round and have all your men skip their turn until the next round starts."
					}
				];

			case "tactical-screen.turn-sequence-bar-module.WaitTurnAllButton":
				return [
					{
						id = 1,
						type = "title",
						text = "Wait Round (E)"
					},
					{
						id = 2,
						type = "description",
						text = "Have all your men who can still wait this round do so, one after another, until the first of them is up again."
					}
				];

			case "tactical-screen.turn-sequence-bar-module.OpenInventoryButton":
				return [
					{
						id = 1,
						type = "title",
						text = "Open Inventory (I, C)"
					},
					{
						id = 2,
						type = "description",
						text = "Open the character screen and inventory for the active Battle Brother."
					}
				];

			case "tactical-combat-result-screen.LeaveButton":
				return [
					{
						id = 1,
						type = "title",
						text = "Leave"
					},
					{
						id = 2,
						type = "description",
						text = "Leave tactical combat and return to the world map."
					}
				];

			case "tactical-combat-result-screen.statistics-panel.LeveledUp":
				local result = [
					{
						id = 1,
						type = "title",
						text = "Leveled Up"
					},
					{
						id = 2,
						type = "description",
						text = "This character just leveled up! Find them in your roster, accessible on the worldmap, to raise their attributes and select a perk."
					}
				];
				return result;

			case "tactical-combat-result-screen.statistics-panel.DaysWounded":
				local result = [
					{
						id = 1,
						type = "title",
						text = "Light Wounds"
					},
					{
						id = 2,
						type = "description",
						text = "Light bruises, flesh wounds, loss of blood and similar that caused this character to lose hitpoints without impairing their abilities."
					}
				];

				if (entity != null) {
					if (entity.getDaysWounded() <= 1) {
						result.push({
							id = 1,
							type = "text",
							icon = "ui/icons/days_wounded.png",
							text = "Will heal by tomorrow"
						});
					} else {
						result.push({
							id = 1,
							type = "text",
							icon = "ui/icons/days_wounded.png",
							text = "Will heal in [color=%negative%]" + entity.getDaysWounded() + "[/color] days"
						});
					}
				}

				return result;

			case "tactical-combat-result-screen.statistics-panel.KillsValue":
				return [
					{
						id = 1,
						type = "title",
						text = "Kills"
					},
					{
						id = 2,
						type = "description",
						text = "The number of kills this character had during the battle."
					}
				];

			case "tactical-combat-result-screen.statistics-panel.XPReceivedValue":
				return [
					{
						id = 1,
						type = "title",
						text = "Experience Gained"
					},
					{
						id = 2,
						type = "description",
						text = "The number of experience points gained during the battle from fighting and killing opponents. Gaining enough experience points will allow this mercenary to level up, increase attributes and gain new perks."
					}
				];

			case "tactical-combat-result-screen.statistics-panel.DamageDealtValue":
				local result = [
					{
						id = 1,
						type = "title",
						text = "Damage Dealt"
					},
					{
						id = 2,
						type = "description",
						text = "The damage dealt by this character during battle, against hitpoints and against armor."
					}
				];

				if (entity != null) {
					local combatStats = entity.getCombatStats();
					result.push({
						id = 1,
						type = "text",
						icon = "ui/icons/regular_damage.png",
						text = "Dealt [color=%positive%]" + combatStats.DamageDealtHitpoints + "[/color] damage to hitpoints"
					});
					result.push({
						id = 2,
						type = "text",
						icon = "ui/icons/shield_damage.png",
						text = "Dealt [color=%positive%]" + combatStats.DamageDealtArmor + "[/color] damage to armor"
					});
				}

				return result;

			case "tactical-combat-result-screen.statistics-panel.DamageReceivedValue":
				local result = [
					{
						id = 1,
						type = "title",
						text = "Damage Received"
					},
					{
						id = 2,
						type = "description",
						text = "The damage received by this character, split into damage to hitpoints and damage to armor. The value is after any possible damage reduction."
					}
				];

				if (entity != null) {
					local combatStats = entity.getCombatStats();
					result.push({
						id = 1,
						type = "text",
						icon = "ui/icons/regular_damage.png",
						text = "Received [color=%negative%]" + combatStats.DamageReceivedHitpoints + "[/color] hitpoint damage"
					});
					result.push({
						id = 2,
						type = "text",
						icon = "ui/icons/shield_damage.png",
						text = "Received [color=%negative%]" + combatStats.DamageReceivedArmor + "[/color] armor damage"
					});
				}

				return result;

			case "tactical-combat-result-screen.loot-panel.LootAllItemsButton":
				return [
					{
						id = 1,
						type = "title",
						text = "Loot all Items"
					},
					{
						id = 2,
						type = "description",
						text = "Loot all items found until the stash is full."
					}
				];

			case "tactical-combat-result-screen.loot-panel.ValueLootItemsButton":
				return [
					{
						id = 1,
						type = "title",
						text = "Loot Items by Current Value"
					},
					{
						id = 2,
						type = "description",
						text = "Pick the items with the highest current value from both current and looted items."
					}
				];

			case "tactical-combat-result-screen.loot-panel.PotentialValueLootItemsButton":
				return [
					{
						id = 1,
						type = "title",
						text = "Loot Items by Potential Value"
					},
					{
						id = 2,
						type = "description",
						text = "Pick the items with the highest potential value from both current and looted items based on the thresholds set in character screen.\n\nWARNING: this will reorder the items in the inventory and sort and layer items by value"
					}
				];

			case "tactical-combat-result-screen.loot-panel.OrganizeLayersButton":
				return [
					{
						id = 1,
						type = "title",
						text = "Organize Layers"
					},
					{
						id = 2,
						type = "description",
						text = "Join layered items based on chosen automation flags."
					}
				];

			case "character-screen.left-panel-header-module.ChangeNameAndTitle":
				return [
					{
						id = 1,
						type = "title",
						text = "Change Name & Title"
					},
					{
						id = 2,
						type = "description",
						text = "Click here to change the character\'s name and title."
					}
				];

			case "character-screen.left-panel-header-module.Experience":
				return [
					{
						id = 1,
						type = "title",
						text = "Experience"
					},
					{
						id = 2,
						type = "description",
						text = "Characters gain experience as they or their allies slay enemies in battles. If a character has accumulated sufficient experience, they\'ll level up and be able to increase attributes and pick a perk that grants a unique bonus.\n\nBeyond the 12th character level, avatars gain a perk every two levels, and normal characters gain a perk every four levels."
					}
				];

			case "character-screen.left-panel-header-module.Level":
				return [
					{
						id = 1,
						type = "title",
						text = "Level"
					},
					{
						id = 2,
						type = "description",
						text = "The character\'s level measures experience in battle. Characters rise in levels as they gain experience and are able to increase their attributes and gain perks that make them better at the mercenary profession.\n\nBeyond the 12th character level, avatars gain a perk every two levels, and normal characters gain a perk every four levels."
					}
				];

			case "character-screen.brothers-list.LevelUp":
				local result = [
					{
						id = 1,
						type = "title",
						text = "Leveled Up"
					},
					{
						id = 2,
						type = "description",
						text = "This character has leveled up. Increase their attributes and select a perk!"
					}
				];
				return result;

			case "character-screen.left-panel-header-module.Reserves":
				local text = "This character is currently in the fighting line. Click to toggle character into reserves status. (Hotkey 'S', 'A' and 'D' to cycle bros)";

				if (entity.isInReserves()) {
					text = "This character is currently in reserves. Click to toggle character into the fighting line. While in reserves, character will eat and drink more supplies, and only participate in combat if company is under attack. (Hotkey 'S', 'A' and 'D' to cycle bros)";
				}

				return [
					{
						id = 1,
						type = "title",
						text = "Reserves/Fighting Status"
					},
					{
						id = 2,
						type = "description",
						text = text
					}
				];

			case "character-screen.left-panel-header-module.Dismiss":
				return [
					{
						id = 1,
						type = "title",
						text = "Dismiss"
					},
					{
						id = 2,
						type = "description",
						text = "Dismiss this character from your roster to save daily wage and make room for someone else. Indebted characters will be freed from slavery and leave your company."
					}
				];

			case "character-screen.right-panel-header-module.InventoryButton":
				return [
					{
						id = 1,
						type = "title",
						text = "Stash/Ground"
					},
					{
						id = 2,
						type = "description",
						text = "Switch to viewing the global stash of your mercenary company, or the ground beneath the currently selected character while in combat."
					}
				];

			case "character-screen.right-panel-header-module.PerksButton":
				return [
					{
						id = 1,
						type = "title",
						text = "Perks"
					},
					{
						id = 2,
						type = "description",
						text = "Switch to viewing the perks of the currently selected character.\n\nThe number in braces, if any, is the number of available perk points."
					}
				];

			case "character-screen.right-panel-header-module.ProfessionsButton":
				return [
					{
						id = 1,
						type = "title",
						text = "Professions"
					},
					{
						id = 2,
						type = "description",
						text = "Switch to viewing the professions of the currently selected character.\n\nThe number in braces, if any, is the number of available profession points."
					}
				];

			case "character-screen.right-panel-header-module.FormationButton":
				return [
					{
						id = 1,
						type = "title",
						text = "Formations"
					},
					{
						id = 2,
						type = "description",
						text = "Switch to viewing the formation configurations for your mercenary company."
					}
				];

			case "character-screen.right-panel-header-module.CloseButton":
				return [
					{
						id = 1,
						type = "title",
						text = "Close (ESC)"
					},
					{
						id = 2,
						type = "description",
						text = "Close this screen."
					}
				];

			case "character-screen.right-panel-header-module.SortButton":
				return [
					{
						id = 1,
						type = "title",
						text = "Sort Items"
					},
					{
						id = 2,
						type = "description",
						text = "Sort items by type."
					}
				];

			case "character-screen.right-panel-header-module.FilterButton":
				return [
					{
						id = 1,
						type = "title",
						text = "Cycle filtering by type"
					},
					{
						id = 2,
						type = "description",
						text = "- all items\n- weapons, offensive tools and accessories\n- armor, helmets and shields\n- supplies, food, treasure and miscellaneous\n- items usable in inventory mode"
					},
					{
						id = 3,
						type = "hint",
						icon = "ui/icons/mouse_left_button.png",
						text = "Cycle filtering modes"
					},
					{
						id = 4,
						type = "hint",
						icon = "ui/icons/mouse_right_button.png",
						text = "Show advanced armor and helmet filtering settings"
					},
				];

			case "character-screen.right-panel-header-module.FilterAllButton":
				return [
					{
						id = 1,
						type = "title",
						text = "Filter items by type"
					},
					{
						id = 2,
						type = "description",
						text = "Show all items."
					}
				];

			case "character-screen.right-panel-header-module.FilterWeaponsButton":
				return [
					{
						id = 1,
						type = "title",
						text = "Filter items by type"
					},
					{
						id = 2,
						type = "description",
						text = "Show only weapons, offensive tools and accessories."
					}
				];

			case "character-screen.right-panel-header-module.FilterArmorButton":
				return [
					{
						id = 1,
						type = "title",
						text = "Filter items by type"
					},
					{
						id = 2,
						type = "description",
						text = "Show only armor, helmets and shields."
					},
					{
						id = 3,
						type = "hint",
						icon = "ui/icons/mouse_left_button.png",
						text = "Toggle this filter"
					},
					{
						id = 4,
						type = "hint",
						icon = "ui/icons/mouse_right_button.png",
						text = "Show advanced filter settings"
					},
				];

			case "character-screen.right-panel-header-module.FilterMiscButton":
				return [
					{
						id = 1,
						type = "title",
						text = "Filter items by type"
					},
					{
						id = 2,
						type = "description",
						text = "Show only supplies, food, treasure and miscellaneous."
					}
				];

			case "character-screen.right-panel-header-module.FilterUsableButton":
				return [
					{
						id = 1,
						type = "title",
						text = "Filter items by type"
					},
					{
						id = 2,
						type = "description",
						text = "Show only items usable in inventory mode, like paint or armor upgrades."
					}
				];

			case "character-screen.right-panel-header-module.SellAllButton":
				return [
					{
						id = 1,
						type = "title",
						text = "Sell Marked For Sale"
					},
					{
						id = 2,
						type = "description",
						text = "Sell all items marked for sale and fully repaired items marked for repair and sale."
					}
				];

			case "character-screen.right-panel-header-module.SellSalvageButton":
				return [
					{
						id = 1,
						type = "title",
						text = "Sell Marked For Salvage"
					},
					{
						id = 2,
						type = "description",
						text = "Sell all items marked for salvage."
					}
				];

			case "character-screen.right-panel-header-module.ToggleShowItemStatesInShopButton":
				return [
					{
						id = 1,
						type = "title",
						text = "Toggle item state visibility"
					},
					{
						id = 2,
						type = "description",
						text = "Toggles item state visibility in shop view."
					}
				];

			case "character-screen.right-panel-header-module.FilterMoodButton":
				return [
					{
						id = 1,
						type = "title",
						text = "Show/hide Mood"
					},
					{
						id = 2,
						type = "description",
						text = "Toggle between showing and hiding the mood of your men."
					}
				];

			case "character-screen.right-panel-header-module.OrganizeLayersButton":
				return [
					{
						id = 1,
						type = "title",
						text = "Organize Layers"
					},
					{
						id = 2,
						type = "description",
						text = "Join layered items based on chosen automation flags."
					}
				];

			case "character-screen.right-panel-header-module.OrganizeLayersStripButton":
				return [
					{
						id = 1,
						type = "title",
						text = "Organize Layers and Unlayer"
					},
					{
						id = 2,
						type = "description",
						text = "Join layered items based on chosen automation flags and unlayer the unmatched upgrades."
					}
				];

			case "character-screen.right-panel-header-module.MarkForRepairButton":
				return [
					{
						id = 1,
						type = "title",
						text = "Mark items for repair"
					},
					{
						id = 2,
						type = "description",
						text = "Marks items for repair if their repaired value is greater than the threshold"
					},
					{
						id = 3,
						type = "hint",
						icon = "ui/icons/mouse_left_button.png",
						text = "Set items for repair"
					},
					{
						id = 4,
						type = "hint",
						icon = "ui/icons/mouse_right_button.png",
						text = "Set repair threshold"
					},
				];

			case "character-screen.right-panel-header-module.MarkForSalvageButton":
				return [
					{
						id = 1,
						type = "title",
						text = "Mark items for salvage"
					},
					{
						id = 2,
						type = "description",
						text = "Marks items for repair if their salvaged value is greater than the threshold"
					},
					{
						id = 3,
						type = "hint",
						icon = "ui/icons/mouse_left_button.png",
						text = "Set items for salvage"
					},
					{
						id = 4,
						type = "hint",
						icon = "ui/icons/mouse_right_button.png",
						text = "Set salvage threshold"
					},
				];

			case "character-screen.right-panel-header-module.ChangeFormation":
				return [
					{
						id = 1,
						type = "title",
						text = "Change Formation"
					},
					{
						id = 2,
						type = "description",
						text = "Change company formation and equipment loadouts."
					}
				];

			case "character-screen.right-panel-header-module.ClearFormation":
				return [
					{
						id = 1,
						type = "title",
						text = "Clear Formation Loadout"
					},
					{
						id = 2,
						type = "description",
						text = "Remove all items and weapons from brothers and place in inventory."
					}
				];

			case "character-screen.right-panel-header-module.ChangeFormationName":
				return [
					{
						id = 1,
						type = "title",
						text = "Change Formation Name"
					},
					{
						id = 2,
						type = "description",
						text = "Give this formation a descriptive label for your reference."
					}
				];

			case "character-screen.right-panel-header-module.PerkPlanScreenBooks":
				return [
					{
						id = 1,
						type = "title",
						text = "Perk Books"
					},
					{
						id = 2,
						type = "description",
						text = "Number of books read by this character."
					}
				];

			case "character-screen.right-panel-header-module.PerkPlanScreenScrolls":
				return [
					{
						id = 1,
						type = "title",
						text = "Perk Scrolls"
					},
					{
						id = 2,
						type = "description",
						text = "Number of scrolls read by this character."
					}
				];

			case "character-screen.right-panel-header-module.PerkPlanScreenPlanned":
				return [
					{
						id = 1,
						type = "title",
						text = "Level Required"
					},
					{
						id = 2,
						type = "description",
						text = "Level required for all the acquired and planned perks."
					}
				];

			case "character-screen.right-panel-header-module.PerkPlanScreenTentative":
				return [
					{
						id = 1,
						type = "title",
						text = "Tentative Perks"
					},
					{
						id = 2,
						type = "description",
						text = "Number of perks marked as tentative."
					}
				];

			case "character-screen.right-panel-header-module.ProfessionPlanScreenExperience":
				local ret = [
					{
						id = 1,
						type = "title",
						text = "Profession Experience"
					},
					{
						id = 2,
						type = "description",
						text = "Profession level and the % progress to the next one. Levels grant profession points. Experience is earned every hour working at camp, at a rate equal to average speed of all brothers working at that camping station. Reduced by 90% while not actively working, and by 80% when working while injured."
					}
				];

				if (entity != null) {
					local levels = ::Legends.Professions.Exp.Levels;
					local level = entity.getProfessionLevel();
					ret.push({
						id = 3,
						type = "text",
						icon = "ui/icons/xp_received.png",
						text = level < levels.len() ? ::format("%.1f", ::Math.floor(entity.getProfessionExp() * 10) / 10.0) + " / " + levels[level] + " hours of work for the next level" : "Highest profession level reached"
					});
				}

				return ret;

			case "character-screen.right-panel-header-module.ProfessionPlanScreenWorkSpeed":
				return [
					{
						id = 1,
						type = "title",
						text = "Camp Work"
					},
					{
						id = 2,
						type = "description",
						text = "The camp station this character is assigned to and how fast they would work at each station. Injured characters only work at " + ::Math.round(::Legends.Camp.InjuredWorkMult * 100) + "% of their speed at dangerous stations."
					}
				];

			case "character-screen.right-panel-header-module.ProfessionPlanScreenPlanned":
				return [
					{
						id = 1,
						type = "title",
						text = "Profession Level Required"
					},
					{
						id = 2,
						type = "description",
						text = "Profession level required for all the acquired and planned professions."
					}
				];

			case "character-screen.right-panel-header-module.ProfessionPlanScreenTentative":
				return [
					{
						id = 1,
						type = "title",
						text = "Tentative Professions"
					},
					{
						id = 2,
						type = "description",
						text = "Number of professions marked as tentative."
					}
				];

			case "character-screen.battle-start-footer-module.StartBattleButton":
				return [
					{
						id = 1,
						type = "title",
						text = "Start Battle"
					},
					{
						id = 2,
						type = "description",
						text = "Start the battle using the selected equipment."
					}
				];

			case "character-screen.levelup-popup-dialog.StatIncreasePoints":
				return [
					{
						id = 1,
						type = "title",
						text = "Attribute Points"
					},
					{
						id = 2,
						type = "description",
						text = "Spend these points to increase any 3 out of 8 attributes per levelup by a random amount. A single attribute can only be increased once per levelup.\n\nStars mean that a character is especially talented with a specific attribute, resulting in consistently better dice rolls."
					}
				];

			case "character-screen.dismiss-popup-dialog.Compensation":
				return [
					{
						id = 1,
						type = "title",
						text = "Compensation"
					},
					{
						id = 2,
						type = "description",
						text = "Paying a compensation, gratuity or pension for the time spent with the company will allow the dismissed to leave with dignity and something to start a new life with, and it will prevent others in the company from reacting with anger over the dismissal.\n\nIndebted characters are paid reparations instead for their time with the company. Other indebted will appreciate it if you pay these, but no one will react with anger if you don\'t."
					}
				];

			case "camp-screen.crafting-dialog-module.FilterAllButton":
				return [
					{
						id = 1,
						type = "title",
						text = "Filter Items: All"
					},
					{
						id = 2,
						type = "description",
						text = "Show all recipes."
					}
				];

			case "camp-screen.crafting-dialog-module.FilterTailoringButton":
				return [
					{
						id = 1,
						type = "title",
						text = "Filter Items: Tailoring"
					},
					{
						id = 2,
						type = "description",
						text = "Show tailoring recipes."
					}
				];

			case "camp-screen.crafting-dialog-module.FilterLeatherworkingButton":
				return [
					{
						id = 1,
						type = "title",
						text = "Filter Items: Leatherworking"
					},
					{
						id = 2,
						type = "description",
						text = "Show leatherworking recipes."
					}
				];

			case "camp-screen.crafting-dialog-module.FilterMetalworkingButton":
				return [
					{
						id = 1,
						type = "title",
						text = "Filter Items: Metalworking"
					},
					{
						id = 2,
						type = "description",
						text = "Show metalworking recipes."
					}
				];

			case "camp-screen.crafting-dialog-module.FilterWoodworkingButton":
				return [
					{
						id = 1,
						type = "title",
						text = "Filter Items: Woodworking"
					},
					{
						id = 2,
						type = "description",
						text = "Show woodworking recipes."
					}
				];

			case "camp-screen.crafting-dialog-module.FilterTrophyCarvingButton":
				return [
					{
						id = 1,
						type = "title",
						text = "Filter Items: Trophy Carving"
					},
					{
						id = 2,
						type = "description",
						text = "Show trophy carving recipes."
					}
				];

			case "camp-screen.crafting-dialog-module.FilterAlchemyButton":
				return [
					{
						id = 1,
						type = "title",
						text = "Filter Items: Alchemy"
					},
					{
						id = 2,
						type = "description",
						text = "Show alchemy recipes."
					}
				];

			case "camp-screen.crafting-dialog-module.FilterHerbcraftButton":
				return [
					{
						id = 1,
						type = "title",
						text = "Filter Items: Herbcraft"
					},
					{
						id = 2,
						type = "description",
						text = "Show herbcraft recipes."
					}
				];

			case "camp-screen.crafting-dialog-module.FilterCharlatanButton":
				return [
					{
						id = 1,
						type = "title",
						text = "Filter Items: Charlatan"
					},
					{
						id = 2,
						type = "description",
						text = "Show charlatan recipes."
					}
				];

			case "camp-screen.crafting-dialog-module.FilterOtherButton":
				return [
					{
						id = 1,
						type = "title",
						text = "Filter Items: Other"
					},
					{
						id = 2,
						type = "description",
						text = "Show other recipes."
					}
				];

			case "world-screen.topbar.TimePauseButton":
				return [
					{
						id = 1,
						type = "title",
						text = "Pause (Spacebar)"
					},
					{
						id = 2,
						type = "description",
						text = "Pause the game."
					}
				];

			case "world-screen.topbar.TimeNormalButton":
				return [
					{
						id = 1,
						type = "title",
						text = "Normal Speed (1)"
					},
					{
						id = 2,
						type = "description",
						text = "Set time to pass normally. (1x Speed)"
					}
				];

			case "world-screen.topbar.TimeFastButton":
				return [
					{
						id = 1,
						type = "title",
						text = "Fast Speed (2)"
					},
					{
						id = 2,
						type = "description",
						text = "Set time to pass faster than normal. (2x Speed)"
					}
				];

			case "world-screen.topbar.TimeVeryFastButton":
				return [
					{
						id = 1,
						type = "title",
						text = "Very Fast Speed (3)"
					},
					{
						id = 2,
						type = "description",
						text = "Set time to pass even faster than normal. Use judiciously."
					}
				];

			case "world-screen.topbar.TimeSuperFastButton":
				return [
					{
						id = 1,
						type = "title",
						text = "Super Fast Speed (4)"
					},
					{
						id = 2,
						type = "description",
						text = "Set time to pass much faster than normal. Use judiciously."
					}
				];

			case "world-screen.topbar.options-module.ActiveContractButton":
				return [
					{
						id = 1,
						type = "title",
						text = "Active Contract"
					},
					{
						id = 2,
						type = "description",
						text = "Show details of your active contract."
					}
				];

			case "world-screen.topbar.options-module.RelationsButton":
				return [
					{
						id = 1,
						type = "title",
						text = "Show Factions & Relations (R)"
					},
					{
						id = 2,
						type = "description",
						text = "See all factions known to you and your relation to them."
					}
				];

			case "world-screen.topbar.options-module.CenterButton":
				return [
					{
						id = 1,
						type = "title",
						text = "Center Camera (Return, Shift)"
					},
					{
						id = 2,
						type = "description",
						text = "Move the camera to center and zoom in on your mercenary company."
					}
				];

			case "world-screen.topbar.options-module.CameraLockButton":
				return [
					{
						id = 1,
						type = "title",
						text = "Toggle Lock Camera (X)"
					},
					{
						id = 2,
						type = "description",
						text = "Lock or unlock the camera to always be centered on your mercenary company."
					}
				];

			case "world-screen.topbar.options-module.TrackingButton":
				return [
					{
						id = 1,
						type = "title",
						text = "Toggle Tracking Footprints (F)"
					},
					{
						id = 2,
						type = "description",
						text = "Show or hide the footprints left by other parties roaming the world so you can follow or avoid them more easily."
					}
				];

			case "world-screen.topbar.options-module.CampButton":
				local ret = [
					{
						id = 1,
						type = "title",
						text = "Camp (T)"
					},
					{
						id = 2,
						type = "description",
						text = "Make or break camp. While encamped, time will go faster and your mercenaries will heal and repair their equipment at a faster rate. You\'ll also be able to make use of any camp tents you have unlocked. However, you\'re also more vulnerable to being caught in a surprise attack."
					}
				];

				if (!::World.State.isCampingAllowed()) {
					ret.push({
						id = 9,
						type = "text",
						icon = "ui/tooltips/warning.png",
						text = "[color=%negative%]Unable to camp while travelling with other parties[/color]"
					});
				}

				return ret;

			case "world-screen.topbar.options-module.PerksButton":
				return [
					{
						id = 1,
						type = "title",
						text = "Camping Tools (P)"
					},
					{
						id = 2,
						type = "description",
						text = "Purchase tools to upgrade the camp to gain various advantages outside combat, and upgrade your cart for more inventory space."
					}
				];

			case "world-screen.topbar.options-module.ObituaryButton":
				return [
					{
						id = 1,
						type = "title",
						text = "Obituary (O)"
					},
					{
						id = 2,
						type = "description",
						text = "See the obituary which lists those who have fallen in service to the company since you took command."
					}
				];

			case "world-screen.topbar.options-module.QuitButton":
				return [
					{
						id = 1,
						type = "title",
						text = "Open Menu (Esc)"
					},
					{
						id = 2,
						type = "description",
						text = "Open menu to save or load your game, adjust game options or quit the campaign and return to the main menu."
					}
				];

			case "world-screen.active-contract-panel-module.ToggleVisibilityButton":
				return [
					{
						id = 1,
						type = "title",
						text = "Cancel Contract"
					},
					{
						id = 2,
						type = "description",
						text = "Cancel the current contract."
					}
				];

			case "world-screen.obituary.ColumnName":
				return [
					{
						id = 1,
						type = "title",
						text = "Name"
					},
					{
						id = 2,
						type = "description",
						text = "The character\'s name."
					}
				];

			case "world-screen.obituary.ColumnTime":
				return [
					{
						id = 1,
						type = "title",
						text = "Days"
					},
					{
						id = 2,
						type = "description",
						text = "The number of days that the character served in the company until their demise."
					}
				];

			case "world-screen.obituary.ColumnBattles":
				return [
					{
						id = 1,
						type = "title",
						text = "Battles"
					},
					{
						id = 2,
						type = "description",
						text = "The number of battles that the character fought in until their demise."
					}
				];

			case "world-screen.obituary.ColumnKills":
				return [
					{
						id = 1,
						type = "title",
						text = "Kills"
					},
					{
						id = 2,
						type = "description",
						text = "The number of kills that the character scored in battle until their demise."
					}
				];

			case "world-screen.obituary.ColumnKilledBy":
				return [
					{
						id = 1,
						type = "title",
						text = "Demise"
					},
					{
						id = 2,
						type = "description",
						text = "How the character ultimately died."
					}
				];

			case "world-town-screen.main-dialog-module.LeaveButton":
				return [
					{
						id = 1,
						type = "title",
						text = "Leave"
					},
					{
						id = 2,
						type = "description",
						text = "Leave and return to the world map."
					}
				];

			case "world-town-screen.main-dialog-module.Contract":
				local contract = ::World.Contracts.getContractByID(_elementOwner);

				local ret = [
					{
						id = 1,
						type = "title",
						text = contract.getName()
					},
					{
						id = 2,
						type = "description",
						text = contract.getDescription()
					}
				];
				if (contract.getCategory() != "") {
					ret.push({
						id = 4,
						type = "hint",
						text = "Contract Category: [color=%positive%]" + contract.getCategory() + "[/color]"
					});
				}
				return ret;

			case "world-town-screen.main-dialog-module.ContractNegotiated":
				local contract = ::World.Contracts.getContractByID(_elementOwner);

				local ret = [
					{
						id = 1,
						type = "title",
						text = contract.getName()
					},
					{
						id = 2,
						type = "description",
						text = contract.getDescription()
					},
					{
						id = 3,
						type = "hint",
						text = "The terms of this contract have been negotiated. All that\'s left is for you to sign it."
					}
				];
				if (contract.getCategory() != "") {
					ret.push({
						id = 4,
						type = "hint",
						divider = "top", // the options are: "top" / "bottom" / "both". Works only for type = "hint"
						text = "Contract Category: [color=%positive%]" + contract.getCategory() + "[/color]"
					});
				}
				return ret;

			case "world-town-screen.main-dialog-module.ContractDisabled":
				local contract = ::World.Contracts.getContractByID(_elementOwner);

				local ret = [
					{
						id = 1,
						type = "title",
						text = contract.getName()
					},
					{
						id = 2,
						type = "description",
						text = contract.getDescription()
					},
					{
						id = 3,
						type = "hint",
						text = "[color=%negative%]You already have a contract![/color]"
					},
					{
						id = 4,
						type = "hint",
						text = "You can only have one contract active at a time. Contract offers will remain while you fulfill your current contract, as long as the problem doesn\'t go away in the meantime."
					}
				];
				if (contract.getCategory() != "") {
					ret.push({
						id = 5,
						type = "hint",
						divider = "top",
						text = "Contract Category: [color=%positive%]" + contract.getCategory() + "[/color]"
					});
				}
				return ret;

			case "world-town-screen.main-dialog-module.ContractLocked":
				local ret = [
					{
						id = 1,
						type = "title",
						text = "Contracts locked"
					},
					{
						id = 2,
						type = "description",
						text = "Only contracts by the noble house owning this fortification are available here, but they don\'t recognize you as worthy of their attention. Increase your renown and fulfill the ambition of noble houses to take notice of the company in order to unlock new contracts!"
					}
				];
				return ret;

			case "world-town-screen.main-dialog-module.Crowd":
				return [
					{
						id = 1,
						type = "title",
						text = "Hire"
					},
					{
						id = 2,
						type = "description",
						text = "Hire new mercenaries for your company. The quality and quantity of volunteers depends on the size and type of settlement, as well as your reputation here. Every few days, new people will arrive, and others will travel on."
					}
				];

			case "world-town-screen.main-dialog-module.Tavern":
				return [
					{
						id = 1,
						type = "title",
						text = "Tavern"
					},
					{
						id = 2,
						type = "description",
						text = "A large tavern filled with patrons from all over the lands, offering beverages, food and a lively atmosphere in which to share news and rumors."
					}
				];

			case "world-town-screen.main-dialog-module.Temple":
				return [
					{
						id = 1,
						type = "title",
						text = "Temple"
					},
					{
						id = 2,
						type = "description",
						text = "A refuge from the harsh world outside. You can seek healing here for your wounded and pray for salvation of your eternal soul."
					}
				];

			case "world-town-screen.main-dialog-module.VeteransHall":
				return [
					{
						id = 1,
						type = "title",
						text = "Training Hall"
					},
					{
						id = 2,
						type = "description",
						text = "A meeting point for those of the fighting profession. Have your mercenaries train with and learn from experienced fighters here, so you can mold them faster into hardened mercenaries."
					}
				];

			case "world-town-screen.main-dialog-module.Taxidermist":
				// there is no current town when this is asked for from outside a town, the specialization is left out then
				local town = ::World.State.getCurrentTown();
				local building = null;
				if (town != null) {
					building = town.hasBuilding("building.taxidermist") ? town.getBuilding("building.taxidermist") : town.getBuilding("building.taxidermist_oriental");
				}
				return [
					{
						id = 1,
						type = "title",
						text = building == null ? "Taxidermist" : "Taxidermist (" + ::Legends.Professions.ProfessionDefObjects[building.m.TaxidermistSpecialization].Name + ")"
					},
					{
						id = 2,
						type = "description",
						text = "For the right price, a taxidermist can create useful items from all kinds of trophies you bring them."
					}
				];

			case "world-town-screen.main-dialog-module.Kennel":
				return [
					{
						id = 1,
						type = "title",
						text = "Kennel"
					},
					{
						id = 2,
						type = "description",
						text = "A kennel where strong and fast dogs are bred for war."
					}
				];

			case "world-town-screen.main-dialog-module.Barber":
				return [
					{
						id = 1,
						type = "title",
						text = "Barber"
					},
					{
						id = 2,
						type = "description",
						text = "Customize the appearance of your mercenaries at the barber. Have their hair cut and their beards trimmed or buy dubious potions to change their appearance."
					}
				];

			case "world-town-screen.main-dialog-module.Fletcher":
				return [
					{
						id = 1,
						type = "title",
						text = "Fletcher"
					},
					{
						id = 2,
						type = "description",
						text = "A fletcher offering all kinds of expertly crafted ranged weaponry."
					}
				];

			case "world-town-screen.main-dialog-module.Alchemist":
				return [
					{
						id = 1,
						type = "title",
						text = "Alchemist"
					},
					{
						id = 2,
						type = "description",
						text = "An alchemist offering exotic and quite dangerous contraptions for a tidy sum."
					}
				];

			case "world-town-screen.main-dialog-module.Arena":
				local ret = [
					{
						id = 1,
						type = "title",
						text = "Arena"
					},
					{
						id = 2,
						type = "description",
						text = "The arena offers an opportunity to earn gold and fame in fights that are to the death, and in front of crowds that cheer for the most gruesome manner in which lives are dispatched."
					}
				];

				if (::World.State.getCurrentTown() != null) {
					local ttinfo = ::World.State.getCurrentTown().getBuilding("building.arena").getAttempts();
					ret.push({
						id = 3,
						type = "hint",
						icon = "ui/icons/melee_skill.png",
						text = "There are " + ttinfo[0] + " / " + ttinfo[1] + " fights available today."
					});

					if (::World.State.getCurrentTown().getBuilding("building.arena").isClosed()) {
						ret.push({
							id = 3,
							type = "hint",
							icon = "ui/tooltips/warning.png",
							text = "No more matches take place here today. Come back tomorrow!"
						});
					}
				}

				if (::World.Contracts.getActiveContract() != null && ::World.Contracts.getActiveContract().getType() != "contract.arena" && ::World.Contracts.getActiveContract().getType() != "contract.arena_tournament") {
					ret.push({
						id = 3,
						type = "hint",
						icon = "ui/tooltips/warning.png",
						text = "You cannot fight in the arena while contracted to do other work"
					});
				} else if (::World.Contracts.getActiveContract() == null && ::World.State.getCurrentTown() != null && ::World.State.getCurrentTown().hasSituation("situation.arena_tournament") && ::World.Assets.getStash().getNumberOfEmptySlots() < 5) {
					ret.push({
						id = 3,
						type = "hint",
						icon = "ui/tooltips/warning.png",
						text = "You need at least 5 empty inventory slots to fight in the ongoing tournament"
					});
				} else if (::World.Contracts.getActiveContract() == null && ::World.Assets.getStash().getNumberOfEmptySlots() < 3) {
					ret.push({
						id = 3,
						type = "hint",
						icon = "ui/tooltips/warning.png",
						text = "You need at least 3 empty inventory slots to fight in the arena"
					});
				}

				return ret;

			case "world-town-screen.main-dialog-module.Port":
				local ret = [
					{
						id = 1,
						type = "title",
						text = "Harbor"
					},
					{
						id = 2,
						type = "description",
						text = "A harbor that serves both foreign trading ships and local fishermen. You\'ll likely be able to book passage by sea to other parts of the continent here."
					}
				];

				if (::World.Contracts.getActiveContract() != null && ::World.Contracts.getActiveContract().getType() == "contract.escort_caravan") {
					ret.push({
						id = 3,
						type = "hint",
						icon = "ui/tooltips/warning.png",
						text = "You cannot use the harbor while contracted to escort a caravan"
					});
				}

				return ret;

			case "world-town-screen.main-dialog-module.Marketplace":
				return [
					{
						id = 1,
						type = "title",
						text = "Marketplace"
					},
					{
						id = 2,
						type = "description",
						text = "A lively market offering all sorts of goods common in the region. New wares will be on offer every few days, and when trading caravans reach this settlement."
					}
				];

			case "world-town-screen.main-dialog-module.Stables":
				return [
					{
						id = 1,
						type = "title",
						text = "Stables"
					},
					{
						id = 2,
						type = "description",
						text = "A sturdy and spacious wooden building that will sell you donkeys and seems to care for horses for the local nobility."
					}
				];

			case "world-town-screen.main-dialog-module.Blackmarket":
				return [
					{
						id = 1,
						type = "title",
						text = "Black Market"
					},
					{
						id = 2,
						type = "description",
						text = "A shady setup populated with shadier individuals - deals for luxuries, \'loaned\' items and curiosities can be made here, for a price."
					}
				];

			case "world-town-screen.main-dialog-module.Weaponsmith":
				return [
					{
						id = 1,
						type = "title",
						text = "Weaponsmith"
					},
					{
						id = 2,
						type = "description",
						text = "A weapon smith\'s workshop displaying all kinds of well crafted weapons. Damaged equipment can also be repaired here for a price."
					}
				];

			case "world-town-screen.main-dialog-module.Armorsmith":
				return [
					{
						id = 1,
						type = "title",
						text = "Armorer"
					},
					{
						id = 2,
						type = "description",
						text = "This armorer\'s workshop is the right place to look for well-made and durable protection. Damaged equipment can also be repaired here for a price."
					}
				];

			case "world-town-screen.hire-dialog-module.LeaveButton":
				return [
					{
						id = 1,
						type = "title",
						text = "Leave"
					},
					{
						id = 2,
						type = "description",
						text = "Leave this screen and return to the previous one."
					}
				];

			case "world-town-screen.hire-dialog-module.HireButton":
				return [
					{
						id = 1,
						type = "title",
						text = "Hire Recruit"
					},
					{
						id = 2,
						type = "description",
						text = "Hire the selected recruit and have them join your roster."
					}
				];

			case "world-town-screen.hire-dialog-module.TryoutButton":
				return [
					{
						id = 1,
						type = "title",
						text = "Try Out Recruit"
					},
					{
						id = 2,
						type = "description",
						text = "Give the selected recruit a proper tryout to reveal their hidden character traits, if any."
					}
				];

			case "world-town-screen.hire-dialog-module.DismissButton":
				return [
					{
						id = 1,
						type = "title",
						text = "Dismiss Recruit"
					},
					{
						id = 2,
						type = "description",
						text = "Selected recruit doesn\'t make the cut, give\'em the boot."
					}
				];

			case "world-town-screen.hire-dialog-module.PurchaseCampToolsButton":
				return [
					{
						id = 1,
						type = "title",
						text = "Purchase Tools"
					},
					{
						id = 2,
						type = "description",
						text = "Purchase the selected tools for your camp."
					}
				];

			case "world-town-screen.hire-dialog-module.UnknownTraits":
				return [
					{
						id = 1,
						type = "title",
						text = "Unknown Character Trait"
					},
					{
						id = 2,
						type = "description",
						text = "This character has an unknown trait. You can pay for a tryout to reveal these."
					}
				];

			case "world-town-screen.hire-dialog-module.UnknownPerks":
				return [
					{
						id = 1,
						type = "title",
						text = "Unknown Character Perks"
					},
					{
						id = 2,
						type = "description",
						text = "This character has unknown perks. You can pay for a tryout to reveal these."
					}
				];

			case "world-town-screen.hire-dialog-module.KnownPerks":
				local ret = [
					{
						id = 1,
						type = "title",
						text = "Character Perk Groups"
					},
					{
						id = 2,
						type = "description",
						text = "[color=%negative%]Click to view all perks[/color]"
					}
				];

				entity.getBackground().extendKnownPerksTooltip(ret);
				return ret;

			case "world-town-screen.taxidermist-dialog-module.CraftButton":
				return [
					{
						id = 1,
						type = "title",
						text = "Craft"
					},
					{
						id = 2,
						type = "description",
						text = "Pay the indicated fee, and hand over the necessary components, to receive the crafted item in return."
					}
				];

			case "world-town-screen.travel-dialog-module.LeaveButton":
				return [
					{
						id = 1,
						type = "title",
						text = "Leave"
					},
					{
						id = 2,
						type = "description",
						text = "Leave this screen and return to the previous one."
					}
				];

			case "world-town-screen.travel-dialog-module.TravelButton":
				return [
					{
						id = 1,
						type = "title",
						text = "Travel"
					},
					{
						id = 2,
						type = "description",
						text = "Book passage for your company and fast travel to the selected destination."
					}
				];

			case "world-town-screen.shop-dialog-module.LeaveButton":
				return [
					{
						id = 1,
						type = "title",
						text = "Leave Shop"
					},
					{
						id = 2,
						type = "description",
						text = "Leave this screen and return to the previous one."
					}
				];

			case "world-town-screen.training-dialog-module.Train1":
				return [
					{
						id = 1,
						type = "title",
						text = "Sparring Fight"
					},
					{
						id = 2,
						type = "description",
						text = "Have your mercenary participate in a sparring fight with experienced opponents and various fighting styles. The bruises collected and lessons learned will result in [color=%positive%]+50%[/color] Experience Gain for the next battle."
					}
				];

			case "world-town-screen.training-dialog-module.Train2":
				return [
					{
						id = 1,
						type = "title",
						text = "Veteran\'s Lessons"
					},
					{
						id = 2,
						type = "description",
						text = "Have your mercenary learn valuable lessons and insights from a true veteran of the trade. The knowledge imparted will result in [color=%positive%]+35%[/color] Experience Gain for the duration of three battles."
					}
				];

			case "world-town-screen.training-dialog-module.Train3":
				return [
					{
						id = 1,
						type = "title",
						text = "Rigorous Schooling"
					},
					{
						id = 2,
						type = "description",
						text = "Have your mercenary undergo a rigorous training regimen to shape them into a skilled fighter. The blood and sweat spent today will benefit your mercenary in the long run with [color=%positive%]+20%[/color] Experience Gain for the duration of five battles."
					}
				];

			case "world-town-screen.training-dialog-module.Train100":
				return [
					{
						id = 1,
						type = "title",
						text = "Thorough Training"
					},
					{
						id = 2,
						type = "description",
						text = "Utilize settlement facilities to train faster. The bruises collected and lessons learned will result in [color=%positive%]1[/color] point towards training progress. Requires participating in 2 battles to be ready for next training."
					}
				];
			case "world-town-screen.training-dialog-module.Train101":
				return [
					{
						id = 1,
						type = "title",
						text = "Intense Training"
					},
					{
						id = 2,
						type = "description",
						text = "Fence with a Freifechter to train faster. The bruises collected and lessons learned will result in up to [color=%positive%]3[/color] points towards training progress. Requires participating in 5 battles to be ready for next training."
					}
				];
			case "world-town-screen.training-dialog-module.Train102":
				return [
					{
						id = 1,
						type = "title",
						text = "Merciless Regimen"
					},
					{
						id = 2,
						type = "description",
						text = "Spare with local swordmasters and use the knowledge of veterans to adjust and perfect your skills. Rerolls trait gained during Training. Requires participating in 5 battles to be ready for next training. Cost increases with each reroll."
					}
				];

			case "camp-screen.commander-module.UnableToWorkWarning":
				return [
					{
						id = 1,
						type = "title",
						text = "Unable to work"
					},
					{
						id = 2,
						type = "description",
						text = "Selected activity cannot be performed while escorting, or is performed at " + ::Math.round(::Legends.Camp.InjuredWorkMult * 100) + "% efficiency while Injured."
					}
				];

			case "world-game-finish-screen.dialog-module.QuitButton":
				return [
					{
						id = 1,
						type = "title",
						text = "Quit Game"
					},
					{
						id = 2,
						type = "description",
						text = "Quit this game and return to the main menu. Your progress here will not be saved."
					}
				];

			case "world-relations-screen.Relations":
				local ret = [
					{
						id = 1,
						type = "title",
						text = "Relations"
					},
					{
						id = 2,
						type = "description",
						text = "Your relations with a faction determine whether they\'ll fight or deal peacefully with you, their willingness to hire you for contracts, as well as the prices they give you and the number of recruits available to you at their settlements.\n\nRelations increase when working successfully for factions, and decrease on failing to do so, betraying or attacking them. Over time, relations slowly trend back towards neutral."
					}
				];
				local changes = ::World.FactionManager.getFaction(_entityId).getPlayerRelationChanges();

				foreach (change in changes) {
					if (change.Positive) {
						ret.push({
							id = 11,
							type = "hint",
							icon = "ui/tooltips/positive.png",
							text = "" + change.Text + ""
						});
					} else {
						ret.push({
							id = 11,
							type = "hint",
							icon = "ui/tooltips/negative.png",
							text = "" + change.Text + ""
						});
					}
				}

				return ret;

			case "world-campfire-screen.Cart":
				local ret = [
					{
						id = 1,
						type = "title",
						text = ::Const.Strings.InventoryHeader[::World.Retinue.getInventoryUpgrades()]
					},
					{
						id = 2,
						type = "description",
						text = "A mercenary company has to carry a lot of equipment and supplies. By using carts and wagons, you can expand your available inventory space and carry even more."
					}
				];

				if (::World.Retinue.getInventoryUpgrades() < ::Const.Strings.InventoryUpgradeHeader.len()) {
					ret.push({
						id = 1,
						type = "hint",
						icon = "ui/icons/mouse_left_button.png",
						text = ::Const.Strings.InventoryUpgradeHeader[::World.Retinue.getInventoryUpgrades()] + " for [img]gfx/ui/tooltips/money.png[/img]" + ::Const.Strings.InventoryUpgradeCosts[::World.Retinue.getInventoryUpgrades()]
					});
				}

				return ret;

			case "dlc_1":
				local ret = [
					{
						id = 1,
						type = "title",
						text = "Lindwurm"
					},
					{
						id = 2,
						type = "description",
						text = "The free Lindwurm DLC adds a challenging new beast, a new player banner, as well as a new famed armor, helmet and shield. "
					}
				];

				if (::Const.DLC.Lindwurm == true) {
					ret[1].text += "\n\n[color=%positive%]This DLC has been installed.[/color]";
				} else {
					ret[1].text += "\n\n[color=%negative%]This DLC is missing. It\'s available for free on Steam and GOG! ALL DLC IS NEEDED TO PLAY LEGENDS![/color]";
				}

				ret.push({
					id = 1,
					type = "hint",
					icon = "ui/icons/mouse_left_button.png",
					text = "Open store page in browser"
				});
				return ret;

			case "dlc_2":
				local ret = [
					{
						id = 1,
						type = "title",
						text = "Beasts & Exploration"
					},
					{
						id = 2,
						type = "description",
						text = "The Beasts & Exploration DLC adds a variety of new beasts roaming the wilds, a new crafting system to create items from trophies, legendary locations with unique rewards to discover, many new contracts and events, a new system of armor attachments, new weapons, armor and usable items, and more. Legends will not work without this DLC"
					}
				];

				if (::Const.DLC.Unhold == true) {
					ret[1].text += "\n\n[color=%positive%]This DLC has been installed.[/color]";
				} else {
					ret[1].text += "\n\n[color=%negative%]This DLC is missing. It\'s available for purchase on Steam and GOG! ALL DLC IS NEEDED TO PLAY LEGENDS![/color]";
				}

				ret.push({
					id = 1,
					type = "hint",
					icon = "ui/icons/mouse_left_button.png",
					text = "Open store page in browser"
				});
				return ret;

			case "camp.commander":
			case "camp.rest":
			case "camp.repair":
			case "camp.barber":
			case "camp.crafting":
			case "camp.enchanter":
			case "camp.fletcher":
			case "camp.healer":
			case "camp.kitchen":
			case "camp.repair":
			case "camp.rest":
			case "camp.scout":
			case "camp.training":
			case "camp.gatherer":
			case "camp.workshop":
			case "camp.painter":
				//PaintingTent
				return ::World.Camp.getBuildingByID(_elementId).getTooltip();

			case "camp-screen.repair.filterbro.button":
				return [
					{
						id = 1,
						type = "title",
						text = "Filter items by type"
					},
					{
						id = 2,
						type = "description",
						text = "Show only items that are currently equipped."
					}
				];

			case "camp-screen.repair.assignall.button":
				return [
					{
						id = 1,
						type = "title",
						text = "Assign All"
					},
					{
						id = 2,
						type = "description",
						text = "Add all equipment to the repair queue."
					}
				];

			case "camp-screen.repair.removeall.button":
				return [
					{
						id = 1,
						type = "title",
						text = "Remove all"
					},
					{
						id = 2,
						type = "description",
						text = "Remove all equipment from the repair queue."
					}
				];

			case "camp-screen.workshop.assignall.button":
				return [
					{
						id = 1,
						type = "title",
						text = "Remove all"
					},
					{
						id = 2,
						type = "description",
						text = "Add all equipment to the salvage queue."
					}
				];

			case "camp-screen.workshop.removeall.button":
				return [
					{
						id = 1,
						type = "title",
						text = "Remove all"
					},
					{
						id = 2,
						type = "description",
						text = "Remove all equipment from the salvage queue."
					}
				];

			case "workshop.Required":
				local tent = ::World.Camp.getBuildingByID(::Legends.Camp.CampBuildings.Workshop);
				local desc = "Number of tools that will be salvaged from selected equipment. " + tent.getConversionRate() + " points of item condition equals 1 tool. Once a tools condition reaches zero it will be destroyed.";
				local ret = [
					{
						id = 1,
						type = "title"
						text = "Tools Produced"
					},
					{
						id = 2,
						type = "description",
						text = desc
					}
				];
				return ret;

			case "workshop.Bros":
				local tent = ::World.Camp.getBuildingByID(::Legends.Camp.CampBuildings.Workshop);
				local repair = tent.getModifiers();
				local desc = "Number of people assigned to repair duty. The more assigned, the quicker equipment can be salvaged.";
				local ret = [
					{
						id = 1,
						type = "title",
						text = "Assigned Brothers"
					},
					{
						id = 2,
						type = "description",
						text = desc
					},
					{
						id = 3,
						type = "text",
						icon = "ui/icons/repair_item.png"
					}
				];
				local id = 4;

				foreach (bro in repair.Modifiers) {
					ret.push({
						id = id,
						type = "text",
						icon = "ui/icons/special.png",
						text = "[color=%positive%]" + bro[0] + " units/hour [/color] " + bro[1] + " (" + bro[2] + ")"
					});
					id = ++id;
				}

				return ret;

			case "workshop.Time":
				local desc = "Total number of hours required to salvage all the queued equipment. Assign more people to this task to decrease the amount of time required. Some backgrounds are quicker than others!";
				local ret = [
					{
						id = 1,
						type = "title",
						text = "Time Required"
					},
					{
						id = 2,
						type = "description",
						text = desc
					}
				];
				return ret;

			case "crafting.Bros":
				local tent = ::World.Camp.getBuildingByID(::Legends.Camp.CampBuildings.Crafting);
				local repair = tent.getModifiers();
				local desc = "Number of people assigned to crafting duty. The more assigned, the quicker items can be crafted.";
				local ret = [
					{
						id = 1,
						type = "title",
						text = "Assigned Brothers"
					},
					{
						id = 2,
						type = "description",
						text = desc
					},
					{
						id = 3,
						type = "text",
						icon = "ui/icons/repair_item.png"
					}
				];
				local id = 4;

				foreach (bro in repair.Modifiers) {
					ret.push({
						id = id,
						type = "text",
						icon = "ui/icons/special.png",
						text = "[color=%positive%]" + bro[0] + " units/hour [/color] " + bro[1] + " (" + bro[2] + ")"
					});
					id = ++id;
				}

				return ret;

			case "crafting.Time":
				local desc = "Total number of hours required to craft all the queued items. Assign more people to this task to decrease the amout of time required. Some backgrounds are quicker than others!";
				local ret = [
					{
						id = 1,
						type = "title",
						text = "Time Required"
					},
					{
						id = 2,
						type = "description",
						text = desc
					}
				];
				return ret;

			case "crafting.CraftForeverButton":
				local ret = [
					{
						id = 1,
						type = "title",
						text = "Continuously Craft"
					},
					{
						id = 2,
						type = "description",
						text = "Sets this item to be crafted repeatedly as long as there are enough ingredients."
					}
				];
				return ret;

			case "healer.Supplies":
				local desc = "Medicine on hand to heal injuries. Medicine can be purchased in towns or can foraged for while camping ";
				desc = desc + ("  You can carry " + ::World.Assets.getMaxMedicine() + " units at most.");
				local ret = [
					{
						id = 1,
						type = "title",
						text = "Medicine"
					},
					{
						id = 2,
						type = "description",
						text = desc
					}
				];
				return ret;

			case "healer.Required":
				local tent = ::World.Camp.getBuildingByID(::Legends.Camp.CampBuildings.Healer);
				local desc = "Quantity of Medicine required to treat selected injuries.";
				local ret = [
					{
						id = 1,
						type = "title",
						text = "Required Medicine"
					},
					{
						id = 2,
						type = "description",
						text = desc
					}
				];
				return ret;

			case "healer.Bros":
				local tent = ::World.Camp.getBuildingByID(::Legends.Camp.CampBuildings.Healer);
				local repair = tent.getModifiers();
				local desc = "Number of people assigned to tent duty. The more assigned, the quicker injuries can be treated.";
				local ret = [
					{
						id = 1,
						type = "title"
					},
					{
						id = 2,
						type = "description",
						text = desc
					},
					{
						id = 3,
						type = "text",
						icon = "ui/icons/asset_medicine.png",
						text = "Total treatment modifier is [color=%positive%]" + repair.Craft + " units per hour[/color]"
					}
				];
				return ret;

			case "healer.Time":
				local desc = "Total number of hours required to treat all the selected injuries. Assign more people to this task to decrease the amount of time required. Some backgrounds are better than others!";
				local ret = [
					{
						id = 1,
						type = "title",
						text = "Time Required"
					},
					{
						id = 2,
						type = "description",
						text = desc
					}
				];
				return ret;

			case "healer.IntensiveCare":
				return [
					{
						id = 1,
						type = "title",
						text = "Intensive Care"
					},
					{
						id = 2,
						type = "description",
						text = "Allow the usage of extra medical attention to heal faster at the cost of additional medicine supplies. Requires the Surgeon Table upgrade."
					}
				];

			case "camp-screen.main-dialog-module.CampButton":
				return [
					{
						id = 1,
						type = "title",
						text = "Camp"
					},
					{
						id = 2,
						type = "description",
						text = "Setup camp."
					}
				];

			case "dlc_4":
				local ret = [
					{
						id = 1,
						type = "title",
						text = "Warriors of the North"
					},
					{
						id = 2,
						type = "description",
						text = "The Warriors of the North DLC adds a new human faction of northern barbarians with their own fighting style and equipment, different starting scenarios for your company, new nordic and rus inspired equipment, as well as new contracts and events."
					}
				];

				if (::Const.DLC.Wildmen == true) {
					ret[1].text += "\n\n[color=%positive%]This DLC has been installed.[/color]";
				} else {
					ret[1].text += "\n\n[color=%negative%]This DLC is missing. It\'s available for purchase on Steam and GOG! ALL DLC IS NEEDED TO PLAY LEGENDS![/color]";
				}

				ret.push({
					id = 1,
					type = "hint",
					icon = "ui/icons/mouse_left_button.png",
					text = "Open store page in browser"
				});
				return ret;

			case "dlc_6":
				local ret = [
					{
						id = 1,
						type = "title",
						text = "Blazing Deserts"
					},
					{
						id = 2,
						type = "description",
						text = "The Blazing Deserts DLC adds a new desert region to the south inspired by medieval Arabic and Persian cultures, a new late game crisis involving a holy war, a retinue of non-combat followers with which to customize your company, alchemical contraptions and primitive firearms, new human and beastly opponents, new contracts and events, and more."
					}
				];

				if (::Const.DLC.Desert == true) {
					ret[1].text += "\n\n[color=%positive%]This DLC has been installed.[/color]";
				} else {
					ret[1].text += "\n\n[color=%negative%]This DLC is missing. It\'s available for purchase on Steam and GOG! ALL DLC IS NEEDED TO PLAY LEGENDS![/color]";
				}

				ret.push({
					id = 1,
					type = "hint",
					icon = "ui/icons/mouse_left_button.png",
					text = "Open store page in browser"
				});
				return ret;

			case "dlc_8":
				local ret = [
					{
						id = 1,
						type = "title",
						text = "Of Flesh and Faith"
					},
					{
						id = 2,
						type = "description",
						text = "The free Of Flesh and Faith DLC adds two new and very unique origins for you to play as: The Anatomists and the Oathtakers. In addition, there\'s two new banners, new equipment, new backgrounds to hire and lots of new events."
					}
				];

				if (::Const.DLC.Paladins == true) {
					ret[1].text += "\n\n[color=%positive%]This DLC has been installed.[/color]";
				} else {
					ret[1].text += "\n\n[color=%negative%]This DLC is missing. It\'s available for free on Steam and GOG! ALL DLC IS NEEDED TO PLAY LEGENDS![/color]";
				}

				ret.push({
					id = 1,
					type = "hint",
					icon = "ui/icons/mouse_left_button.png",
					text = "Open store page in browser"
				});
				return ret;
		}

		return general_queryUIElementTooltipData(_entityId, _elementId, _elementOwner);
	}

	//Jimmys Tooltips cannibalized section
	local function patchTooltip(_tooltip) {
		if (_tooltip == null) {
			return _tooltip;
		}
		foreach (entry in _tooltip) {
			if (entry == null) {
				continue;
			}
			if ("text" in entry) {
				entry.text = ::Legends.tooltip(entry.text, "param" in entry ? entry.param : []);
			}
		}
		return _tooltip;
	}

	local onQueryTileTooltipData = o.onQueryTileTooltipData;
	o.onQueryTileTooltipData = function () {
		return patchTooltip(onQueryTileTooltipData());
	};

	local onQueryEntityTooltipData = o.onQueryEntityTooltipData;
	o.onQueryEntityTooltipData = function (_entityId, _isTileEntity) {
		return patchTooltip(onQueryEntityTooltipData(_entityId, _isTileEntity));
	};

	local onQueryRosterEntityTooltipData = o.onQueryRosterEntityTooltipData;
	o.onQueryRosterEntityTooltipData = function (_entityId) {
		return patchTooltip(onQueryRosterEntityTooltipData(_entityId));
	};

	local onQuerySkillTooltipData = o.onQuerySkillTooltipData;
	o.onQuerySkillTooltipData = function (_entityId, _skillId) {
		local tooltip = onQuerySkillTooltipData(_entityId, _skillId);

		if (tooltip == null) {
			local entity = ::Tactical.getEntityByID(_entityId);
			local item = entity.getItems().getItemByInstanceID(_skillId);

			if (item != null) {
				local currentItem = entity.getItems().getItemAtSlot(item.getSlotType());
				tooltip = [
					{
						id = 1,
						type = "title",
						text = "Switch to " + item.getName()
					},
					{
						id = 2,
						type = "description",
						text = "Quickly switch to another item from your bag"
					},
					{
						id = 3,
						type = "text",
						text = "Costs [b][color=%positive%] " + entity.getItems().getActionCost(currentItem != null ? [currentItem, item] : [item]) + "[/color][/b] AP to switch"
					}
				];
			}
		}

		return patchTooltip(tooltip);
	};

	local onQueryStatusEffectTooltipData = o.onQueryStatusEffectTooltipData;
	o.onQueryStatusEffectTooltipData = function (_entityId, _statusEffectId) {
		return patchTooltip(onQueryStatusEffectTooltipData(_entityId, _statusEffectId));
	};

	local onQuerySettlementStatusEffectTooltipData = o.onQuerySettlementStatusEffectTooltipData;
	o.onQuerySettlementStatusEffectTooltipData = function (_statusEffectId) {
		return patchTooltip(onQuerySettlementStatusEffectTooltipData(_statusEffectId));
	};

	local onQueryUIItemTooltipData = o.onQueryUIItemTooltipData;
	o.onQueryUIItemTooltipData = function (_entityId, _itemId, _itemOwner) {
		return patchTooltip(onQueryUIItemTooltipData(_entityId, _itemId, _itemOwner));
	};

	local onQueryUIPerkTooltipData = o.onQueryUIPerkTooltipData;
	o.onQueryUIPerkTooltipData = function (_entityId, _perkId) {
		return patchTooltip(onQueryUIPerkTooltipData(_entityId, _perkId));
	};

	local onQueryUIElementTooltipData = o.onQueryUIElementTooltipData;
	o.onQueryUIElementTooltipData = function (_entityId, _elementId, _elementOwner) {
		return patchTooltip(onQueryUIElementTooltipData(_entityId, _elementId, _elementOwner));
	};

	o.onQueryFollowerTooltipData = function (_followerID) {
		if (typeof _followerID == "integer") {
			local ret = [
				{
					id = 1,
					type = "title",
					text = "Free Space"
				},
				{
					id = 4,
					type = "description",
					text = "There\'s space here to buy more equipment for your company specialists to use."
				},
				{
					id = 1,
					type = "hint",
					icon = "ui/icons/mouse_left_button.png",
					text = "Buy Equipment"
				}
			];
			return patchTooltip(ret);
		} else {
			local p = ::World.Retinue.getFollower(_followerID);
			return patchTooltip(p.getTooltip());
		}
	};

	o.onQueryUIProfessionTooltipData <- function (_entityId, _professionId) {
		return patchTooltip(::TooltipEvents.general_queryUIProfessionTooltipData(_entityId, _professionId));
	};
});
