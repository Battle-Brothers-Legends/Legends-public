this.legend_reanimator_background <- this.inherit("scripts/skills/backgrounds/character_background", {
	m = {},

	function create() {
		this.character_background.create();
		::Legends.Backgrounds.onCreate(this, ::Legends.Background.LegendReanimator);
		this.m.BackgroundDescription = "Summoners practice raising the dead from the earth, what they do after that is anyone's guess...";
		this.m.GoodEnding = "%name% continued to look for a cure to their ailments after you left the company. A few years later they would wander into the woods and meet a witch who was more than happy to help at the cost of some protection. %name% and the witch lived out most of their lives away from prying eyes, surrounded by ever shifting rings of undead patrolling the perimiter.";
		this.m.BadEnding = "Seeing their affliction as a permanent problem that wouldn\'t go away, %name% split from the company shorting after your departure. They took a different approach and looked for cures closer to the grave, allowing a puppet of their own correction to bite them. Upon taking their own life shortly after, %name% did not rise as coherent as they intended - instead as a spectator to their own body's actions. They remained trapped and decaying until a mercenary company cut them down outside of a nameless hamlet.";
		this.m.Excluded = [
			::Legends.Traits.getID(::Legends.Trait.HateUndead),
			::Legends.Traits.getID(::Legends.Trait.FearUndead),
			::Legends.Traits.getID(::Legends.Trait.Brute),
			::Legends.Traits.getID(::Legends.Trait.Gluttonous),
			::Legends.Traits.getID(::Legends.Trait.Disloyal),
			::Legends.Traits.getID(::Legends.Trait.Dumb),
			::Legends.Traits.getID(::Legends.Trait.Craven),
			::Legends.Traits.getID(::Legends.Trait.Tough),
			::Legends.Traits.getID(::Legends.Trait.Huge),
			::Legends.Traits.getID(::Legends.Trait.LegendMartial),
			::Legends.Traits.getID(::Legends.Trait.Strong),
			::Legends.Traits.getID(::Legends.Trait.Spartan),
			::Legends.Traits.getID(::Legends.Trait.Fat),
			::Legends.Traits.getID(::Legends.Trait.LegendLumbering),
			::Legends.Traits.getID(::Legends.Trait.Greedy)
		];
		this.m.Titles = [
			"the Raiser",
			"the Waker",
			"the Gravewalker",
			"the Summoner"
		];
		this.m.ExcludedTalents = [
			::Const.Attributes.Hitpoints,
			::Const.Attributes.Fatigue
		];
		this.m.Faces = ::Const.Faces.Necromancer;
		this.m.Hairs = ::Const.Hair.Vampire;
		this.m.HairColors = ::Const.HairColors.Zombie;
		this.m.Beards = ::Const.Beards.Raider;

		this.m.BackgroundType = ::Const.BackgroundType.Untalented | ::Const.BackgroundType.Outlaw;
		this.m.AlignmentMin = ::Const.LegendMod.Alignment.Dreaded;
		this.m.AlignmentMax = ::Const.LegendMod.Alignment.Merciless;

		this.m.CustomPerkTree = [
			[
				::Legends.Perk.NineLives,
				::Legends.Perk.CripplingStrikes,
				::Legends.Perk.Student,
				::Legends.Perk.Recover,
				::Legends.Perk.LegendBalance,
				::Legends.Perk.LegendSpecialistReaper,
				::Legends.Perk.LegendMoldCarrion
			],
			[
				::Legends.Perk.CoupDeGrace,
				::Legends.Perk.FortifiedMind,
				::Legends.Perk.Gifted,
				::Legends.Perk.LegendPerfectFit,
				::Legends.Perk.LegendTrueBeliever
			],
			[
				::Legends.Perk.Backstabber,
				//::Legends.Perk.LegendFavouredEnemyCivilization,
				::Legends.Perk.LegendDeflection,
				::Legends.Perk.LegendBloodbath
			],
			[
				::Legends.Perk.SpecDagger,
				::Legends.Perk.SpecMace,
				::Legends.Perk.SpecCleaver,
				::Legends.Perk.SpecPolearm,
				::Legends.Perk.LegendMasteryMagicStaff,
				::Legends.Perk.LegendLacerate,
				::Legends.Perk.LegendFashionBody
			],
			[
				::Legends.Perk.Underdog,
				::Legends.Perk.LegendLithe,
				::Legends.Perk.LegendStaffSpins,
				::Legends.Perk.LegendBlendIn,
				::Legends.Perk.LegendReclamation,
				::Legends.Perk.LegendCarnage
			],
			[
				::Legends.Perk.LegendClarity,
				//::Legends.Perk.LegendFavouredEnemyOccult,
				//::Legends.Perk.LegendFavouredEnemyBeast,
				::Legends.Perk.Taunt
			],
			[
				::Legends.Perk.Fearsome,
				::Legends.Perk.LegendPerfectFocus,
				::Legends.Perk.LegendManipulative,
				::Legends.Perk.LegendRemakeMan,
				::Legends.Perk.LegendExtendedControl,
				::Legends.Perk.LegendInTheZone
			],
			[],
			[],
			[],
			[]
		];
	}

	function onBuildDescription() {
		return "{Born sick and lame, %name% grew up in %randomtown% not far from the frozen north. Their sickness often caused them to be shunned by their own community and they quickly turned to the gravestones as a means to keep company. | By curious gift or freak of nature, %name% discovered that they could make arms, fingers and toes of corpses twitch from the corpses of the mass graves in their village. The first step on the road to where they are now. | %name% attempts to hide their face and skin as much as possible. Their skin is pocked with rashes and weeping sores that never heal. Once blood starts to flow from their body, it never stops. | %name% has always had an affinity with the dead. They do not attack him and often gravitate towards his presence. Controlling them has proved difficult however. | %name% coughs and wheezes with every other breath, almost as if they were treading the line closer between life and death than anyone else would be able to manage. | %name% could easily manipulate the dead from a young age and would often visit the mass graves left by soldiers outside of town. | %name% was chronically ill as a child and continues to be so. Their condition forced them out of society and they spent many an evening talking to the hanged men outside of town.} {%name% only had one outcome in life - to serve a greater necromancer. He found %name% taking shelter in an old ruin outside of %randomtown%. Whatever he saw, it had potential.}";
	}

	function onChangeAttributes() {
		return ::Legends.Backgrounds.getStats(::Legends.Background.LegendReanimator);
	}

	function onAddEquipment() {
		local talents = this.getContainer().getActor().getTalents();
		talents.resize(::Const.Attributes.COUNT, 0);
		talents[::Const.Attributes.Hitpoints] = 2;
		talents[::Const.Attributes.MeleeDefense] = 1;
		talents[::Const.Attributes.RangedDefense] = 1;
		this.getContainer().getActor().fillTalentValues(1, true);
		local items = this.getContainer().getActor().getItems();

		items.equip(::Legends.Items.pickItem([
			[1, "weapons/legend_staff"]
		], "scripts/items/"));

		items.equip(::Legends.Items.pickHelmet([
			[3, ::Legends.Helmet.Standard.necromancer_hat],
			[2, ::Legends.Helmet.Standard.dark_cowl],
			[1, ::Legends.Helmet.None],
			[4, ::Legends.Helmet.Standard.witchhunter_hat]
		]));

		items.equip(::Legends.Items.pickArmor([
			[1, ::Legends.Armor.Standard.thick_dark_tunic],
			[1, ::Legends.Armor.Standard.ragged_dark_surcoat]
		]));
	}
});
