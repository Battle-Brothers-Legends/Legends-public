this.legend_spider_leaper_jump_skill <- this.inherit("scripts/skills/actives/charge", {
	m = {
		DamageMin = 20,
		DamageMax = 40,
		DamageMult = 0.5,
		KnockOverChance = 50
	},

	function create() {
		this.charge.create();
		::Legends.Actives.onCreate(this, ::Legends.Active.LegendSpiderLeaperJump);
		this.m.Description = "Leap up to 4 tiles and crash down next to an opponent, battering them and possibly knocking them over. Prey caught in a web has no way to brace for it.";
		this.m.SoundOnUse = ["sounds/combat/jump_01.wav"];
		this.m.IsUsingActorPitch = false;
		this.m.ActionPointCost = 8;
		this.m.FatigueCost = 20;
		this.m.MinRange = 1;
		this.m.MaxRange = 4;
	}

	function getTooltip() {
		local p = this.getContainer().getActor().getCurrentProperties();
		local min = ::Math.floor((p.DamageRegularMin + this.m.DamageMin) * p.DamageTotalMult * this.m.DamageMult);
		local max = ::Math.floor((p.DamageRegularMax + this.m.DamageMax) * p.DamageTotalMult * this.m.DamageMult);
		local tooltip = this.getDefaultUtilityTooltip();
		tooltip.extend([
			{
				id = 6,
				type = "text",
				icon = "ui/icons/vision.png",
				text = "Has a range of [color=%positive%]" + this.m.MaxRange + "[/color] tiles, the path must be free of obstacles and Zones of Control"
			},
			{
				id = 7,
				type = "text",
				icon = "ui/icons/regular_damage.png",
				text = "Deals [color=%damage%]" + min + "[/color] - [color=%damage%]" + max + "[/color] damage to an opponent next to where you land"
			},
			{
				id = 8,
				type = "text",
				icon = "ui/icons/special.png",
				text = "Has a [color=%positive%]" + this.m.KnockOverChance + "%[/color] chance to knock that opponent over"
			},
			{
				id = 9,
				type = "text",
				icon = "ui/icons/special.png",
				text = "Damage and chance are doubled against a target caught in a web"
			},
			{
				id = 10,
				type = "text",
				icon = "ui/icons/special.png",
				text = "Can only be used once each turn and not while in a Zone of Control"
			}
		]);

		if (this.getContainer().getActor().getCurrentProperties().IsRooted) {
			tooltip.push({
				id = 11,
				type = "text",
				icon = "ui/tooltips/warning.png",
				text = "[color=%negative%]Cannot be used while rooted[/color]"
			});
		}

		return tooltip;
	}

	function isUsable() {
		return this.charge.isUsable() && !this.getContainer().getActor().getCurrentProperties().IsRooted;
	}

	function onTeleportDone(_entity, _tag) {
		local myTile = _entity.getTile();
		local victims = [];

		for (local i = 0; i != 6; i++) {
			if (!myTile.hasNextTile(i)) {
				continue;
			}

			local tile = myTile.getNextTile(i);

			if (tile.IsOccupiedByActor && !tile.getEntity().isAlliedWith(_entity)) {
				victims.push(tile.getEntity());
			}
		}

		local isVisible = _tag.OldTile.IsVisibleForPlayer || myTile.IsVisibleForPlayer;

		foreach (actor in victims) {
			if (!actor.onMovementInZoneOfControl(_entity, true) || !actor.onAttackOfOpportunity(_entity, true)) {
				continue;
			}

			if (isVisible) {
				::Tactical.EventLog.log(::Const.UI.getColorizedEntityName(_entity) + " leaps and is repelled");
			}

			if (!_entity.isAlive() || _entity.isDying()) {
				return;
			}

			_tag.TargetTile = _tag.OldTile;
			local dir = myTile.getDirectionTo(_tag.OldTile);

			if (myTile.hasNextTile(dir)) {
				local tile = myTile.getNextTile(dir);

				if (tile.IsEmpty && ::Math.abs(tile.Level - myTile.Level) <= 1 && tile.getDistanceTo(actor.getTile()) > 1) {
					_tag.TargetTile = tile;
				}
			}

			::Time.scheduleEvent(::TimeUnit.Virtual, 50, _tag.OnRepelled, _tag);
			return;
		}

		if (victims.len() == 0) {
			return;
		}

		local skill = _tag.Skill;
		local webbed = victims.filter(@(_, _a) _a.getSkills().hasSkill("effects.web"));
		local isWebbed = webbed.len() != 0;
		local victim = ::Legends.Array.rand(isWebbed ? webbed : victims);
		local mult = isWebbed ? 2.0 : 1.0;

		if (skill.m.SoundOnHit.len() != 0) {
			::Sound.play(::Legends.Array.rand(skill.m.SoundOnHit), ::Const.Sound.Volume.Skill, victim.getPos());
		}

		if (!victim.isHiddenToPlayer()) {
			::Tactical.getShaker().shake(victim, myTile, 2);
		}

		if (isVisible) {
			::Tactical.EventLog.log(::Const.UI.getColorizedEntityName(_entity) + " leaps onto " + ::Const.UI.getColorizedEntityName(victim));
		}

		local p = _entity.getCurrentProperties();
		local damage = ::Math.rand(p.DamageRegularMin + skill.m.DamageMin, p.DamageRegularMax + skill.m.DamageMax) * p.DamageTotalMult * skill.m.DamageMult * mult;
		local hitInfo = clone ::Const.Tactical.HitInfo;
		hitInfo.DamageRegular = damage;
		hitInfo.DamageArmor = damage * p.DamageArmorMult;
		hitInfo.DamageDirect = 0.0;
		hitInfo.BodyPart = ::Const.BodyPart.Body;
		hitInfo.BodyDamageMult = 1.0;
		hitInfo.FatalityChanceMult = 0.0;
		victim.onDamageReceived(_entity, skill, hitInfo);

		if (!victim.isAlive() || victim.isDying() || victim.getCurrentProperties().IsImmuneToKnockBackAndGrab) {
			return;
		}

		if (::Math.rand(1, 100) <= skill.m.KnockOverChance * mult) {
			local effect = ::Legends.Effects.grant(victim, ::Legends.Effect.LegendKnockedOver);

			if (isVisible && effect != null) {
				::Tactical.EventLog.log(effect.getLogEntryOnAdded(::Const.UI.getColorizedEntityName(_entity), ::Const.UI.getColorizedEntityName(victim)));
			}
		}
	}

});
