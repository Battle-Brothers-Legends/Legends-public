if (!("Essence" in ::Legends)) {
	::Legends.Essence <- {};
}

// A champion beast drops an Essence
// From: IDs of the regular items, Script/ID: the named item they become
::Legends.Essence.Types <- {};
::Legends.Essence.Names <- {};

local add = function (_type, _name, _rules) {
	::Legends.Essence.Names[_type] <- _name;
	::Legends.Essence.Types[_type] <- _rules;
};
local rule = function (_from, _script, _id) {
	return { From = typeof _from == "array" ? _from : [_from], Script = "scripts/items/" + _script, ID = _id };
};

local alpTrophy = rule("accessory.alp_trophy", "accessory/named/legend_named_alp_trophy_item", "accessory.legend_named_alp_trophy");
local basiliskTrophy = rule("accessory.legend_basilisk_trophy", "accessory/named/legend_named_basilisk_trophy_item", "accessory.legend_named_basilisk_trophy");
local basiliskCloak = rule("legend_armor.body.legend_basilisk_cloak", "legend_armor/named/legend_named_basilisk_cloak", "legend_armor.body.legend_named_basilisk_cloak");
local hyenaFur = rule("legend_armor.body.legend_hyena_fur_cloak", "legend_armor/named/legend_named_hyena_fur_cloak", "legend_armor.body.legend_named_hyena_fur_cloak");
local unholdFur = rule("legend_armor.body.legend_unhold_fur_cloak", "legend_armor/named/legend_named_unhold_fur_cloak", "legend_armor.body.legend_named_unhold_fur_cloak");
local bonePlatings = rule("legend_armor_upgrade.body.legend_bone_platings", "legend_armor/named/legend_named_bone_platings_upgrade", "legend_armor_upgrade.body.legend_named_bone_platings");
local lindwurmShield = rule("shield.craftable_lindwurm", "shields/named/named_lindwurm_shield", "shield.named_lindwurm");

add("alps", "Alp", [alpTrophy]);
add("alps_demon", "Demon Alp", [
	rule("accessory.legend_demonalp_trophy", "accessory/named/legend_named_demonalp_trophy_item", "accessory.legend_named_demonalp_trophy"),
	rule("armor.head.legend_helmet_demon_alp_helmet", "legend_helmets/named/legend_named_demon_alp_helmet", "armor.head.legend_named_demon_alp_helmet")
]);
add("basilisks", "Basilisk", [basiliskTrophy, basiliskCloak]);
add("basilisks_sentry", "Basilisk Sentry", [basiliskTrophy, basiliskCloak]);
add("direwolves", "Direwolf", [
	rule("legend_armor.body.legend_direwolf_pelt_cloak", "legend_armor/named/legend_named_direwolf_pelt_cloak", "legend_armor.body.legend_named_direwolf_pelt_cloak")
]);
add("direwolves_white", "White Direwolf", [
	rule("legend_armor.body.legend_armor_white_wolf_pelt_cloak", "legend_armor/named/legend_named_white_wolf_pelt_cloak", "legend_armor.body.legend_named_white_wolf_pelt_cloak"),
	rule("armor.head.legend_helmet_white_wolf_helm", "legend_helmets/named/legend_named_white_wolf_helm", "armor.head.legend_named_white_wolf_helm")
]);
add("ghouls", "Nachzehrer", [
	rule("accessory.ghoul_trophy", "accessory/named/legend_named_ghoul_trophy_item", "accessory.legend_named_ghoul_trophy")
]);
add("ghouls_skin", "Skin Ghoul", [
	rule("armor.head.legend_helmet_nach_helm", "legend_helmets/named/legend_named_nach_helm", "armor.head.legend_named_nach_helm"),
	rule("legend_armor.body.legend_armor_skin", "legend_armor/legendary/legend_skin_armor", "legend_armor.body.legend_skin_armor")
]);
add("hyenas", "Hyena", [hyenaFur]);
add("hyenas_raging", "Raging Hyena", [hyenaFur]);
add("kraken", "Kraken", [
	rule("legend_armor_upgrade.body.legend_horn_plate", "legend_armor/named/legend_named_horn_plate_upgrade", "legend_armor_upgrade.body.legend_named_horn_plate"),
	rule("legend_armor_upgrade.body.legend_armor_pauldrons_kraken", "legend_armor/named/legend_named_pauldrons_kraken", "legend_armor_upgrade.body.legend_named_pauldrons_kraken"),
	rule("legend_armor.body.legend_armor_horn_plate", "legend_armor/plate/legend_armor_horn_plate_named", "legend_armor.body.legend_armor_horn_plate_named"),
	rule("shield.craftable_kraken", "shields/special/legend_craftable_kraken_shield", "shield.legend_craftable_kraken")
]);
add("lindwurms", "Lindwurm", [
	rule("legend_armor.body.lindwurm_scales", "legend_armor/named/legend_named_lindwurm_scales_cloak", "legend_armor.body.legend_named_lindwurm_scales_cloak"),
	rule("legend_armor.body.legend_armor_lindwurm_scale", "legend_armor/named/legend_lindwurm_scale_armor", "legend_armor.body.legend_lindwurm_scale_armor"),
	rule("armor.head.legend_helmet_lindwurm_helmet", "legend_helmets/named/legend_named_lindwurm_helmet", "armor.head.legend_named_lindwurm_helmet"),
	lindwurmShield
]);
add("lindwurms_stoll", "Stollwurm", [
	rule("legend_armor.body.legend_stollwurm_scales", "legend_armor/named/legend_named_stollwurm_scales_cloak", "legend_armor.body.legend_named_stollwurm_scales_cloak"),
	rule("armor.head.legend_helmet_lindwurm_helm", "legend_helmets/named/legend_named_stollwurm_helm", "armor.head.legend_named_stollwurm_helm"),
	lindwurmShield
]);
add("schrats", "Schrat", [
	rule("shield.craftable_schrat", "shields/special/legend_craftable_schrat_shield", "shield.legend_craftable_schrat")
]);
add("schrats_greenwood", "Greenwood Schrat", [
	rule("shield.legend_greenwood_schrat", "shields/special/legend_craftable_greenwood_schrat_shield", "shield.legend_craftable_greenwood_schrat")
]);
add("serpents", "Serpent", [
	rule("legend_armor.body.serpent_skin", "legend_armor/named/legend_named_serpent_skin_cloak", "legend_armor.body.legend_named_serpent_skin_cloak")
]);
add("spiders", "Webknecht", [
	rule("legend_armor_upgrade.body.legend_light_padding_replacement", "legend_armor/named/legend_named_light_padding_replacement_upgrade", "legend_armor_upgrade.body.legend_named_light_padding_replacement")
]);
add("spiders_redback", "Redback Webknecht", [
	rule("weapon.legend_redback_dagger", "weapons/named/legend_named_redback_dagger", "weapon.legend_named_redback_dagger"),
	rule("legend_armor.body.legend_redback_cloak", "legend_armor/named/legend_named_redback_cloak", "legend_armor.body.legend_named_redback_cloak"),
	rule("armor.head.legend_helmet_redback_helm", "legend_helmets/named/legend_named_redback_helm", "armor.head.legend_named_redback_helm")
]);
add("unholds", "Unhold", [unholdFur, bonePlatings]);
add("unholds_rock", "Rock Unhold", [
	rule("armor.head.legend_helmet_mountain_helmet", "legend_helmets/named/legend_named_mountain_helmet", "armor.head.legend_named_mountain_helmet"),
	rule("legend_armor.body.legend_armor_mountain", "legend_armor/legendary/legend_armor_mountain_named", "legend_armor.body.legend_mountain_armor_named"),
	unholdFur,
	bonePlatings
]);

// the essence a champion of this kind drops, null if it drops none
::Legends.Essence.getTypeFor <- function (_actor) {
	local T = ::Const.EntityType;
	switch (_actor.getType()) {
		case T.Alp: return "alps";
		case T.LegendDemonAlp: return "alps_demon";
		case T.LegendBasiliskDrone: return "basilisks";
		case T.LegendBasiliskSentry: return "basilisks_sentry";
		case T.Direwolf: return "direwolves";
		case T.LegendWhiteDirewolf: return "direwolves_white";
		case T.Ghoul: return "ghouls";
		case T.LegendSkinGhoul: return "ghouls_skin";
		case T.Hyena: return ::isKindOf(_actor, "legend_enraged_hyena") ? "hyenas_raging" : "hyenas";
		case T.Kraken: return "kraken";
		case T.Lindwurm: return "lindwurms";
		case T.LegendStollwurm: return "lindwurms_stoll";
		case T.Schrat: return "schrats";
		case T.LegendGreenwoodSchrat: return "schrats_greenwood";
		case T.Serpent: return "serpents";
		case T.Spider: return "spiders";
		case T.LegendRedbackSpider: return "spiders_redback";
		case T.Unhold:
		case T.UnholdBog:
		case T.UnholdFrost:
		case T.BarbarianUnhold:
		case T.BarbarianUnholdFrost: return "unholds";
		case T.LegendRockUnhold: return "unholds_rock";
	}
	return null;
}

// I wonder what it would feel like for an Unhold to sit on my face
::Legends.Essence.createFor <- function (_actor) {
	if (_actor.getFlags().has("tail") || _actor.getFaction() == ::Const.Faction.Player || _actor.getFaction() == ::Const.Faction.PlayerAnimals) {
		return null;
	}

	local type = this.getTypeFor(_actor);
	if (type == null) {
		return null;
	}

	local essence = ::new("scripts/items/misc/legend_beast_essence_item");
	essence.setEssenceType(type, _actor.getName());
	return essence;
}

::Legends.Essence.getField <- function (_item, _key) {
	try {
		return _item.m[_key];
	} catch (error) {
		return null;
	}
}

::Legends.Essence.getRule <- function (_type, _item) {
	if (_item == null || !(_type in this.Types)) {
		return null;
	}

	local id = _item.getID();
	foreach (r in this.Types[_type]) {
		if (r.ID == id) {
			return { Rule = r, IsReroll = true };
		}
		if (r.From.find(id) != null) {
			return { Rule = r, IsReroll = false };
		}
	}
	return null;
}

// the item itself, or one of the layers of an armor or helmet
::Legends.Essence.findTarget <- function (_type, _item) {
	local found = this.getRule(_type, _item);
	if (found != null) {
		found.Item <- _item;
		found.Parent <- null;
		return found;
	}

	local layers = _item == null ? null : this.getField(_item, "Upgrades");
	if (typeof layers != "array") {
		return null;
	}

	foreach (slot, layer in layers) {
		found = this.getRule(_type, layer);
		if (found != null) {
			found.Item <- layer;
			found.Parent <- _item;
			found.Slot <- slot;
			return found;
		}
	}
	return null;
}

// the essence's seed decides the roll, so reloading the game does not change it
// if you a save scummer, you deserve everything that happens to you
::Legends.Essence.makeNamed <- function (_essence, _target) {
	local old = _target.Item;
	local restore = ::Math.rand(1, 1000000000);
	::Math.seedRandom(_essence.getSeed());
	local item = ::new(_target.Rule.Script);

	if (_target.IsReroll) {
		item.m.Name = old.m.Name;
	} else if (_essence.getChampionName() != "") {
		local prefix = _essence.getChampionName() + "\'s ";
		if (item.isItemType(::Const.Items.ItemType.Shield) || item.isItemType(::Const.Items.ItemType.Weapon)) {
			local names = this.getField(item, "NameList");
			item.m.Name = prefix + (item.m.Name.len() != 0 || typeof names != "array" || names.len() == 0 ? item.m.Name : names[::Math.rand(0, names.len() - 1)]);
		} else {
			item.setName(prefix);
		}
	}
	::Math.seedRandom(restore);

	local variants = this.getField(item, "Variants");
	if (typeof variants == "array" && variants.find(old.m.Variant) != null && item.m.Variant != old.m.Variant) {
		item.m.Variant = old.m.Variant;
		item.updateVariant();
	}

	if (old.m.ConditionMax > 0 && item.m.ConditionMax > 0) {
		item.m.Condition = ::Math.max(1, ::Math.floor(item.m.ConditionMax * ::Math.minf(1.0, old.m.Condition * 1.0 / old.m.ConditionMax))) * 1.0;
	}

	foreach (flag in ["LegendsRuneVariant", "LegendsRuneBonus1", "LegendsRuneBonus2"]) {
		if (old.getFlags().has(flag)) {
			item.getFlags().set(flag, old.getFlags().get(flag));
		}
	}

	return item;
}

::Legends.Essence.replaceLayer <- function (_target, _new) {
	_target.Parent.removeUpgrade(_target.Slot, true);
	_target.Parent.setUpgrade(_new);
}

::Legends.Essence.applyToStashItem <- function (_essence, _stash, _index) {
	local entry = _stash.getItemAtIndex(_index);
	if (entry == null || entry.item == null) {
		return false;
	}

	local target = this.findTarget(_essence.getEssenceType(), entry.item);
	if (target == null) {
		return false;
	}

	local item = this.makeNamed(_essence, target);
	if (target.Parent != null) {
		this.replaceLayer(target, item);
	} else {
		_stash.removeByIndex(_index);
		_stash.insert(item, _index);
	}

	this.playSound();
	return true;
}

::Legends.Essence.applyToActor <- function (_essence, _actor) {
	local items = _actor.getItems();
	foreach (slot in [::Const.ItemSlot.Body, ::Const.ItemSlot.Head, ::Const.ItemSlot.Mainhand, ::Const.ItemSlot.Offhand, ::Const.ItemSlot.Accessory]) {
		local equipped = items.getItemAtSlot(slot);
		local target = this.findTarget(_essence.getEssenceType(), equipped);
		if (target == null) {
			continue;
		}

		local item = this.makeNamed(_essence, target);
		if (target.Parent != null) {
			this.replaceLayer(target, item);
		} else {
			items.unequip(equipped);
			items.equip(item);
		}

		_actor.getSkills().update();
		this.playSound();
		return true;
	}
	return false;
}

// an essence dragged onto another stash slot is used on the item there
::Legends.Essence.onDropInStash <- function (_stash, _sourceIndex, _targetIndex) {
	if (_stash == null || _sourceIndex == null || _targetIndex == null) {
		return false;
	}

	local source = _stash.getItemAtIndex(_sourceIndex);
	if (source == null || source.item == null || !::isKindOf(source.item, "legend_beast_essence_item")) {
		return false;
	}

	if (!this.applyToStashItem(source.item, _stash, _targetIndex)) {
		return false;
	}

	_stash.removeByIndex(_sourceIndex);
	return true;
}

::Legends.Essence.playSound <- function () {
	::Sound.play("sounds/combat/drink_03.wav", ::Const.Sound.Volume.Inventory);
}
