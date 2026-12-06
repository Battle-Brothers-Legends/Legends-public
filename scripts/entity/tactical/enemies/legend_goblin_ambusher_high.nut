this.legend_goblin_ambusher_high <- this.inherit("scripts/entity/tactical/enemies/goblin_ambusher", {
	m = {},
	function create() {
		this.m.Type = ::Const.EntityType.LegendGoblinAmbusherHigh;
		this.m.XP = ::Const.Tactical.Actor.LegendGoblinAmbusherHigh.XP;
		this.goblin.create();
		this.m.AIAgent = this.new("scripts/ai/tactical/agents/goblin_ranged_agent");
		this.m.AIAgent.setActor(this);
	}

	function onInit()
	{
		this.goblin_ambusher.onInit();
		local b = this.m.BaseProperties;
		b.DamageDirectMult = 1.35;
		this.m.Skills.update();
	}

	function assignRandomEquipment()
	{
		this.m.Items.equip(this.new("scripts/items/ammo/quiver_of_arrows"));
		this.m.Items.equip(this.new("scripts/items/weapons/greenskins/goblin_heavy_bow"));

		this.m.Items.addToBag(this.new("scripts/items/weapons/greenskins/goblin_falchion"));
		local item = ::Legends.Items.pickArmor([
			[1, ::Legends.Armor.Greenskin.goblin_skirmisher_armor]
		]);
		this.m.Items.equip(item);
		item = ::Legends.Items.pickHelmet([
			[1, ::Legends.Helmet.Greenskin.goblin_skirmisher_helmet]
		]);
		this.m.Items.equip(item);
	}

});

