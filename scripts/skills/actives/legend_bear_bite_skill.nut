this.legend_bear_bite_skill <- this.inherit("scripts/skills/skill", {
	m = {
		DamageMin = 0,
		DamageMax = 0
	},

	function create() {
		::Legends.Actives.onCreate(this, ::Legends.Active.LegendBearBite);
		this.m.Description = "Tear into an opponent with your teeth";
		this.m.KilledString = "Ripped to shreds";
		this.m.SoundOnUse = ::Legends.S.setSounds("sounds/enemies/bear_attack", 1);
		this.m.SoundOnHitHitpoints = ::Legends.S.setSounds("sounds/enemies/werewolf_claw_hit", 3);
		this.m.Type = ::Const.SkillType.Active;
		this.m.Order = ::Const.SkillOrder.OffensiveTargeted;
		this.m.IsSerialized = false;
		this.m.IsActive = true;
		this.m.IsTargeted = true;
		this.m.IsStacking = false;
		this.m.IsAttack = true;
		this.m.DirectDamageMult = 0.4;
		this.m.ActionPointCost = 4;
		this.m.FatigueCost = 15;
		this.m.MinRange = 1;
		this.m.MaxRange = 1;
		this.m.ChanceDecapitate = 0;
		this.m.ChanceDisembowel = 33;
		this.m.ChanceSmash = 0;
	}

	function getTooltip() {
		this.calculateBonus();
		local actor = this.getContainer().getActor();
		local p = actor.getCurrentProperties();
		local damage_regular_min = ::Math.floor(this.m.DamageMin * p.DamageRegularMult * p.DamageTotalMult * p.MeleeDamageMult);
		local damage_regular_max = ::Math.floor(this.m.DamageMax * p.DamageRegularMult * p.DamageTotalMult * p.MeleeDamageMult);
		local damage_Armor_min = ::Math.floor(this.m.DamageMin * p.DamageArmorMult * p.DamageTotalMult * p.MeleeDamageMult);
		local damage_Armor_max = ::Math.floor(this.m.DamageMax * p.DamageArmorMult * p.DamageTotalMult * p.MeleeDamageMult);
		local damage_direct_max = ::Math.floor(this.m.DamageMax * this.m.DirectDamageMult * p.MeleeDamageMult);

		local ret = [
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
			}
		];
		ret.push({
			id = 4,
			type = "text",
			icon = "ui/icons/regular_damage.png",
			text = "Inflicts damage based on hitpoints and initiative [color=%damage%]" + damage_regular_min + "[/color] - [color=%damage%]" + damage_regular_max + "[/color] damage, up to [color=%damage%]" + damage_direct_max + "[/color] damage can ignore armor"
		});

		if (damage_Armor_max > 0) {
			ret.push({
				id = 5,
				type = "text",
				icon = "ui/icons/armor_damage.png",
				text = "Inflicts [color=%damage%]" + damage_Armor_min + "[/color] - [color=%damage%]" + damage_Armor_max + "[/color] armor damage"
			});
		}

		ret.push({
			id = 6,
			type = "text",
			icon = "ui/icons/special.png",
			text = " Heals for" + ::Math.floor(actor.getHitpointsMax() / 10) + " hitpoints [10% of your maximum hp]"
		});

		return ret;
	}

	function calculateBonus() {
		local actor = this.getContainer().getActor();
		local falloff = @(_value) _value > 50 ? (50 + ::Math.pow(_value - 50, 0.5)) : _value;
		this.m.DamageMin = ::Math.floor(falloff(5 + ::Math.max(0, (actor.getHitpointsMax() / 2) - 100)));
		this.m.DamageMax = ::Math.floor(falloff(10 + ::Math.max(0, (actor.getHitpointsMax() / 2) - 90)));
	}

	function onScheduledTargetHit(_info) {
		this.calculateBonus();
		_info.Properties.DamageRegularMin += this.m.DamageMin;
		_info.Properties.DamageRegularMax += this.m.DamageMax;
		this.skill.onScheduledTargetHit(_info);
	}

	function onUse(_user, _targetTile) {
		local res = this.attackEntity(_user, _targetTile.getEntity());
		if (res) {
			local actor = this.getContainer().getActor();
			local maxHP = actor.getHitpointsMax();
			local heal = maxHP / 10;
			actor.setHitpoints(::Math.min(actor.getHitpoints() + heal, maxHP));
		}
		return res;
	}
});
