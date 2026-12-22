::mods_hookExactClass("scenarios/world/anatomists_scenario", function (o) {
	o.m.LegendAnatomistPotions <- [
		{
			Entity = "BasiliskDrone",
			Type = "Beast",
			CustomEntityList = ["LegendBasiliskDrone", "LegendBasiliskDroneLow"]
		},
		{
			Entity = "BasiliskSentry",
			Type = "Beast"
		},
		{
			Entity = "Conqueror",
			Type = "Undead",
			CustomEntityList = ["SkeletonBoss"],
			IsLegendary = true
		},
		{
			Entity = "DemonAlp",
			Type = "Beast"
		},
		{
			Entity = "DemonHound",
			Type = "Beast"
		},
		{
			Entity = "FallenBetrayer",
			Type = "Undead",
			CustomEntityList = ["ZombieBetrayer"]
		},
		{
			Entity = "GreenwoodSchrat",
			Type = "Beast"
		},
		{
			Entity = "HexeLeader",
			Type = "Beast"
		},
		{
			Entity = "NecrosavantLord",
			Type = "Undead",
			CustomEntityList = ["LegendVampireLord"] //tbd, normalize between VampireLord or NecrosavantLord on dev whatever it is supposed to be together with effects and all
		},
		{
			Entity = "OrcBehemoth",
			Type = "Greenskins"
		},
		{
			Entity = "OrcElite",
			Type = "Greenskins"
		},
		{
			Entity = "RagingHyena",
			Type = "Beast",
			CustomEntityList = ["LegendEnragedHyena"] //tbd, normalize between Enraged or Raging Hyena on dev whatever it is supposed to be together with effects and all
		},
		{
			Entity = "Redback", //tbd, change to redback spider on dev together with effect and all
			Type = "Beast",
			CustomEntityList = ["LegendRedbackSpider"] // can delete this then
		},
		{
			Entity = "RockUnhold",
			Type = "Beast"
		},
		{
			Entity = "SkinGhoul",
			Type = "Beast"
		},
		{
			Entity = "Stollwurm",
			Type = "Beast"
		},
		{
			Entity = "WhiteDirewolf",
			Type = "Beast"
		}
	];

	local create = o.create;
	o.create = function () {
		create();
		this.starting_scenario.create();
	}

	o.onSpawnAssets <- function () {
		local roster = ::World.getPlayerRoster();

		for (local i = 0; i < 3; i = ++i) {
			local bro;
			bro = roster.create("scripts/entity/tactical/player");
			bro.m.HireTime = ::Time.getVirtualTimeF();
		}

		local bros = roster.getAll();
		bros[0].setStartValuesEx([::Legends.Background.Anatomist]);
		bros[0].getBackground().m.RawDescription = "{Captain? Is it alright if I call you captain? Ah, of course it is. What? No, we were not calling you by another name. Yers is a smooth costard, good sir, and we would not be of such derring-do to refer to you as a sellsword who is as ordinary as any of our coetaneous clodpolls, or state that we were in some sense importuning commerce by conducting business with a man of your particular skills. No sir, we would not. We are not children of perdition, sir.}";
		bros[0].setPlaceInFormation(3);
		bros[0].setVeteranPerks(2);
		bros[0].m.Talents = [];
		local talents = bros[0].getTalents();
		talents.resize(::Const.Attributes.COUNT, 0);
		talents[::Const.Attributes.Bravery] = 1;
		talents[::Const.Attributes.MeleeSkill] = 2;
		talents[::Const.Attributes.RangedSkill] = 2;
		local items = bros[0].getItems();
		items.unequip(items.getItemAtSlot(::Const.ItemSlot.Body));
		items.unequip(items.getItemAtSlot(::Const.ItemSlot.Head));
		items.unequip(items.getItemAtSlot(::Const.ItemSlot.Mainhand));
		items.unequip(items.getItemAtSlot(::Const.ItemSlot.Offhand));
		local armor = this.new("scripts/items/legend_armor/cloth/legend_armor_tunic");
		local plate = this.new("scripts/items/legend_armor/plate/legend_armor_apron_undertakers");
		armor.setUpgrade(plate);
		items.equip(armor);
		local hood = this.new("scripts/items/legend_helmets/hood/legend_helmet_cloth_scarf");
		local top = this.new("scripts/items/legend_helmets/top/legend_helmet_undertakers_scarf");
		local vanity = this.new("scripts/items/legend_helmets/vanity/legend_helmet_undertakers_hat");
		hood.setUpgrade(top);
		hood.setUpgrade(vanity);
		items.equip(hood);

		bros[1].setStartValuesEx([::Legends.Background.Anatomist]);
		bros[1].getBackground().m.RawDescription = "{Despite others\' hesitancies, I\'ve no qualms calling you a javel, sir. You are, after all, a javel. A scapegrace. Some sellsword or another, yes? I think only a man who trucks cowardice would avoid calling you what you are. That someone disrespects your intelligence, thinking you yourself know not yourself. Even I see that in you accepting who you are, you are quite a good specimen. I mean, sellsword.}";
		bros[1].setPlaceInFormation(4);
		bros[1].setVeteranPerks(2);
		bros[1].m.Talents = [];
		talents = bros[1].getTalents();
		talents.resize(::Const.Attributes.COUNT, 0);
		talents[::Const.Attributes.Hitpoints] = 2;
		talents[::Const.Attributes.Initiative] = 3;
		talents[::Const.Attributes.MeleeSkill] = 1;
		items = bros[1].getItems();
		items.unequip(items.getItemAtSlot(::Const.ItemSlot.Body));
		items.unequip(items.getItemAtSlot(::Const.ItemSlot.Head));
		items.unequip(items.getItemAtSlot(::Const.ItemSlot.Mainhand));
		items.unequip(items.getItemAtSlot(::Const.ItemSlot.Offhand));

		local armor = this.new("scripts/items/legend_armor/cloth/legend_armor_wanderers_coat");
		local cloak = this.new("scripts/items/legend_armor/cloak/legend_armor_religious_scarf");
		armor.setUpgrade(cloak);
		items.equip(armor);

		local hood = this.new("scripts/items/legend_helmets/hood/legend_helmet_beak_hood");
		local top = this.new("scripts/items/legend_helmets/top/legend_helmet_mask_beak");
		local vanity = this.new("scripts/items/legend_helmets/vanity/legend_helmet_physicians_hood");
		hood.setUpgrade(top);
		hood.setUpgrade(vanity);
		items.equip(hood);

		items.equip(this.new("scripts/items/weapons/dagger"));
		bros[2].setStartValuesEx([::Legends.Background.Anatomist]);
		bros[2].getBackground().m.RawDescription = "{Though our quotidian dialogues are no doubt drollery, beneath the banausic surface I must admit I feel a touch of serotinous savagery lurking within you, coming to the fore as if my words be fire. Even our most desultory talks has me on edge, the way you stare at me with such hateful eyes. Well, know this, bounty hunter, I am no casuist, I speak in earnest. You are too fine a specimen-I mean captain to be lofting some sapskull\'s brickbats at. Understand?}";
		bros[2].setPlaceInFormation(5);
		bros[2].setVeteranPerks(2);
		bros[2].m.Talents = [];
		talents = bros[2].getTalents();
		talents.resize(::Const.Attributes.COUNT, 0);
		talents[::Const.Attributes.Bravery] = 2;
		talents[::Const.Attributes.MeleeDefense] = 3;
		talents[::Const.Attributes.RangedDefense] = 3;
		items = bros[2].getItems();
		items.unequip(items.getItemAtSlot(::Const.ItemSlot.Body));
		items.unequip(items.getItemAtSlot(::Const.ItemSlot.Head));
		items.unequip(items.getItemAtSlot(::Const.ItemSlot.Mainhand));
		items.unequip(items.getItemAtSlot(::Const.ItemSlot.Offhand));

		local armor = this.new("scripts/items/legend_armor/cloth/legend_armor_robes_anatomist");
		local cloak = this.new("scripts/items/legend_armor/cloak/legend_armor_anatomist_hood");
		armor.setUpgrade(cloak);
		items.equip(armor);

		local hood = this.new("scripts/items/legend_helmets/hood/legend_helmet_full_mask");
		local helm = this.new("scripts/items/legend_helmets/helm/legend_helmet_kettle_hat");
		hood.setUpgrade(helm);
		items.equip(hood);

		items.equip(this.new("scripts/items/weapons/militia_spear"));

		::World.Assets.getStash().add(this.new("scripts/items/supplies/smoked_ham_item"));
		::World.Assets.getStash().add(this.new("scripts/items/supplies/mead_item"));
		::World.Assets.getStash().add(this.new("scripts/items/misc/anatomist/research_notes_beasts_item"));
		::World.Assets.getStash().add(this.new("scripts/items/misc/anatomist/research_notes_greenskins_item"));
		::World.Assets.getStash().add(this.new("scripts/items/misc/anatomist/research_notes_undead_item"));
		::World.Assets.getStash().add(this.new("scripts/items/misc/anatomist/research_notes_legendary_item"));
		::World.Assets.getStash().add(this.new("scripts/items/misc/anatomist/apotheosis_potion_item"));
		::World.Statistics.getFlags().set("isNecromancerPotionAcquired", false);
		::World.Statistics.getFlags().set("isWiedergangerPotionAcquired", false);
		::World.Statistics.getFlags().set("isFallenHeroPotionAcquired", false);
		::World.Statistics.getFlags().set("isGeistPotionAcquired", false);
		::World.Statistics.getFlags().set("isRachegeistPotionAcquired", false);
		::World.Statistics.getFlags().set("isSkeletonWarriorPotionAcquired", false);
		::World.Statistics.getFlags().set("isHonorGuardPotionAcquired", false);
		::World.Statistics.getFlags().set("isAncientPriestPotionAcquired", false);
		::World.Statistics.getFlags().set("isNecrosavantPotionAcquired", false);
		::World.Statistics.getFlags().set("isLorekeeperPotionAcquired", false);
		::World.Statistics.getFlags().set("isOrcYoungPotionAcquired", false);
		::World.Statistics.getFlags().set("isOrcWarriorPotionAcquired", false);
		::World.Statistics.getFlags().set("isOrcBerserkerPotionAcquired", false);
		::World.Statistics.getFlags().set("isOrcWarlordPotionAcquired", false);
		::World.Statistics.getFlags().set("isGoblinGruntPotionAcquired", false);
		::World.Statistics.getFlags().set("isGoblinOverseerPotionAcquired", false);
		::World.Statistics.getFlags().set("isGoblinShamanPotionAcquired", false);
		::World.Statistics.getFlags().set("isDirewolfPotionAcquired", false);
		::World.Statistics.getFlags().set("isLindwurmPotionAcquired", false);
		::World.Statistics.getFlags().set("isUnholdPotionAcquired", false);
		::World.Statistics.getFlags().set("isWebknechtPotionAcquired", false);
		::World.Statistics.getFlags().set("isNachzehrerPotionAcquired", false);
		::World.Statistics.getFlags().set("isAlpPotionAcquired", false);
		::World.Statistics.getFlags().set("isHexePotionAcquired", false);
		::World.Statistics.getFlags().set("isSchratPotionAcquired", false);
		::World.Statistics.getFlags().set("isSerpentPotionAcquired", false);
		::World.Statistics.getFlags().set("isKrakenPotionAcquired", false);
		::World.Statistics.getFlags().set("isIjirokPotionAcquired", false);
		::World.Statistics.getFlags().set("isIfritPotionAcquired", false);
		::World.Statistics.getFlags().set("isHyenaPotionAcquired", false);
		::World.Statistics.getFlags().set("isLesserFleshGolemPotionAcquired", false);
		::World.Statistics.getFlags().set("isGreaterFleshGolemPotionAcquired", false);
		::World.Statistics.getFlags().set("isGrandDivinerPotionAcquired", false);

		::World.Statistics.getFlags().set("isBasiliskDronePotionAcquired", false);
		::World.Statistics.getFlags().set("isBasiliskSentryPotionAcquired", false);
		::World.Statistics.getFlags().set("isConquerorPotionAcquired", false);
		::World.Statistics.getFlags().set("isDemonAlpPotionAcquired", false);
		::World.Statistics.getFlags().set("isDemonHoundPotionAcquired", false);
		::World.Statistics.getFlags().set("isFallenBetrayerPotionAcquired", false);
		::World.Statistics.getFlags().set("isGreenwoodSchratPotionAcquired", false);
		::World.Statistics.getFlags().set("isHexeLeaderPotionAcquired", false);
		::World.Statistics.getFlags().set("isNecrosavantLorePotionAcquired", false);
		::World.Statistics.getFlags().set("isOrcBehemothPotionAcquired", false);
		::World.Statistics.getFlags().set("isOrcElitePotionAcquired", false);
		::World.Statistics.getFlags().set("isRagingHyenaPotionAcquired", false);
		::World.Statistics.getFlags().set("isRedbackPotionAcquired", false);
		::World.Statistics.getFlags().set("isRockUnholdPotionAcquired", false);
		::World.Statistics.getFlags().set("isSkinghoulPotionAcquired", false);
		::World.Statistics.getFlags().set("isStollwurmPotionAcquired", false);
		::World.Statistics.getFlags().set("isWhiteDirewolfPotionAcquired", false);
		::World.Assets.m.Money = ::World.Assets.m.Money + 700;
	}

	local onActorKilled = o.onActorKilled;
	o.onActorKilled = function (_actor, _killer, _combatID) {
		onActorKilled(_actor, _killer, _combatID);
		if (::Tactical.State.getStrategicProperties().IsArenaMode) {
			return;
		}

		foreach (potion in this.m.LegendAnatomistPotions) {
			if (!(::MSU.isIn("IsLegendary", potion) && potion.IsLegendary) && _killer != null && _killer.getFaction() != ::Const.Faction.Player && _killer.getFaction() != ::Const.Faction.PlayerAnimals) {
				continue;
			}
			if ("CustomEntityList" in potion) {
				foreach (entityType in potion.CustomEntityList) {
					if (_actor.getType() == ::Const.EntityType[entityType]) {
						::World.Statistics.getFlags().set("shouldDrop" + potion.Entity + "Potion", true);
					}
				}
			} else if (_actor.getType() == ::Const.EntityType["Legend" + potion.Entity]) {
				::World.Statistics.getFlags().set("shouldDrop" + potion.Entity + "Potion", true);
			}
		}
	}

	local onBattleWon = o.onBattleWon;
	o.onBattleWon = function (_combatLoot) {
		onBattleWon(_combatLoot);
		foreach (potion in this.m.LegendAnatomistPotions.map(@(_potion)(_potion.Entity))) {
			if (!::World.Statistics.getFlags().get("is" + potion + "PotionAcquired") && ::World.Statistics.getFlags().get("shouldDrop" + potion + "Potion")) {
				::World.Statistics.getFlags().set("is" + potion + "PotionAcquired", true);
				::World.Statistics.getFlags().set("is" + potion + "PotionDiscovered", true);
				_combatLoot.add(::new("scripts/items/misc/anatomist/legend_" + ::Legends.DefsHelpers.convertToSnakeCase(potion) + "_potion_item"));
			}
		}
	}

	local onCombatFinished = o.onCombatFinished;
	o.onCombatFinished = function () {
		onCombatFinished();
		foreach (potion in this.m.LegendAnatomistPotions.map(@(_potion)(_potion.Entity))) {
			::World.Statistics.getFlags().set("shouldDrop" + potion + "Potion", false);
		}
		return true;
	}

	o.onUpdateHiringRoster <- function (_roster) {
		this.addBroToRoster(_roster, ::Legends.Background.Anatomist, 4);
	}
});
