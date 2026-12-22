::mods_hookBaseClass("crafting/blueprint", function (o) {
	while (!("ID" in o.m)) o = o[o.SuperName];

	o.m.PreviewSkills <- [];
	o.m.BlueprintType <- "Crafting";
	o.m.CraftMultiplier <- 1.0;

	o.create = function () {
		if ("ItemScript" in this.m) {
			this.m.PreviewCraftable = ::new(this.m.ItemScript);
			this.init(this.m.Ingredients);
			local requirements = [];
			if (this.m.ProfessionRequired) {
				requirements.push(::Legends.Professions.new(this.m.Category));
			}
			if ("AlternativeRequirements" in this.m) {
				requirements.extend(this.m.AlternativeRequirements.map(@(_reqArray)(_reqArray[1].new(_reqArray[0]))));
			}
			if (requirements.len()) {
				if (this.m.RequireAll) {
					this.initSkills(requirements);
				} else {
					this.initSkillsOneOf(requirements);
				}
			}
		}
	}

	o.getItemType <- function () {
		return this.m.PreviewCraftable.getItemType();
	}

	o.getCategory <- function () {
		return "Category" in this.m ? this.m.Category : "Other";
	}

	o.getCrafts <- function () {
		return "Crafts" in this.m ? this.m.Crafts : 1;
	}

	o.getCostForCraft <- function () {
		local modifier = 1.0;

		foreach (reqGroup in this.m.PreviewSkills) {
			foreach (skillInstance in reqGroup.Instances) {
				local skillID = skillInstance.getID(); // switcheroo for enchanting - we require vala but assist with enchanters assistant
				if (skillID == ::Legends.Backgrounds.getID(::Legends.Background.LegendVala)) {
					skillID = ::Legends.Professions.getID(::Legends.Profession.LegendEnchantersAssistant);
				}

				local professionDef = ::Legends.Professions.findById(skillID);
				if (professionDef != null) {
					local effect = ::World.Assets.m.ProfessionEffect[professionDef.Const];
					if (effect > 0) {
						modifier /= effect;
					}
				}
			}
		}
		return this.getCost() * this.m.CraftMultiplier * modifier;
	}

	o.getIcon = function () {
		if (::Legends.S.oneOf(this.m.PreviewCraftable.getIcon(), "layers/named_icon_glow.png", "layers/legendary_icon_glow.png")) {
			return this.m.PreviewCraftable.m.Icon;
		}
		return this.m.PreviewCraftable.getIcon();
	}

	o.getTooltipForComponent = function (_idx) {
		if (_idx > this.m.PreviewComponents.len() - 1) {
			this.logError("Out of bound error on blueprint :: " + this.m.ID);
			return null;
		}

		return this.m.PreviewComponents[_idx].Instance.getTooltip();
	}

	o.getTooltipForSkill <- function (_idx) {
		foreach (c in this.m.PreviewSkills) {
			foreach (s in c.Instances) {
				if (s.getID() == _idx) {
					local tooltip = s.getTooltip();
					if (tooltip[0].text.find("Background:") != null) {
						tooltip.push({
							id = 2,
							type = "description",
							text = "Requires a " + tooltip[0].text.slice(tooltip[0].text.find("Background:") + 12) + " to craft."
						});
					}
					return tooltip;
				}
			}
		}

		return null;
	}

	o.init = function (_comps) {
		foreach (i in _comps) {
			local c = this.new(i.Script);
			local pc = {
				Name = i.Script,
				Num = i.Num,
				Instance = c
			};

			this.m.PreviewComponents.push(pc);
		}
	}

	o.initSkills <- function (_skills) {
		foreach (skill in _skills) {
			this.m.PreviewSkills.push({
				Instances = [skill]
			});
		}
	}

	o.initSkillsOneOf <- function (_skills) {
		this.m.PreviewSkills.push({
			Instances = _skills
		});
	}

	o.requirementsMet <- function (_ids) {
		local roster = ::World.getPlayerRoster().getAll();

		foreach (bro in roster) {
			foreach (id in _ids) {
				if (bro.getSkills().hasSkill(id)) {
					return true;
				}
			}
		}

		local town = ::World.State.getCurrentTown();
		if (town != null) {
			local buildingID = ::MSU.isKindOf(town, "city_state") ? "building.taxidermist_oriental" : "building.taxidermist";
			local taxidermist = town.getBuilding(buildingID);
			if (taxidermist != null && _ids.filter(@(_, _id)(_id == ::Legends.Professions.getID(taxidermist.m.TaxidermistSpecialization))).len() > 0) {
				return true;
			}
		}

		return false;
	}

	o.getIngredientStashes <- function () {
		return [::World.Assets.getStash()];
	}

	o.getIngredientsMap <- function () {
		local itemsMap = {};

		foreach (stash in this.getIngredientStashes()) {
			foreach (id, num in stash.getNumItemsMap(true)) {
				itemsMap[id] <- (id in itemsMap ? itemsMap[id] : 0) + num;
			}
		}

		return itemsMap;
	}

	o.isPartlyCraftable <- function () {
		local itemsMap = this.getIngredientsMap();

		foreach (c in this.m.PreviewSkills) {
			local ids = [];

			foreach (s in c.Instances) {
				ids.push(s.getID());
			}

			if (this.requirementsMet(ids)) {
				return true;
			}
		}

		foreach (c in this.m.PreviewComponents) {
			local num = 0;

			if (c.Instance.getID() in itemsMap) {
				num = itemsMap[c.Instance.getID()];
			}

			if (num >= c.Num) {
				return true;
			}
		}

		return false;
	}

	o.isCraftable = function () {
		local itemsMap = this.getIngredientsMap();

		foreach (c in this.m.PreviewComponents) {
			local num = 0;

			if (c.Instance.getID() in itemsMap) {
				num = itemsMap[c.Instance.getID()];
			}

			if (num < c.Num) {
				return false;
			}
		}

		foreach (c in this.m.PreviewSkills) {
			local ids = [];

			foreach (s in c.Instances) {
				ids.push(s.getID());
			}

			if (!this.requirementsMet(ids)) {
				return false;
			}
		}

		return true;
	}

	o.isQualified = function () {
		if (this.m.TimesCrafted >= 1) {
			return true;
		}

		if (::Legends.Mod.ModSettings.getSetting("ShowBlueprintsWhen").getValue() == "Always") {
			return true;
		}
		if (::Legends.Mod.ModSettings.getSetting("ShowBlueprintsWhen").getValue() == "One Ingredient Available") {
			return this.isPartlyCraftable();
		}

		return this.isCraftable();
	}

	o.getUIData = function () {
		local preview = this.m.PreviewCraftable;
		this.applyBasicPaint(preview);

		local ret = {
			ID = this.getID(),
			Name = this.getName(),
			Description = this.getDescription(),
			ImagePath = this.getIcon(),
			LargeImagePath = this.getIconLarge() != null ? this.getIconLarge(): this.getIcon(),
			IconOverlay = preview.getIconOverlay(),
			Ingredients = this.getIngredients(),
			Cost = this.getCost(),
			IsCraftable = this.isCraftable(),
			Type = this.getItemType(),
			Category = this.getCategory(),
			Crafts = this.getCrafts(),
		};

		ret.isAmountShown <- preview.isAmountShown();
		if (preview.isAmountShown()) {
			ret.Amount <- preview.getAmountString();
		}
		return ret;
	}

	o.getIngredients = function () {
		local ret = [];
		local itemsMap = this.getIngredientsMap();

		foreach (c in this.m.PreviewSkills) {
			local groupIDs = [];
			foreach (s in c.Instances) {
				groupIDs.push(s.getID());
			}
			foreach (s in c.Instances) {
				ret.push({
					InstanceID = s.getID(),
					ImagePath = s.getIconColored(),
					IsMissing = !this.requirementsMet(groupIDs),
					IsSkill = 1
				});
			}
		}

		foreach (i, c in this.m.PreviewComponents) {
			local num = 0;

			if (c.Instance == null) {
				local name = "";

				if (c.Name != null) {
					name = c.Name;
				}

				this.logInfo("ERROR, blueprint instance is null. item name = " + name);
				continue;
			}

			if (c.Instance.getID() in itemsMap) {
				num = itemsMap[c.Instance.getID()];
			}

			ret.push({
				InstanceID = i,
				ImagePath = c.Instance.getIcon(),
				IsMissing = c.Num > num,
				Num = c.Num,
				InvTotal = num,
				IsSkill = 0
			});
		}

		return ret;
	}

	o.craft = function () {
		if (!this.isQualified()) {
			return;
		}

		this.updateAchievement("IMadeThis", 1, 1);
		local stash = ::World.Assets.getStash();
		local stashes = this.getIngredientStashes();

		foreach (c in this.m.PreviewComponents) {
			for (local j = 0; j < c.Num; j++) {
				local item = null;
				local itemStash = null;

				foreach (s in stashes) {
					item = s.getItemByID(c.Instance.getID());

					if (item != null) {
						itemStash = s;
						break;
					}
				}

				if (item == null) {
					break;
				}

				if (::World.Assets.m.ProfessionEffect.LegendThrifty <= 0 || item.getMagicNumber() > ::World.Assets.m.ProfessionEffect.LegendThrifty * 100) {
					if ("Uses" in item.m && item.m.Uses > 1) {
						item.m.Uses -= 1;
					} else {
						itemStash.remove(item);
					}
				} else {
					item.setMagicNumber(::Math.rand(1, 100));
				}
			}
		}

		++this.m.TimesCrafted;

		if (::Legends.S.oneOf(this.getItemType(), ::Const.Items.ItemType.Ammo, ::Const.Items.ItemType.Armor, ::Const.Items.ItemType.Helmet, ::Const.Items.ItemType.Shield, ::Const.Items.ItemType.Weapon)) {
			::World.Assets.addBusinessReputation(::World.Assets.m.ProfessionEffect.LegendPersonalSeal * this.m.Cost * 0.01);
		}

		this.onCraft(stash);
	}

	o.onCraft = function (_stash) {
		if ("ItemScript" in this.m) {
			for (local i = 0; i < this.m.Crafts; i++) {
				local item = ::new(this.m.ItemScript);
				this.applyBasicPaint(item);
				_stash.add(item);
			}
		}
	}

	o.onEnchant <- function (_upgraded) {}

	o.applyBasicPaint <- function (_item) {
		if ("PaintInCompanyColors" in this.m) {
			_item.onPaintInCompanyColors();
		} else if (::Legends.Array.any(["shield", "weapon", "legend_armor", "legend_armor_upgrade", "legend_helmet", "legend_helmet_upgrade"], @(_type)(::isKindOf(_item, _type))) && _item.m.Variants.len()) {
			_item.setVariant(_item.m.Variants[0]);
		} else {
			_item.setVariant(0);
		}
	}
});
