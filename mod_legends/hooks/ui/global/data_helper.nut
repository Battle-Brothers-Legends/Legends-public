::mods_hookNewObjectOnce("ui/global/data_helper", function(o) {
	o.m.ArmorFilter <- null; // used by armor filter

	o.filterArmorFromStashToUIData <- function() // used by armor filter
    {
        if (::Stash.isLocked())
            return null;

        if (this.m.ArmorFilter == null)
            return this.convertStashToUIData(false, ::Const.Items.ItemFilter.Armor);

        local items = ::Stash.getItems();

        if (items == null)
        	return null;

        if(this.m.ArmorFilter.Armor.len() == 0 && this.m.ArmorFilter.Helmet.len() == 0)
			return array(items.len(), null); // no filter is checked so there is nothing to see

        local i, result = [], includedBaseHelmet = false, includedBaseArmor = false;
        local hasArmor = this.m.ArmorFilter.Armor.len() > 0, hasHelmet = this.m.ArmorFilter.Helmet.len() > 0;
        if (hasArmor) {
        	i = this.m.ArmorFilter.Armor.find(-1);
	        if (i != null)
	        	includedBaseArmor = this.m.ArmorFilter.Armor.remove(i) != null;
        }

        if (hasHelmet) {
        	i = this.m.ArmorFilter.Helmet.find(-1);
	        if (i != null)
	        	includedBaseHelmet = this.m.ArmorFilter.Helmet.remove(i) != null;
        }

        foreach (item in items)
        {
        	if (item != null && hasArmor && item.isItemType(::Const.Items.ItemType.Armor)) {
        		if (::isKindOf(item, "armor") && !includedBaseArmor)
        			continue;
        		else if (::isKindOf(item, "legend_armor_upgrade") && this.m.ArmorFilter.Armor.find(item.m.Type) == null)
        			continue;
        	}
        	else if (item != null && hasHelmet && item.isItemType(::Const.Items.ItemType.Helmet)) {
        		if (::isKindOf(item, "helmet") && !includedBaseHelmet)
        			continue;
        		else if (::isKindOf(item, "legend_helmet_upgrade") && this.m.ArmorFilter.Helmet.find(item.m.Type) == null)
        			continue;
        	}
        	else {
        		result.push(null);
        		continue;
        	}

			result.push(this.convertItemToUIData(item, true, ::Const.UI.ItemOwner.Stash));
        }

        return result;
    }

	o.addProfessionsToUIData <- function ( _entity, _professions, _target )	{
		foreach( p in _professions ) {
			_target.push(p.getID());
		}
	}

	o.convertProfessionToUIData <- function ( _professionId )	{
		local profession = ::Legends.Professions.findById(_professionId);

		if (profession != null)	{
			return {
				id = profession.ID,
				name = profession.Name,
				description = profession.Tooltip,
				imagePath = profession.Icon
			};
		}

		return null;
	}

    local convertStashToUIData = o.convertStashToUIData; // used by armor filter
    o.convertStashToUIData = function(_ignoreLocked = false, _filter = 0)
    {
        if (this.m.ArmorFilter != null && _filter == ::Const.Items.ItemFilter.Armor)
            return this.filterArmorFromStashToUIData();

        return convertStashToUIData(_ignoreLocked, _filter);
    }

	o.convertCampaignStorageToUIData = function ( _meta )
	{
		local d;
		d = " (" + ::Const.Strings.Difficulty[_meta.getInt("difficulty2")] + "/" + ::Const.Strings.Difficulty[_meta.getInt("difficulty")];

		if (_meta.getInt("ironman") == 1)
		{
			d = d + " Ironman";
		}

		d = d + ")";

		local legendsVersionText = "";
		if (_meta.getString("legendsVersion") == "")
		{
			legendsVersionText = "";
		}
		else
		{
			legendsVersionText = "Legends Version: " + _meta.getString("legendsVersion");
		}

		return {
			fileName = _meta.getFileName(),
			name = _meta.getName(),
			groupName = _meta.getString("groupname"),
			banner = _meta.getString("banner"),
			dayName = "Day " + _meta.getInt("days") + d,
			creationDate = _meta.getCreationDate(),
			isIncompatibleVersion = _meta.getVersion() < 33 || _meta.getVersion() > ::Const.Serialization.Version || !::Const.DLC.isCompatible(_meta),
			isIronman = _meta.getInt("ironman") == 1,
			legendsVersion = legendsVersionText,
		};
	}

	o.convertHireRosterToUIData = function ( _rosterID )
	{
		local result = [];
		local roster = ::World.getRoster(_rosterID);

		if (roster == null)
			return null;

		local entities = roster.getAll();

		if (entities != null)
		{
			local result = [];

			foreach( entity in entities )
			{
				if (entity.isStabled())
				{
					continue;
				}
				result.push(this.convertEntityHireInformationToUIData(entity));
			}

			return result;
		}

		return null;
	}

	o.convertStablesRosterToUIData <- function ( _rosterID )
	{
		local result = [];
		local roster = ::World.getRoster(_rosterID);

		if (roster == null)
		{
			return null;
		}

		local entities = roster.getAll();

		if (entities != null)
		{
			local result = [];

			foreach( entity in entities )
			{
				if (!entity.isStabled())
				{
					continue;
				}
				result.push(this.convertEntityHireInformationToUIData(entity));
			}

			return result;
		}

		return null;
	}

	local convertAssetsInformationToUIData = o.convertAssetsInformationToUIData;
	o.convertAssetsInformationToUIData = function ()
	{
		local result = convertAssetsInformationToUIData();
		result.SuppliesMax <- ::World.Assets.getMaxArmorParts();
		result.AmmoMax <- ::World.Assets.getMaxAmmo();
		result.MedicineMax <- ::World.Assets.getMaxMedicine();

		return result;
	}

	local convertEntityToUIData = o.convertEntityToUIData;
	o.convertEntityToUIData = function ( _entity, _activeEntity )
	{
		local result = convertEntityToUIData(_entity, _activeEntity);
		result.perkTree <- [];
		result.professions <- [];
		result.professionTree <- [];

		if (_entity.getBackground() != null) {
			this.addProfessionsToUIData(_entity, _entity.getSkills().query(::Const.SkillType.Profession, true), result.professions);
			result.perkTree = _entity.getBackground().getPerkTree();
			result.professionTree = ::Legends.Professions.Branches.getTree(_entity);
			local perkPlan = _entity.getPerkPlan();
			result.PerksPlan <- perkPlan;
			local professionPlan = _entity.getProfessionPlan();
			result.ProfessionPlan <- professionPlan;

			local plannedCount = 0;
    		local tentativeCount = 0;
    		foreach(state in perkPlan) {
        		if (state == 1) plannedCount++;
        		else if (state == 2) tentativeCount++;
    		}
			
			local currentLevel = _entity.getLevel();
			local vetLevelsPerPerk = _entity.getVeteranPerks();
			local perksFromLevels = ((currentLevel <= ::Const.XP.MaxLevelWithPerkpoints) ? currentLevel : (::Const.XP.MaxLevelWithPerkpoints + ::Math.floor((currentLevel - ::Const.XP.MaxLevelWithPerkpoints) / vetLevelsPerPerk)));
			local pointsRequired = perksFromLevels - _entity.getPerkPoints() + plannedCount;
			pointsRequired -= (::Legends.Perks.has(_entity, ::Legends.Perk.Student) && currentLevel < 12 && pointsRequired > 12) ? 1 : 0;
			local requiredLevel = (pointsRequired <= ::Const.XP.MaxLevelWithPerkpoints) ? pointsRequired : ::Const.XP.MaxLevelWithPerkpoints + ((pointsRequired - ::Const.XP.MaxLevelWithPerkpoints) * vetLevelsPerPerk);
			result.PlannedLevelRequired <- ::Math.max(1, requiredLevel);
    		result.TentativePerksCount <- tentativeCount;
			result.BooksRead <- _entity.getFlags().getAsInt("LegendsSkillBookCount") + " / 1";
			result.ScrollsRead <- _entity.getFlags().getAsInt("LegendsScrollCount") + " / " + (::Legends.Traits.has(_entity, ::Legends.Trait.Bright) ? 2 : (::Legends.Traits.has(_entity, ::Legends.Trait.Dumb) ? 0 : 1));

			plannedCount = 0;
    		tentativeCount = 0;
    		foreach(state in professionPlan) {
        		if (state == 1) plannedCount++;
        		else if (state == 2) tentativeCount++;
    		}
			local professionLevel = _entity.getProfessionLevel();
			local professionLevels = ::Legends.Professions.Exp.Levels;
			local pointsRequired = plannedCount + professionLevel - _entity.getProfessionPoints();
			pointsRequired -= (::Legends.Professions.has(_entity, ::Legends.Profession.LegendScholar) && professionLevel < 12 && pointsRequired > ::Legends.Professions.Exp.ScholarPointLevel) ? 1 : 0;
			::Legends.Professions.Exp.ScholarPointLevel
			result.PlannedProfessionLevelRequired <- pointsRequired;
			result.ProfessionExperience <- professionLevel < professionLevels.len() ? professionLevel + " (" + ::Math.floor(_entity.getProfessionExp() * 100 / professionLevels[professionLevel]) + "%)" : professionLevel.tostring();
    		result.TentativeProfessionCount <- tentativeCount;

			// Camp assignment and working speeds for the Professions tab, injuries slow the work at dangerous stations
			if ("Camp" in ::World && ::World.Camp != null) {
				local campStation = ::Legends.Professions.getCampStation(_entity);
				local assignment = ::World.Camp.getBuildingByID(campStation);
				result.CampAssignment <- assignment == null ? null : { Name = assignment.getName(), Banner = assignment.getBanner(_entity) };
				result.CampWorkSpeeds <- [];
				foreach (station in ::Legends.Professions.Exp.Stations) {
					local tent = ::World.Camp.getBuildingByID(station.ID);
					if (tent == null) {
						continue;
					}
					result.CampWorkSpeeds.push({
						Name = station.Name,
						Icon = station.Icon,
						Speed = ::Math.round((1.0 + _entity.getCurrentProperties().Modifiers[station.Modifier]) * tent.getWorkEfficiency(_entity) * 100),
						IsAssigned = station.ID == campStation
					});
				}
			}
		}

		return result;
	}

	local convertEntityHireInformationToUIData = o.convertEntityHireInformationToUIData;
	o.convertEntityHireInformationToUIData = function ( _entity )
	{
		local result = convertEntityHireInformationToUIData(_entity);
		result.Talents <- _entity.getHiringTalents();
		result.perkTree <- _entity.getBackground().getPerkTree();
		result.professionTree <- ::Legends.Professions.Branches.getTree(_entity);
		result.Attributes <- _entity.getHiringAttributes();
		return result;
	}

	local addCharacterToUIData = o.addCharacterToUIData;
	o.addCharacterToUIData = function ( _entity, _target ) {
		addCharacterToUIData(_entity, _target);
		_target.professionPoints <- _entity.getProfessionPoints();
		_target.professionPointsSpent <- _entity.getProfessionPointsSpent();
		if (_entity.getBackground() != null)
		{
			_target.background <- _entity.getBackground().getID();
		}
		else
		{
			_target.background <- "";
		}
		_target.inReserves <- _entity.isInReserves();
		_target.stabled <- _entity.isStabled();
		_target.riderID <- _entity.getRiderID();
	}

	o.addStatsToUIData = function ( _entity, _target )
	{
		local properties = _entity.getCurrentProperties();
		_target.hitpoints <- _entity.getHitpoints();
		_target.hitpointsMax <- _entity.getHitpointsMax();
		_target.hitpointsTalent <- _entity.getTalents()[::Const.Attributes.Hitpoints];
		_target.fatigue <- _entity.getFatigue();
		_target.fatigueMax <- _entity.getFatigueMax();
		_target.fatigueTalent <- _entity.getTalents()[::Const.Attributes.Fatigue];
		_target.initiative <- _entity.getInitiative();
		_target.initiativeMax <- ::Const.CharacterMaxValue.Initiative;
		_target.initiativeTalent <- _entity.getTalents()[::Const.Attributes.Initiative];
		_target.bravery <- _entity.getBravery();
		_target.braveryMax <- ::Const.CharacterMaxValue.Bravery;
		_target.braveryTalent <- _entity.getTalents()[::Const.Attributes.Bravery];
		_target.meleeSkill <- properties.getMeleeSkill();
		_target.meleeSkillMax <- ::Const.CharacterMaxValue.MeleeSkill;
		_target.meleeSkillTalent <- _entity.getTalents()[::Const.Attributes.MeleeSkill];
		_target.rangeSkill <- properties.getRangedSkill();
		_target.rangeSkillMax <- ::Const.CharacterMaxValue.RangedSkill;
		_target.rangeSkillTalent <- _entity.getTalents()[::Const.Attributes.RangedSkill];
		_target.meleeDefense <- properties.getMeleeDefense();
		_target.meleeDefenseMax <- ::Const.CharacterMaxValue.MeleeDefense;
		_target.meleeDefenseTalent <- _entity.getTalents()[::Const.Attributes.MeleeDefense];
		_target.rangeDefense <- properties.getRangedDefense();
		_target.rangeDefenseMax <- ::Const.CharacterMaxValue.RangedDefense;
		_target.rangeDefenseTalent <- _entity.getTalents()[::Const.Attributes.RangedDefense];
		_target.actionPoints <- _entity.getActionPoints();
		_target.actionPointsMax <- _entity.getActionPointsMax();
		_target.morale <- _entity.getMoraleState();
		_target.moraleMax <- ::Const.MoraleState.COUNT - 1;
		_target.moraleLabel <- ::Const.MoraleStateName[_entity.getMoraleState()];
		if(::Legends.Mod.ModSettings.getSetting("ShowPotentialOnBars").getValue() && _entity.getLevel() < 12){
			_target.potentials <- {
                hitpoints = ::Legends.Player.getStatPotential(_entity, ::Const.Attributes.Hitpoints).avg,
                fatigue = ::Legends.Player.getStatPotential(_entity, ::Const.Attributes.Fatigue).avg,
                bravery = ::Legends.Player.getStatPotential(_entity, ::Const.Attributes.Bravery).avg,
                initiative = ::Legends.Player.getStatPotential(_entity, ::Const.Attributes.Initiative).avg,
                meleeSkill = ::Legends.Player.getStatPotential(_entity, ::Const.Attributes.MeleeSkill).avg,
                rangeSkill = ::Legends.Player.getStatPotential(_entity, ::Const.Attributes.RangedSkill).avg,
                meleeDefense = ::Legends.Player.getStatPotential(_entity, ::Const.Attributes.MeleeDefense).avg,
                rangeDefense = ::Legends.Player.getStatPotential(_entity, ::Const.Attributes.RangedDefense).avg
            };
		}

		local dm = 1.0;
		dm *= (_entity.isArmedWithMeleeWeapon() || _entity.getSkills().hasActive(::Legends.Active.HandToHand)) ? properties.MeleeDamageMult : 1.0;
		dm *= (_entity.isArmedWithMeleeWeapon() || _entity.getSkills().hasActive(::Legends.Active.HandToHand)) ? properties.RangedDamageMult : 1.0;

		local damageMin = properties.getRegularDamageAverage() * dm;
		local damageMax = ::Const.CharacterMaxValue.RegularDamage;

		local shouldbreak = false;
		foreach (slot in _entity.getSkills().getSkillsSortedByItems(::Const.SkillType.Active))
		{
			foreach (active in slot)
			{
				if (active.isAttack() && !active.isHidden())
				{
					local p = _entity.getSkills().buildPropertiesForUse(active, null);
					damageMin = ::Math.floor(p.DamageRegularMin * p.DamageRegularMult * p.DamageTotalMult * (active.isRanged() ? p.RangedDamageMult : p.MeleeDamageMult) * p.DamageTooltipMinMult);
					damageMax = ::Math.floor(p.DamageRegularMax * p.DamageRegularMult * p.DamageTotalMult * (active.isRanged() ? p.RangedDamageMult : p.MeleeDamageMult) * p.DamageTooltipMaxMult);
					::Math.floor(p.DamageRegularMin * p.DamageRegularMult * p.DamageTotalMult * p.MeleeDamageMult);
					shouldbreak = true;
					break;
				}
			}
			if (shouldbreak)
			{
				break;
			}
		}


		_target.regularDamage <- damageMin;
		_target.regularDamageMax <- damageMax;
		_target.regularDamageLabel <- damageMin + " - " + damageMax;
		_target.armorHead <- _entity.getArmor(::Const.BodyPart.Head);
		_target.armorHeadMax <- _entity.getArmorMax(::Const.BodyPart.Head);
		_target.armorHeadTalent <- 0;
		_target.armorBody <- _entity.getArmor(::Const.BodyPart.Body);
		_target.armorBodyMax <- _entity.getArmorMax(::Const.BodyPart.Body);
		_target.armorBodyTalent <- 0;
		_target.block <- properties.getBlock();
		_target.blockMax <- ::Const.CharacterMaxValue.Block;
		_target.blockLabel <- "" + properties.getBlock();
		_target.chanceToHitHead <- properties.getHitchance(::Const.BodyPart.Head);
		_target.chanceToHitHeadMax <- ::Const.CharacterMaxValue.Hitchance;
		_target.chanceToHitHeadLabel <- properties.getHitchance(::Const.BodyPart.Head) + "%";
		_target.sightDistance <- properties.getVision();
		_target.sightDistanceMax <- ::Const.CharacterMaxValue.Vision;
	}


	o.convertPerksToUIData = function () {
		return ::Const.Perks.PerksTreeTemplate;
	}

	o.convertProfessionsToUIData <- function ()	{
		return ::Legends.Professions.ProfessionsTreeTemplate;
	}

	local convertItemToUIData = o.convertItemToUIData;
	o.convertItemToUIData = function ( _item, _forceSmallIcon, _owner = null)
	{
		if (_item == null)
			return null;

		local result = convertItemToUIData(_item, _forceSmallIcon, _owner);
		if (result == null)
			return null;

		result.salvage <- _item.isToBeSalvaged();
		result.automationState <- ::Legends.Inventory.getCompositeAutomationState(_item);
		result.upgrades <- _item.getUpgrades();
		if (result.slot == "accessory" && _item.m != null && _item.m.ShowOnCharacter != null) {
			result.showOnCharacter <- _item.m.ShowOnCharacter;
			result.accessoryVisible <- _item.isAccessoryVisible();
		}
		return result;
	}

	o.convertRepairItemsToUIData <- function ( _items, _target, _owner = null, _filter = 0 )
	{
		if (_filter == 0)
		{
			_filter = ::Const.Items.ItemFilter.All;
		}

		if (_items == null || _items.len() == 0)
		{
			return;
		}

		for( local i = 0; i < _items.len(); i = ++i )
		{
			if (_items[i] != null && _filter == 99 && _items[i].Bro != null)
			{
				local r = this.convertItemToUIData(_items[i].Item, true, _owner);
				r.bro <- _items[i].Bro;
				_target.push(r);
			}
			else if (_items[i] != null && (_items[i].Item.getItemType() & _filter) != 0)
			{
				local r = this.convertItemToUIData(_items[i].Item, true, _owner);
				r.bro <- _items[i].Bro;
				_target.push(r);
			}
			else
			{
				_target.push(null);
			}
		}
	}
});
